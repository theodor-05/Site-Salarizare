<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Fluturasi.aspx.cs" Inherits="Fluturasi" MasterPageFile="~/Site.master"%>
<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div>
            <h2>Fluturași</h2>

            NR.CRT:
            <asp:TextBox ID="txtNrCrt" runat="server" Width="60px" MaxLength="9"></asp:TextBox>
            <asp:CompareValidator ID="valNrCrt" runat="server" ControlToValidate="txtNrCrt"
                Operator="DataTypeCheck" Type="Integer" ErrorMessage="NR.CRT trebuie să fie număr întreg."
                ForeColor="Red" Display="Dynamic" ValidationGroup="cauta"></asp:CompareValidator>

            Nume:
            <asp:TextBox ID="txtNume" runat="server" MaxLength="40"></asp:TextBox>
            <asp:RegularExpressionValidator ID="valNume" runat="server" ControlToValidate="txtNume"
                ValidationExpression="^[a-zA-ZăâîșțşţĂÂÎȘȚŞŢ -]+$" ErrorMessage="Numele poate conține doar litere."
                ForeColor="Red" Display="Dynamic" ValidationGroup="cauta"></asp:RegularExpressionValidator>

            <asp:Button ID="btnAfiseaza" runat="server" Text="Caută" ValidationGroup="cauta" />
            <asp:Button ID="btnToti" runat="server" Text="Toți angajații" CausesValidation="False" OnClick="btnToti_Click" />
            <br />
            <asp:Label ID="lblMesaj" runat="server" ForeColor="Red"></asp:Label>
            <hr />

            <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="False"
                HasPrintButton="True" HasExportButton="True"
                ToolPanelView="None" HasToggleGroupTreeButton="False"
                EnableDatabaseLogonPrompt="False" EnableParameterPrompt="False" />
    </div>
</asp:Content>
