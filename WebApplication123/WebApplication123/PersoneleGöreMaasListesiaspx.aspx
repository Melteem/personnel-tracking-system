<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PersoneleGöreMaasListesiaspx.aspx.cs" Inherits="WebApplication123.PersoneleGöreMaasListesiaspx" %>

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
            text-align: center;
            color: #FF0066;
        }
        .auto-style3 {
            background-color: #FFFFCC;
        }
        .auto-style4 {
            color: #FF3399;
        }
        .auto-style5 {
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style6 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
        .auto-style7 {
            height: 312px;
            background-color: #FFFFCC;
            width: 741px;
        }
        .auto-style8 {
            color: #FF3399;
            height: 312px;
            background-color: #FFFFCC;
        }
        .auto-style9 {
            color: #FF3399;
            background-color: #FFFFCC;
            width: 741px;
        }
        .auto-style10 {
            background-color: #FFFFCC;
            width: 741px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td colspan="2" class="auto-style3">
                        <h2 class="auto-style2">Peronele Göre Maaş Listesi</h2>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9">Personel Seçiniz:</td>
                    <td class="auto-style3">
                        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Isim" DataValueField="Pers_ID" CssClass="auto-style4">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataSourceID="SqlDataSource2" CssClass="auto-style5">
                            <Columns>
                                <asp:BoundField DataField="Maas_Yili" HeaderText="Maas_Yili" ReadOnly="True" SortExpression="Maas_Yili" />
                                <asp:BoundField DataField="Ay_ID" HeaderText="Ay_ID" SortExpression="Ay_ID" />
                                <asp:BoundField DataField="Maas_Tutari" HeaderText="Maas_Tutari" SortExpression="Maas_Tutari" />
                                <asp:BoundField DataField="Maas_Komisyonu" HeaderText="Maas_Komisyonu" SortExpression="Maas_Komisyonu" />
                                <asp:BoundField DataField="Maas_Toplam" HeaderText="Maas_Toplam" ReadOnly="True" SortExpression="Maas_Toplam" />
                            </Columns>
                        </asp:GridView>
                    </td>
                    <td class="auto-style8"></td>
                </tr>
                <tr>
                    <td class="auto-style9">&nbsp;</td>
                    <td class="auto-style3">
                        <asp:Button ID="Button1" runat="server" OnClientClick="window.close()" Text="Sayfayı Kapat" CssClass="auto-style6" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style10">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim] FROM [tbl_Personeller]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style3">
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Maas_Yili], [Ay_ID], [Maas_Tutari], [Maas_Komisyonu], [Maas_Toplam] FROM [tbl_Maaslar] WHERE ([Pers_ID]=@Pers_ID)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="DropDownList1" Name="Pers_ID" PropertyName="SelectedValue" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
