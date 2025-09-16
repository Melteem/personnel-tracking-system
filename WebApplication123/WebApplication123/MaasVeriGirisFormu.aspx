<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MaasVeriGirisFormu.aspx.cs" Inherits="WebApplication123.MaasVeriGirisFormu" %>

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
            color: #FF0066;
        }
        .auto-style4 {
            background-color: #FFFFCC;
        }
        .auto-style5 {
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style6 {
            height: 26px;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style8 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
        .auto-style9 {
            background-color: #FFCCFF;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td colspan="2" class="auto-style4">
                    <h2 class="auto-style3">Personel Maaşları Veri Giriş Formu</h2>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [Pers_ID], [Pers_Isim] FROM [tbl_Personeller]"></asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT [K_ID], [Ay_Adi] FROM [tbl_Kategoriler]"></asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" InsertCommand="INSERT INTO tbl_Maaslar(Pers_ID, Maas_Tarihi, Maas_Tutari, Maas_Komisyonu, Ay_ID) VALUES (@Pers_ID, @Maas_Tarihi, @Maas_Tutari, @Maas_Komisyonu, @Ay_ID)" SelectCommand="SELECT [Pers_ID], [Maas_Tarihi], [Maas_Tutari], [Maas_Komisyonu], [Maas_Toplam], [Ay_ID], [Maas_Yili] FROM [tbl_Maaslar]">
                        <InsertParameters>
                            <asp:Parameter Name="Pers_ID" />
                            <asp:Parameter Name="Maas_Tarihi" />
                            <asp:Parameter Name="Maas_Tutari" />
                            <asp:Parameter Name="Maas_Komisyonu" />
                            <asp:Parameter Name="Ay_ID" />
                        </InsertParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td class="auto-style5"><strong>Pers Adı:</strong></td>
                <td class="auto-style4">
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="Pers_Isim" DataValueField="Pers_ID" CssClass="auto-style9">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style5"><strong>Tarihi:</strong></td>
                <td class="auto-style4">
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style5"><strong>Ay:</strong></td>
                <td class="auto-style4">
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="Ay_Adi" DataValueField="K_ID" CssClass="auto-style9">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td class="auto-style6"><strong>Maaş:</strong></td>
                <td class="auto-style2">
                    <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style6"><strong>Komisyon</strong></td>
                <td class="auto-style2">
                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Button ID="Button1" runat="server" Text="Veriyi Kaydet" CssClass="auto-style8" OnClick="Button1_Click" />
                </td>
                <td class="auto-style2">
                    <asp:Button ID="Button2" runat="server" OnClientClick="window.close()" Text="Kapat" CssClass="auto-style8" />
                </td>
            </tr>
            <tr>
                <td class="auto-style2">
                    <asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>
                </td>
                <td class="auto-style2">
                    &nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
