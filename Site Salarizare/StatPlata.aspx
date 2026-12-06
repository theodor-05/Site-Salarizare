<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StatPlata.aspx.cs" Inherits="StatPlata" MasterPageFile="~/Site.master"%>

<%@ Register assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div>
      
        <h2>Stat de plată</h2>

        Luna:
        <asp:DropDownList ID="ddlLuna" runat="server">
            <asp:ListItem Value="" Text="-- alege --" />
            <asp:ListItem Value="1" Text="Ianuarie" />
            <asp:ListItem Value="2" Text="Februarie" />
            <asp:ListItem Value="3" Text="Martie" />
            <asp:ListItem Value="4" Text="Aprilie" />
            <asp:ListItem Value="5" Text="Mai" />
            <asp:ListItem Value="6" Text="Iunie" />
            <asp:ListItem Value="7" Text="Iulie" />
            <asp:ListItem Value="8" Text="August" />
            <asp:ListItem Value="9" Text="Septembrie" />
            <asp:ListItem Value="10" Text="Octombrie" />
            <asp:ListItem Value="11" Text="Noiembrie" />
            <asp:ListItem Value="12" Text="Decembrie" />
        </asp:DropDownList>
        <asp:RequiredFieldValidator ID="reqLunaAfisare" runat="server" ControlToValidate="ddlLuna"
            InitialValue="" ErrorMessage="Alege luna." ForeColor="Red" Display="Dynamic"
            ValidationGroup="afisare"></asp:RequiredFieldValidator>
        <asp:RequiredFieldValidator ID="reqLunaPdf" runat="server" ControlToValidate="ddlLuna"
            InitialValue="" ErrorMessage="Pentru a salva documentul alege luna." ForeColor="Red" Display="Dynamic"
            ValidationGroup="pdf"></asp:RequiredFieldValidator>
 
        An:
        <asp:TextBox ID="txtAn" runat="server" Width="50px" MaxLength="4"></asp:TextBox>
        <asp:RequiredFieldValidator ID="reqAnAfisare" runat="server" ControlToValidate="txtAn"
            ErrorMessage="Introdu anul." ForeColor="Red" Display="Dynamic"
            ValidationGroup="afisare"></asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="valAnAfisare" runat="server" ControlToValidate="txtAn"
            ValidationExpression="^\d{4}$" ErrorMessage="Introdu un an valid (4 cifre)."
            ForeColor="Red" Display="Dynamic" ValidationGroup="afisare"></asp:RegularExpressionValidator>
        <asp:RequiredFieldValidator ID="reqAnPdf" runat="server" ControlToValidate="txtAn"
            ErrorMessage="Pentru a salva documentul introdu anul." ForeColor="Red" Display="Dynamic"
            ValidationGroup="pdf"></asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="valAnPdf" runat="server" ControlToValidate="txtAn"
            ValidationExpression="^\d{4}$" ErrorMessage="Introdu un an valid (4 cifre)."
            ForeColor="Red" Display="Dynamic" ValidationGroup="pdf"></asp:RegularExpressionValidator>
 
        Întocmit de:
        <asp:TextBox ID="txtIntocmit" runat="server" MaxLength="40"></asp:TextBox>
        <asp:RequiredFieldValidator ID="reqNumePdf" runat="server" ControlToValidate="txtIntocmit"
            ErrorMessage="Pentru a salva documentul introdu numele." ForeColor="Red" Display="Dynamic"
            ValidationGroup="pdf"></asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator ID="regNume" runat="server" ControlToValidate="txtIntocmit"
            ValidationExpression="^[a-zA-ZăâîșțşţĂÂÎȘȚŞŢ]+$"
            ErrorMessage="Numele poate conține doar litere."
            ForeColor="Red" Display="Dynamic" ValidationGroup="pdf"></asp:RegularExpressionValidator>
 
        <asp:Button ID="btnAfiseaza" runat="server" Text="Afișează" ValidationGroup="afisare" OnClick="btnAfiseaza_Click" />
        <asp:Button ID="btnPdf" runat="server" Text="Salvează PDF" ValidationGroup="pdf" OnClick="btnPdf_Click" />
        <hr />

        <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
      
    </div>
</asp:Content>
