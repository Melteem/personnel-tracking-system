<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PersonelVeriGirişFormu.aspx.cs" Inherits="WebApplication123.PersonelVeriGirişFormu" %>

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
            width: 213px;
            background-color: #FFFFCC;
        }
        .auto-style3 {
            text-align: center;
            color: #FF0066;
        }
        .auto-style4 {
            background-color: #FFFFCC;
        }
        .auto-style5 {
            color: #FF3399;
        }
        .auto-style6 {
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style7 {
            width: 213px;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style8 {
            width: 213px;
            height: 42px;
            background-color: #FFFFCC;
        }
        .auto-style9 {
            height: 42px;
            background-color: #FFFFCC;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style4" colspan="4">
                        <h2 class="auto-style3">Personel Veri Giriş Formu</h2>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Ad:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                    <td class="auto-style6">Soyadı:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Cinsiyet:</td>
                    <td class="auto-style4">
                        <asp:RadioButtonList ID="RadioButtonList1" runat="server" AutoPostBack="True" RepeatDirection="Horizontal" CssClass="auto-style5">
                            <asp:ListItem Selected="True" Value="1">Erkek</asp:ListItem>
                            <asp:ListItem Value="2">Kadın</asp:ListItem>
                        </asp:RadioButtonList>
                    </td>
                    <td class="auto-style6">Doğum Tarihi:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox6" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Ünvanı:</td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList2" runat="server" CssClass="auto-style5" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Unvan" DataValueField="K_ID">
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style6">Bölümü:</td>
                    <td class="auto-style6">
                        <asp:DropDownList ID="DropDownList4" runat="server" CssClass="auto-style5" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="Bolum_Adi" DataValueField="Bolum_ID">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">İşe Giriş Tarihi:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                    <td class="auto-style6">İş Tel:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox7" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Cep Tel:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                    <td class="auto-style6">Email:</td>
                    <td class="auto-style4">
                        <asp:TextBox ID="TextBox8" runat="server" CssClass="auto-style5"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">Adresi:</td>
                    <td colspan="3" class="auto-style4">
                        <asp:TextBox ID="TextBox5" runat="server" Width="901px" CssClass="auto-style5"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">İlçesi:</td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList3" runat="server" CssClass="auto-style5" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="Ilce_Adi" DataValueField="K_ID">
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style6">İli:</td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="auto-style5" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="Il_Adi" DataValueField="K_ID">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [K_ID], [Unvan] FROM [tbl_Kategoriler]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style4">
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Bolum_ID], [Bolum_Adi] FROM [tbl_Bolumler]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style6">Aktif Mi?:</td>
                    <td class="auto-style4">
                        <asp:CheckBox ID="CheckBox1" runat="server" CssClass="auto-style5" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style8">
                        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [K_ID], [Ilce_Adi] FROM [tbl_Kategoriler]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style9">
                        <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [K_ID], [Il_Adi] FROM [tbl_Kategoriler]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style9">
                        <asp:Button ID="Button1" runat="server" Text="Veriyi Kaydet" OnClick="Button1_Click1" />
                    </td>
                    <td class="auto-style9">
                        <asp:Button ID="Button2" runat="server" OnClientClick="window.close()" Text="Kapat" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" InsertCommand="INSERT INTO tbl_Personeller(Pers_Adi, Pers_Soyadi, Pers_DTarihi, Pers_Giris_Tarihi, Pers_Adresi, Pers_Ilcesi, Pers_Ili, Pers_Tel, Pers_Cep, Pers_Email, Bolum_ID, Cinsiyet_ID, Unvan_ID, Pers_Aktif_Mi, Kaydeden) VALUES (@Pers_Adi, @Pers_Soyadi, @Pers_DTarihi, @Pers_Giris_Tarihi, @Pers_Adresi, @Pers_Ilcesi, @Pers_Ili, @Pers_Tel, @Pers_Cep, @Pers_Email, @Bolum_ID, @Cinsiyet_ID, @Unvan_ID, @Pers_Aktif_Mi, @Kaydeden)" SelectCommand="SELECT [Pers_ID], [Pers_Adi], [Pers_Soyadi], [Pers_DTarihi], [Pers_Adresi], [Pers_Giris_Tarihi], [Pers_Ilcesi], [Pers_Ili], [Pers_Tel], [Bolum_ID], [Cinsiyet_ID], [Unvan_ID], [Pers_Cep], [Pers_Email], [Kaydeden], [Pers_Aktif_Mi] FROM [tbl_Personeller]">
                            <InsertParameters>
                                <asp:Parameter Name="Pers_Adi" />
                                <asp:Parameter Name="Pers_Soyadi" />
                                <asp:Parameter Name="Pers_DTarihi" />
                                <asp:Parameter Name="Pers_Giris_Tarihi" />
                                <asp:Parameter Name="Pers_Adresi" />
                                <asp:Parameter Name="Pers_Ilcesi" />
                                <asp:Parameter Name="Pers_Ili" />
                                <asp:Parameter Name="Pers_Tel" />
                                <asp:Parameter Name="Pers_Cep" />
                                <asp:Parameter Name="Pers_Email" />
                                <asp:Parameter Name="Bolum_ID" />
                                <asp:Parameter Name="Cinsiyet_ID" />
                                <asp:Parameter Name="Unvan_ID" />
                                <asp:Parameter Name="Pers_Aktif_Mi" />
                                <asp:Parameter Name="Kaydeden" />
                            </InsertParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td class="auto-style4">
                        <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Kullanici_ID], [Kullanici_Adi] FROM [tbl_Kullanicilar]"></asp:SqlDataSource>
                        <asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>
                    </td>
                    <td class="auto-style4">Kaydeden:</td>
                    <td class="auto-style4">
                        <asp:DropDownList ID="DropDownList5" runat="server" CssClass="auto-style5" DataSourceID="SqlDataSource6" DataTextField="Kullanici_Adi" DataValueField="Kullanici_Adi">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        &nbsp;</td>
                    <td class="auto-style4">
                        &nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
