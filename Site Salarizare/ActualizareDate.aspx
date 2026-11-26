<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ActualizareDate.aspx.cs" Inherits="ActualizareDate" MasterPageFile="~/Site.master" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div>
        <h2>Actualizare Date</h2>
        <div class="auto-style2">
            <table style="border-style: solid; border-color: #00FF00; width: 100%; background-color: #FFFFFF;">
                <tr>
                    <td class="auto-style3">ID:&nbsp;&nbsp;&nbsp;
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        <asp:RegularExpressionValidator
                            ID="Regex"
                            runat="server"
                            ControlToValidate="TextBox1"
                            ValidationExpression="^\d+$"
                            ErrorMessage="Introdu un ID valid."
                            ForeColor="Red" />
                    </td>
                    <td class="auto-style3"></td>
                    <td class="auto-style3"></td>
                </tr>
                <tr>
                    <td>Nume:&nbsp;&nbsp;&nbsp;
                        <asp:TextBox ID="TextBox2" runat="server" ></asp:TextBox>
                        <asp:RegularExpressionValidator
                            ID="NameValidator"
                            runat="server"
                            ControlToValidate="TextBox2"
                            ValidationExpression="^[a-zA-Z' -]{1,40}$"
                            ErrorMessage="Introdu un nume valid."
                            ForeColor="Red" />

                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:Button ID="Button1" runat="server" Text="Caută"/>
                    </td>
                    <td class="auto-style5"></td>
                    <td class="auto-style5"></td>
                </tr>
            </table>
            <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>
            <br />
        </div>
        
    </div>
    <div class="auto-style4">
        <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1"
            EmptyDataText="Angajatul căutat nu există!"
            AutoGenerateColumns="False" DataKeyNames="NR_CRT">
            <Columns>
                <asp:CommandField ShowEditButton="true" EditText="Editează"
                    UpdateText="Salvează" CancelText="Anulează" />

                <asp:BoundField DataField="NR_CRT" HeaderText="ID" ReadOnly="True">
                    <HeaderStyle BackColor="Yellow" />
                    <ItemStyle BackColor="Yellow" />
                </asp:BoundField>

                <asp:TemplateField HeaderText="Nume">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("NUME") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Angajatul trebuie să aibă un nume!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1" ValidationExpression="^[a-zA-ZăâîșțĂÂÎȘȚ' -]{1,40}$" ErrorMessage="Introdu un nume valid." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("NUME") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Prenume">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("PRENUME") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" ErrorMessage="Angajatul trebuie să aibă un prenume!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextBox2" ValidationExpression="^[a-zA-ZăâîșțĂÂÎȘȚ' -]{1,40}$" ErrorMessage="Introdu un prenume valid." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%# Bind("PRENUME") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Funcție">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("FUNCTIE") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Angajatul trebuie să aibă o funcție!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="TextBox3" ValidationExpression="^[a-zA-ZăâîșțĂÂÎȘȚ' -]{1,40}$" ErrorMessage="Introdu o funcție validă." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label3" runat="server" Text='<%# Bind("FUNCTIE") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Salariu de bază">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("SALARIU_BAZA") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="TextBox4" ErrorMessage="Angajatul trebuie să aibă un salariu de bază!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" ControlToValidate="TextBox4" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Introdu un salariu valid." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label4" runat="server" Text='<%# Bind("SALARIU_BAZA") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Spor (%)">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("SPOR") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="TextBox5" ErrorMessage="HUOOOO, NU DAI SPOR LA ANGAJAT!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ControlToValidate="TextBox5" ValidationExpression="^([1-9][0-9]?|100)$" ErrorMessage="Introdu un procent valid (numere cuprinse între 1 și 100)." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label5" runat="server" Text='<%# Bind("SPOR") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Premii brute">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("PREMII_BRUTE") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6" ErrorMessage="HUOOOO, NU DAI PREMII LA ANGAJAT!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator6" runat="server" ControlToValidate="TextBox6" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Introdu un premiu valid." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label6" runat="server" Text='<%# Bind("PREMII_BRUTE") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Rețineri">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox7" runat="server" Text='<%# Bind("RETINERI") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="TextBox7" ErrorMessage="HUOOOO, PENALIZEZI ANGAJATUL!" ForeColor="Red"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator7" runat="server" ControlToValidate="TextBox7" ValidationExpression="^\d+(\.\d{1,2})?$" ErrorMessage="Introdu o reținere validă." ForeColor="Red"></asp:RegularExpressionValidator>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label7" runat="server" Text='<%# Bind("PREMII_BRUTE") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="TOTAL_BRUT" HeaderText="Total brut" ReadOnly="True">
                <HeaderStyle BackColor="Yellow" />
                <ItemStyle BackColor="Yellow" />
                </asp:BoundField>
                <asp:BoundField DataField="BRUT_IMPOZITABIL" HeaderText="Brut impozitabil" ReadOnly="True">
                <HeaderStyle BackColor="Yellow" />
                <ItemStyle BackColor="Yellow" />
                </asp:BoundField>
                <asp:BoundField DataField="IMPOZIT" HeaderText="Impozit" ReadOnly="True">
                <HeaderStyle BackColor="Yellow" />
                <ItemStyle BackColor="Yellow" />
                </asp:BoundField>
                <asp:BoundField DataField="CAS" HeaderText="CAS" ReadOnly="True">
                <HeaderStyle BackColor="Yellow" />
                <ItemStyle BackColor="Yellow" />
                </asp:BoundField>
                <asp:BoundField DataField="CASS" HeaderText="CASS" ReadOnly="True" >

                <HeaderStyle BackColor="Yellow" />
                <ItemStyle BackColor="Yellow" />
                </asp:BoundField>

                <asp:BoundField DataField="VIRAT_CARD" HeaderText="Virat card" ReadOnly="True">
                    <HeaderStyle BackColor="Yellow" />
                    <ItemStyle BackColor="Yellow" />
                </asp:BoundField>
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            CancelSelectOnNullParameter="False"
            SelectCommand="SELECT * FROM ANGAJATI
                           WHERE nr_crt = NVL(:ID, nr_crt)
                             AND UPPER(nume) = UPPER(NVL(:NUME, nume))
                           ORDER BY nr_crt"
            UpdateCommand="UPDATE ANGAJATI
                              SET nume = :NUME,
                                  prenume = :PRENUME,
                                  functie = :FUNCTIE,
                                  salariu_baza = :SALARIU_BAZA,
                                  spor = NVL(:SPOR, 0),
                                  premii_brute = NVL(:PREMII_BRUTE, 0),
                                  retineri = NVL(:RETINERI, 0)
                            WHERE nr_crt = :NR_CRT">
            <SelectParameters>
                <asp:ControlParameter ControlID="TextBox1" Name="ID" PropertyName="Text" Type="Int32" />
                <asp:ControlParameter ControlID="TextBox2" Name="NUME" PropertyName="Text" Type="String" />
            </SelectParameters>
            <UpdateParameters>
                <%-- Ordinea trebuie să fie identică cu ordinea variabilelor de legare din UpdateCommand --%>
                <asp:Parameter Name="NUME" Type="String" />
                <asp:Parameter Name="PRENUME" Type="String" />
                <asp:Parameter Name="FUNCTIE" Type="String" />
                <asp:Parameter Name="SALARIU_BAZA" Type="Decimal" />
                <asp:Parameter Name="SPOR" Type="Int32" />
                <asp:Parameter Name="PREMII_BRUTE" Type="Decimal" />
                <asp:Parameter Name="RETINERI" Type="Decimal" />
                <asp:Parameter Name="NR_CRT" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </div>
</asp:Content>
<asp:Content ID="Content1" runat="server" contentplaceholderid="head">
    <style type="text/css">
    .auto-style2 {
        height: 132px;
    }
    .auto-style3 {
        height: 26px;
    }
        .auto-style4 {
            height: 209px;
        }
        .auto-style5 {
            height: 33px;
        }
        </style>
</asp:Content>

