<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MaasVeriGüncelleme.aspx.cs" Inherits="WebApplication123.MaasVeriGüncelleme" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
            background-color: #FFFFCC;
        }
        .auto-style3 {
            height: 26px;
            width: 640px;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style4 {
            width: 640px;
            background-color: #FFFFCC;
        }
        .auto-style5 {
            background-color: #FFFFCC;
        }
        .auto-style6 {
            color: #FF0066;
        }
        .auto-style7 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td colspan="2" class="auto-style5">
                    <h2 class="auto-style6">Maaş Güncelleme</h2>
                    <p>
                        &nbsp;</p>
                </td>
            </tr>
            <tr>
                <td class="auto-style3"><strong>Personel Seç:</strong></td>
                <td class="auto-style2">
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Adi" DataValueField="Pers_ID">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="2" class="auto-style5">
                    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="Maas_ID" DataSourceID="SqlDataSource2" CssClass="auto-style5">
                        <Columns>
                            <asp:CommandField ShowEditButton="True" />
                            <asp:BoundField DataField="Maas_ID" HeaderText="Maas_ID" ReadOnly="True" SortExpression="Maas_ID" />
                            <asp:BoundField DataField="Maas_Tarihi" HeaderText="Maas_Tarihi" SortExpression="Maas_Tarihi" />
                            <asp:BoundField DataField="Maas_Tutari" HeaderText="Maas_Tutari" SortExpression="Maas_Tutari" />
                            <asp:BoundField DataField="Maas_Komisyonu" HeaderText="Maas_Komisyonu" SortExpression="Maas_Komisyonu" />
                            <asp:BoundField DataField="Ay_ID" HeaderText="Ay_ID" SortExpression="Ay_ID" />
                        </Columns>
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Adi] FROM [tbl_Personeller]"></asp:SqlDataSource>
                </td>
                <td class="auto-style5">
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Maas_ID], [Maas_Tarihi], [Maas_Komisyonu], [Ay_ID], [Maas_Tutari] FROM [tbl_Maaslar] WHERE ([Pers_ID] = @Pers_ID)" UpdateCommand="UPDATE tbl_Maaslar SET Maas_Tarihi = @Maas_Tarihi,  Maas_Tutari = @Maas_Tutari, Maas_Komisyonu = @Maas_Komisyonu, Ay_ID = @Ay_ID
where Maas_ID=@Maas_ID">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="DropDownList1" Name="Pers_ID" PropertyName="SelectedValue" Type="Int32" />
                        </SelectParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Maas_Tarihi" />
                            <asp:Parameter Name="Maas_Tutari" />
                            <asp:Parameter Name="Maas_Komisyonu" />
                            <asp:Parameter Name="Ay_ID" />
                            <asp:Parameter Name="Maas_ID" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <asp:Button ID="Button1" runat="server" OnClientClick="target='_blank'" PostBackUrl="~/Formlar.aspx" Text="Kapat" CssClass="auto-style7" />
                </td>
                <td class="auto-style5">&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
