using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.OracleClient;
using System.Drawing;
using System.Globalization;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class AdaugareAngajati : System.Web.UI.Page
{
    double cas_procent, cass_procent, impozit_procent;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["utilizator"] == null)
            Response.Redirect("~/Login.aspx");

        // mesajul apare doar daca un handler il afiseaza in request-ul curent
        Label1.Visible = false;
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid)
            return;

        if (string.IsNullOrWhiteSpace(Text1.Text) ||
            string.IsNullOrWhiteSpace(Text2.Text) ||
            string.IsNullOrWhiteSpace(Text3.Text) ||
            string.IsNullOrWhiteSpace(Text4.Text))
        {
            AfiseazaMesaj("Completeaza numele, prenumele, functia si salariul de baza!", false);
            return;
        }

        // Valorile se transmit prin parametri (nu se mai concateneaza in SQL):
        // evita erorile de sintaxa, problemele cu separatorul zecimal si SQL injection.
        // SPOR se salveaza ca procent (ex. 10), cum cere formula SALAR_BAZA*(1+SPOR_%/100)
        string query = @"
        BEGIN
            INSERT INTO angajati (
                nr_crt, nume, prenume, functie, salariu_baza, spor, premii_brute, retineri
            )
            VALUES (
                seq_person.NEXTVAL,
                :NUME,
                :PRENUME,
                :FUNCTIE,
                :SALARIU_BAZA,
                :SPOR,
                :PREMII_BRUTE,
                :RETINERI
            );

            recalc_angajati(seq_person.CURRVAL, seq_person.CURRVAL);
        END;";

        try
        {
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["Oracle"].ConnectionString))
            using (OracleCommand cmd = new OracleCommand(query, conn))
            {
                cmd.Parameters.Add(":NUME", OracleType.VarChar).Value = Text1.Text.Trim();
                cmd.Parameters.Add(":PRENUME", OracleType.VarChar).Value = Text2.Text.Trim();
                cmd.Parameters.Add(":FUNCTIE", OracleType.VarChar).Value = Text3.Text.Trim();
                cmd.Parameters.Add(":SALARIU_BAZA", OracleType.Number).Value = Numar(Text4.Text);
                cmd.Parameters.Add(":SPOR", OracleType.Number).Value = Numar(Text5.Text);
                cmd.Parameters.Add(":PREMII_BRUTE", OracleType.Number).Value = Numar(Text6.Text);
                cmd.Parameters.Add(":RETINERI", OracleType.Number).Value = Numar(Text7.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            Text1.Text = "";
            Text2.Text = "";
            Text3.Text = "";
            Text4.Text = "";
            Text5.Text = "0";
            Text6.Text = "0";
            Text7.Text = "0";

            GridView1.Visible = false;
            AfiseazaMesaj("Angajatul a fost adaugat cu succes!", true);
        }
        catch (Exception ex)
        {
            // Console.WriteLine nu se vede intr-o aplicatie web, de aceea mesajul se afiseaza in pagina
            AfiseazaMesaj(ex.Message, false);
        }
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }

    private void AfiseazaMesaj(string text, bool succes)
    {
        Label1.Text = text;
        Label1.ForeColor = succes ? Color.Green : Color.Red;
        Label1.Visible = true;
    }

    // Citeste procentele CAS, CASS si impozit din tabelul PROCENTE
    private void CitesteProcente()
    {
        string query = @"
            SELECT cas_procent, cass_procent, impozit_procent
            FROM procente
            WHERE id=1
            ";

        using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["Oracle"].ConnectionString))
        using (OracleCommand cmd = new OracleCommand(query, conn))
        {
            conn.Open();
            using (OracleDataReader dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    cas_procent = Convert.ToDouble(dr["cas_procent"]);
                    cass_procent = Convert.ToDouble(dr["cass_procent"]);
                    impozit_procent = Convert.ToDouble(dr["impozit_procent"]);
                }
            }
        }
    }

    protected void Afisare_Dari()
    {
        double salariu_de_baza = Numar(Text4.Text);
        double spor = Numar(Text5.Text);
        double premii_brute = Numar(Text6.Text);
        double retineri = Numar(Text7.Text);

        DataTable dataTable = new DataTable();
        dataTable.Columns.Add("Total brut");
        dataTable.Columns.Add("Brut impozitabil");
        dataTable.Columns.Add("Impozit");
        dataTable.Columns.Add("CAS");
        dataTable.Columns.Add("CASS");
        dataTable.Columns.Add("Virat card");

        CitesteProcente();

        // formulele din cerinta (vezi comentariul de la finalul fisierului)
        double total_brut = salariu_de_baza * (1 + spor / 100) + premii_brute;
        double cas = total_brut * cas_procent;
        double cass = total_brut * cass_procent;
        double brut_impozitabil = total_brut - cas - cass;
        double impozit = brut_impozitabil * impozit_procent;
        double virat_card = total_brut - impozit - cas - cass - retineri;

        dataTable.Rows.Add(
            total_brut.ToString("0.00"),
            brut_impozitabil.ToString("0.00"),
            impozit.ToString("0.00"),
            cas.ToString("0.00"),
            cass.ToString("0.00"),
            virat_card.ToString("0.00")
        );

        GridView1.DataSource = dataTable;
        GridView1.DataBind();
        GridView1.Visible = true;
    }

    private bool EsteNumar(string text)
    {
        double valoare;
        return double.TryParse((text ?? "").Trim().Replace(',', '.'),
            NumberStyles.Float, CultureInfo.InvariantCulture, out valoare);
    }

    private double Numar(string text)
    {
        double valoare;
        if (double.TryParse((text ?? "").Trim().Replace(',', '.'),
            NumberStyles.Float, CultureInfo.InvariantCulture, out valoare))
            return valoare;
        return 0;
    }

    protected void Text4_TextChanged(object sender, EventArgs e)
    {
        if (EsteNumar(Text4.Text))
            Afisare_Dari();
        else
            GridView1.Visible = false;
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        Text1.Text = "";
        Text2.Text = "";
        Text3.Text = "";
        Text4.Text = "";
        Text5.Text = "0";
        Text6.Text = "0";
        Text7.Text = "0";

        GridView1.Visible = false;
    }
}

/*
TOTAL_BRUT= SALAR_BAZA*(1+SPOR_%/100)+PREMII_BRUTE
- ce “da” angajatul spre stat:
CAS = TOTAL_BRUT* CAS_%
SANAT= TOTAL_BRUT* CASS_%
BRUT_IMPOZABIL=TOTAL_BRUT-CAS – SANAT
IMPOZIT = BRUT_IMPOZABI* IMPOZIT_%
- cu ce “ramane” angajatul:
VIRAT_CARD= TOTAL_BRUT- IMPOZIT-CAS – CASS - RETINERI
*/