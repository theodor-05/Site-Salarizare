using CrystalDecisions.CrystalReports.Engine;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OracleClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Fluturasi : System.Web.UI.Page
{
    OracleConnection cn;
    OracleDataAdapter da;
    DataSet ds;
    String strSQL;
    ReportDocument raport;   // raportul acestui request; se elibereaza in Page_Unload

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["utilizator"] == null)
            Response.Redirect("~/Login.aspx");
        // Raportul se reface la FIECARE request (si la postback), pentru ca
        // paginarea din viewer sa mearga. Valorile din TextBox-uri sunt deja
        // disponibile aici, deci butonul "Cauta" doar trimite pagina inapoi.
        AfiseazaFluturasi();
    }

    // Sterge filtrul si afiseaza fluturasii tuturor angajatilor
    protected void btnToti_Click(object sender, EventArgs e)
    {
        txtNrCrt.Text = "";
        txtNume.Text = "";
        AfiseazaFluturasi();
    }

    private void AfiseazaFluturasi()
    {
        try
        {
            lblMesaj.Text = "";
            EliberaRaport();

            // Filtru: NR.CRT si/sau nume (ambele optionale)
            int? nrCrt = null;
            string nrText = txtNrCrt.Text.Trim();
            if (nrText.Length > 0)
            {
                int valoare;
                if (!int.TryParse(nrText, out valoare))
                {
                    lblMesaj.Text = "NR.CRT trebuie sa fie numar intreg.";
                    CrystalReportViewer1.Visible = false;
                    return;
                }
                nrCrt = valoare;
            }
            string nume = txtNume.Text.Trim();

            IncarcaDate(nrCrt, nume);

            if (ds.Tables["tabela"].Rows.Count == 0)
            {
                lblMesaj.Text = "Angajatul cautat nu exista!";
                CrystalReportViewer1.Visible = false;
                return;
            }

            raport = CreeazaRaport();
            CrystalReportViewer1.Visible = true;
            CrystalReportViewer1.ReportSource = raport;
        }
        catch (Exception ex)
        {
            AfiseazaEroare(ex);
        }
    }

    // Citeste din Oracle toti angajatii sau doar cei care corespund filtrului
    private void IncarcaDate(int? nrCrt, string nume)
    {
        cn = new OracleConnection(WebConfigurationManager.ConnectionStrings["Oracle"].ConnectionString);

        strSQL = "SELECT * FROM angajati WHERE 1 = 1";
        if (nrCrt.HasValue)
            strSQL += " AND nr_crt = :ID";
        if (nume.Length > 0)
            strSQL += " AND UPPER(nume) LIKE '%' || UPPER(:NUME) || '%'";
        strSQL += " ORDER BY nr_crt";

        da = new OracleDataAdapter(strSQL, cn);
        if (nrCrt.HasValue)
            da.SelectCommand.Parameters.Add(":ID", OracleType.Number).Value = nrCrt.Value;
        if (nume.Length > 0)
            da.SelectCommand.Parameters.Add(":NUME", OracleType.VarChar).Value = nume;

        ds = new DataSet();
        da.Fill(ds, "tabela");
    }

    private ReportDocument CreeazaRaport()
    {
        ReportDocument r = new ReportDocument();
        try
        {
            string cale = Server.MapPath("~/Rapoarte/rptFluturasi.rpt");
            r.Load(cale);
            r.SetDataSource(ds.Tables["tabela"]);

            DataRow procente = CitesteProcente();
            string textCAS = "(" + CaProcent(procente["CAS_PROCENT"]) + "%)";
            string textCASS = "(" + CaProcent(procente["CASS_PROCENT"]) + "%)";
            string textImpozit = "(" + CaProcent(procente["IMPOZIT_PROCENT"]) + "%)";

            // Text Object-urile din raport cu Object Name = cas_procent, cass_procent, impozit_procent
            foreach (ReportObject obiect in r.ReportDefinition.ReportObjects)
            {
                if (!(obiect is TextObject))
                    continue;

                if (string.Equals(obiect.Name, "cas_procent", StringComparison.OrdinalIgnoreCase))
                    ((TextObject)obiect).Text = textCAS;
                else if (string.Equals(obiect.Name, "cass_procent", StringComparison.OrdinalIgnoreCase))
                    ((TextObject)obiect).Text = textCASS;
                else if (string.Equals(obiect.Name, "impozit_procent", StringComparison.OrdinalIgnoreCase))
                    ((TextObject)obiect).Text = textImpozit;
            }

            return r;
        }
        catch
        {
            // daca ceva esueaza dupa Load (ex. tabelul PROCENTE gol sau coloana lipsa),
            // eliberam raportul, altfel jobul Crystal ramane ocupat
            r.Close();
            r.Dispose();
            throw;
        }
    }

    // Citeste primul rand din tabelul PROCENTE
    // (coloanele ID, CAS_PROCENT, CASS_PROCENT, IMPOZIT_PROCENT)
    private DataRow CitesteProcente()
    {
        OracleConnection conn = new OracleConnection(WebConfigurationManager.ConnectionStrings["Oracle"].ConnectionString);
        OracleDataAdapter dap = new OracleDataAdapter("SELECT * FROM procente", conn);
        DataTable dt = new DataTable();
        dap.Fill(dt);

        if (dt.Rows.Count == 0)
            throw new Exception("Tabelul PROCENTE este gol.");

        return dt.Rows[0];
    }

    // 0.25 -> "25", 0.105 -> "10,5" (formatul zecimalelor dupa cultura serverului)
    private string CaProcent(object valoare)
    {
        decimal d = Convert.ToDecimal(valoare) * 100;
        return d.ToString("0.##");
    }

    private void EliberaRaport()
    {
        if (raport != null)
        {
            raport.Close();
            raport.Dispose();
            raport = null;
        }
    }

    // La finalul fiecarui request se elibereaza viewer-ul si raportul (jobul Crystal)
    protected void Page_Unload(object sender, EventArgs e)
    {
        if (CrystalReportViewer1 != null)
            CrystalReportViewer1.Dispose();

        EliberaRaport();
    }

    // Afiseaza eroarea in pagina (scoate-o dupa depanare)
    private void AfiseazaEroare(Exception ex)
    {
        Response.Write("<pre>" + Server.HtmlEncode(ex.ToString()) + "</pre>");
    }
}