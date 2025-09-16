<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PersonelVeriGüncellemeFormu.aspx.cs" Inherits="WebApplication123.PersonelVeriGüncellemeFormu" %>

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
            text-align: left;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style4 {
            background-color: #FFFFCC;
        }
        .auto-style5 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
        .auto-style6 {
            background-color: #FFCCFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style4">
                        <h2 class="auto-style2">Personel Verilerini Güncelleme</h2>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3"><strong>Personel Seçiniz:</strong></td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Isim" DataValueField="Pers_ID" CssClass="auto-style6">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:DetailsView ID="DetailsView1" runat="server" Height="50px" Width="125px" AllowPaging="True" AutoGenerateRows="False" DataKeyNames="Pers_ID" DataSourceID="SqlDataSource2">
                            <Fields>
                                <asp:BoundField DataField="Pers_ID" HeaderText="Pers_ID" ReadOnly="True" SortExpression="Pers_ID" />
                                <asp:BoundField DataField="Pers_Adi" HeaderText="Pers_Adi" SortExpression="Pers_Adi" />
                                <asp:BoundField DataField="Pers_Soyadi" HeaderText="Pers_Soyadi" SortExpression="Pers_Soyadi" />
                                <asp:BoundField DataField="Pers_DTarihi" HeaderText="Pers_DTarihi" SortExpression="Pers_DTarihi" />
                                <asp:BoundField DataField="Pers_Giris_Tarihi" HeaderText="Pers_Giris_Tarihi" SortExpression="Pers_Giris_Tarihi" />
                                <asp:BoundField DataField="Pers_Cikis_Tarihi" HeaderText="Pers_Cikis_Tarihi" SortExpression="Pers_Cikis_Tarihi" />
                                <asp:BoundField DataField="Pers_Adresi" HeaderText="Pers_Adresi" SortExpression="Pers_Adresi" />
                                <asp:BoundField DataField="Pers_Ilcesi" HeaderText="Pers_Ilcesi" SortExpression="Pers_Ilcesi" />
                                <asp:BoundField DataField="Pers_Ili" HeaderText="Pers_Ili" SortExpression="Pers_Ili" />
                                <asp:BoundField DataField="Pers_Tel" HeaderText="Pers_Tel" SortExpression="Pers_Tel" />
                                <asp:BoundField DataField="Pers_Cep" HeaderText="Pers_Cep" SortExpression="Pers_Cep" />
                                <asp:BoundField DataField="Pers_Email" HeaderText="Pers_Email" SortExpression="Pers_Email" />
                                <asp:BoundField DataField="Unvan_ID" HeaderText="Unvan_ID" SortExpression="Unvan_ID" />
                                <asp:BoundField DataField="Pers_Maas" HeaderText="Pers_Maas" SortExpression="Pers_Maas" />
                                <asp:BoundField DataField="Bolum_ID" HeaderText="Bolum_ID" SortExpression="Bolum_ID" />
                                <asp:CheckBoxField DataField="Pers_Aktif_Mi" HeaderText="Pers_Aktif_Mi" SortExpression="Pers_Aktif_Mi" />
                                <asp:CommandField ShowEditButton="True" />
                            </Fields>
                        </asp:DetailsView>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim] FROM [tbl_Personeller]"></asp:SqlDataSource>
                        <asp:Button ID="Button1" runat="server" OnClientClick="window.close()" Text="Sayfayı Kapat" CssClass="auto-style5" />
                    </td>
                    <td class="auto-style4">
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Adi], [Pers_Soyadi], [Pers_DTarihi], [Pers_Giris_Tarihi], [Pers_Cikis_Tarihi], [Pers_Adresi], [Pers_Ilcesi], [Pers_Ili], [Pers_Tel], [Pers_Cep], [Pers_Email], [Unvan_ID], [Pers_Maas], [Bolum_ID], [Pers_Aktif_Mi] FROM [tbl_Personeller] WHERE Pers_ID=@Pers_ID" UpdateCommand="UPDATE tbl_Personeller SET Pers_Adi = @Pers_Adi, Pers_Soyadi = @Pers_Soyadi, Pers_DTarihi = @Pers_DTarihi, Pers_Giris_Tarihi = @Pers_Giris_Tarihi, Pers_Cikis_Tarihi = @Pers_Cikis_Tarihi, Pers_Adresi = @Pers_Adresi, Pers_Ilcesi = @Pers_Ilcesi, Pers_Ili = @Pers_Ili, Pers_Tel = @Pers_Tel, Pers_Cep = @Pers_Cep, Pers_Email = @Pers_Email, Bolum_ID = @Bolum_ID, Unvan_ID = @Unvan_ID, Pers_Aktif_Mi = @Pers_Aktif_Mi WHERE Pers_ID=@Pers_ID">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="DropDownList1" Name="Pers_ID" PropertyName="SelectedValue" />
                            </SelectParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="Pers_Adi" />
                                <asp:Parameter Name="Pers_Soyadi" />
                                <asp:Parameter Name="Pers_DTarihi" />
                                <asp:Parameter Name="Pers_Giris_Tarihi" />
                                <asp:Parameter Name="Pers_Cikis_Tarihi" />
                                <asp:Parameter Name="Pers_Adresi" />
                                <asp:Parameter Name="Pers_Ilcesi" />
                                <asp:Parameter Name="Pers_Ili" />
                                <asp:Parameter Name="Pers_Tel" />
                                <asp:Parameter Name="Pers_Cep" />
                                <asp:Parameter Name="Pers_Email" />
                                <asp:Parameter Name="Bolum_ID" />
                                <asp:Parameter Name="Unvan_ID" />
                                <asp:Parameter Name="Pers_Aktif_Mi" />
                                <asp:Parameter Name="Pers_ID" />
                            </UpdateParameters>
                        </asp:SqlDataSource>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
