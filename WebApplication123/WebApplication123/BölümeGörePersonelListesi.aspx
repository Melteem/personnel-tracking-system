<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BölümeGörePersonelListesi.aspx.cs" Inherits="WebApplication123.BölümeGörePersonelListesi" %>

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
            font-weight: normal;
            width: 462px;
            background-color: #FFFFCC;
        }
        .auto-style3 {
            width: 462px;
        }
        .auto-style4 {
            background-color: #FFFFCC;
        }
        .auto-style5 {
            width: 462px;
            background-color: #FFFFCC;
        }
        .auto-style6 {
            color: #FF0066;
        }
        .auto-style7 {
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style8 {
            background-color: #FFCCFF;
        }
        .auto-style9 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2 class="auto-style4">Bölümlere Göre Personel Listesi</h2>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2">
                        <h2 class="auto-style6">Bölümlere Göre Personel Listesi</h2>
                        <p class="auto-style6">
                            &nbsp;</p>
                    </td>
                    <td class="auto-style4">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2"><strong><span class="auto-style7">Bölüm Seçiniz:</span></strong></td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Bolum_Adi" DataValueField="Bolum_ID" CssClass="auto-style8">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="Pers_ID" DataSourceID="SqlDataSource2" CssClass="auto-style4">
                            <Columns>
                                <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" ReadOnly="True" SortExpression="Pers_ID" />
                                <asp:BoundField DataField="Pers_Isim" HeaderText="Pers_Isim" ReadOnly="True" SortExpression="Pers_Isim" />
                                <asp:BoundField DataField="Unvan_ID" HeaderText="Unvan_ID" SortExpression="Unvan_ID" />
                                <asp:BoundField DataField="Pers_Tel" HeaderText="Pers_Tel" SortExpression="Pers_Tel" />
                                <asp:BoundField DataField="Pers_Giris_Tarihi" HeaderText="Pers_Giris_Tarihi" SortExpression="Pers_Giris_Tarihi" />
                                <asp:BoundField DataField="Pers_Cep" HeaderText="Pers_Cep" SortExpression="Pers_Cep" />
                                <asp:BoundField DataField="Pers_Email" HeaderText="Pers_Email" SortExpression="Pers_Email" />
                                <asp:CheckBoxField DataField="Pers_Aktif_Mi" HeaderText="Pers_Aktif_Mi" SortExpression="Pers_Aktif_Mi" />
                            </Columns>
                        </asp:GridView>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim], [Unvan_ID], [Pers_Tel],[Pers_Giris_Tarihi], [Pers_Cep], [Pers_Email], [Pers_Aktif_Mi] FROM [tbl_Personeller] WHERE([Bolum_ID]=@Bolum_ID)">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="DropDownList1" Name="Bolum_ID" PropertyName="SelectedValue" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td class="auto-style4">
                        <asp:Button ID="Button1" runat="server" OnClientClick="window.close()" Text="Sayfayı Kapat" CssClass="auto-style9" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Bolum_ID], [Bolum_Adi] FROM [tbl_Bolumler]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style4">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        &nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
