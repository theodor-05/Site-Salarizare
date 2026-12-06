using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OracleClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class StatPlata : System.Web.UI.Page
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

        if (!IsPostBack)
        {
            ddlLuna.SelectedValue = DateTime.Now.Month.ToString();
            txtAn.Text = DateTime.Now.Year.ToString();
        }

        // Un singur raport pe request (si la postback), refacut cu luna/anul curente
        AfiseazaRaport();
    }

    private void AfiseazaRaport()
    {
        try
        {
            EliberaRaport();

            string perioada = CalculeazaPerioada();

            IncarcaDate();

            raport = CreeazaRaport(perioada);
            CrystalReportViewer1.ReportSource = raport;
        }
        catch (Exception ex)
        {
            AfiseazaEroare(ex);
        }
    }

    protected void btnAfiseaza_Click(object sender, EventArgs e)
    {
        // Nimic de facut aici: Page_Load a reincarcat deja raportul
        // cu luna si anul alese. Un al doilea raport ar consuma inutil un job Crystal.
    }

    protected void btnPdf_Click(object sender, EventArgs e)
    {
        try
        {
            if (raport == null)
                return;

            string perioada = CalculeazaPerioada();
            string nume = Convert.ToString(txtIntocmit.Text);

            // se exporta raportul creat deja in Page_Load (nu se mai creeaza altul)
            string caleFisier = SalveazaPdf(raport, perioada, nume);

            TrimiteLaBrowser(caleFisier);
        }
        catch (Exception ex)
        {
            AfiseazaEroare(ex);
        }
    }

    private string CalculeazaPerioada()
    {
        int luna = int.Parse(ddlLuna.SelectedValue);
        int an;
        if (!int.TryParse(txtAn.Text.Trim(), out an))
            an = DateTime.Now.Year;
        return luna.ToString("00") + "." + an;
    }

    private void IncarcaDate()
    {
        cn = new OracleConnection(WebConfigurationManager.ConnectionStrings["Oracle"].ConnectionString);
        strSQL = "SELECT * FROM angajati";
        da = new OracleDataAdapter(strSQL, cn);
        ds = new DataSet();
        da.Fill(ds, "tabela");
    }

    private ReportDocument CreeazaRaport(string perioada)
    {
        ReportDocument r = new ReportDocument();
        try
        {
            string cale = Server.MapPath("~/Rapoarte/rptStatPlata.rpt");
            r.Load(cale);
            r.SetDataSource(ds.Tables["tabela"]);

            foreach (ReportObject obiect in r.ReportDefinition.ReportObjects)
            {
                if (obiect.Name == "txtPerioada" && obiect is TextObject)
                    ((TextObject)obiect).Text = perioada;
            }

            return r;
        }
        catch
        {
            // daca ceva esueaza dupa Load, eliberam raportul, altfel jobul ramane ocupat
            r.Close();
            r.Dispose();
            throw;
        }
    }

    private string SalveazaPdf(ReportDocument raport, string perioada, string nume)
    {
        string numeFisier = "StatPlata_" + nume + "_" + perioada + ".pdf";
        string caleFisier = Server.MapPath(numeFisier);

        DiskFileDestinationOptions fisier = new DiskFileDestinationOptions();
        raport.ExportOptions.ExportDestinationType = ExportDestinationType.DiskFile;
        raport.ExportOptions.ExportFormatType = ExportFormatType.PortableDocFormat;
        fisier.DiskFileName = caleFisier;
        raport.ExportOptions.DestinationOptions = fisier;
        raport.Export();

        return caleFisier;
    }

    private void TrimiteLaBrowser(string caleFisier)
    {
        Response.Clear();
        Response.ContentType = "application/pdf";
        Response.AddHeader("Content-Disposition",
            "attachment; filename=\"" + Path.GetFileName(caleFisier) + "\"");
        Response.TransmitFile(caleFisier);
        Response.Flush();
        Response.SuppressContent = true;
        ApplicationInstance.CompleteRequest();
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

    protected void Page_Unload(object sender, EventArgs e)
    {
        if (CrystalReportViewer1 != null)
            CrystalReportViewer1.Dispose();

        EliberaRaport();
    }

    private void AfiseazaEroare(Exception ex)
    {
        Response.Write("<pre>" + Server.HtmlEncode(ex.ToString()) + "</pre>");
    }
}