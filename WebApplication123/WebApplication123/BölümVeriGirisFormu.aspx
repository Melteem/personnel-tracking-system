<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BölümVeriGirisFormu.aspx.cs" Inherits="WebApplication123.BölümVeriGirisFormu" %>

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
            width: 479px;
            background-color: #FFFFCC;
        }
        .auto-style4 {
            width: 479px;
        }
        .auto-style5 {
            background-color: #FFFFCC;
        }
        .auto-style6 {
            width: 479px;
            height: 334px;
        }
        .auto-style7 {
            height: 334px;
            background-color: #FFFFCC;
        }
        .auto-style8 {
            color: #FF3399;
            background-color: #FFCCFF;
        }
        .auto-style9 {
            width: 479px;
            background-color: #FFFFCC;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="auto-style1">
            <tr>
                <td class="auto-style3">
                    <h2>Bölümler Veri Giriş Formu</h2>
                </td>
                <td class="auto-style2"></td>
            </tr>
            <tr>
                <td class="auto-style4">&nbsp;</td>
                <td class="auto-style5">&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style6">
                    <asp:GridView ID="GridView1" runat="server" Height="180px" Width="249px" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="Bolum_ID" DataSourceID="SqlDataSource1" CssClass="auto-style5">
                        <Columns>
                            <asp:CommandField ShowEditButton="True" />
                            <asp:BoundField DataField="Bolum_ID" HeaderText="Bolum_ID" ReadOnly="True" SortExpression="Bolum_ID" />
                            <asp:BoundField DataField="Bolum_Adi" HeaderText="Bolum_Adi" SortExpression="Bolum_Adi" />
                            <asp:BoundField DataField="Bolum_Tel" HeaderText="Bolum_Tel" SortExpression="Bolum_Tel" />
                            <asp:BoundField DataField="Yonetici_ID" HeaderText="Yonetici_ID" SortExpression="Yonetici_ID" />
                        </Columns>
                    </asp:GridView>
                    <br />
                </td>
                <td class="auto-style7"></td>
            </tr>
            <tr>
                <td class="auto-style9">
                    <asp:Button ID="Button2" runat="server" Text="Yeni Bölüm Veri Gİrişini Aç" CssClass="auto-style8" />
                </td>
                <td class="auto-style5">
                    <asp:Button ID="Button1" runat="server" OnClientClick="window.close()" Text="Sayfayı Kapat" CssClass="auto-style8" />
                </td>
            </tr>
            <tr>
                <td class="auto-style9">
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" InsertCommand="INSERT INTO tbl_Bolumler(Bolum_Adi, Bolum_Tel, Yonetici_ID) VALUES (@Bolum_Adi, @Bolum_Tel, @Yonetici_ID)" SelectCommand="SELECT [Bolum_ID], [Bolum_Adi], [Bolum_Tel], [Yonetici_ID] FROM [tbl_Bolumler]" UpdateCommand="UPDATE tbl_Bolumler SET Bolum_Adi = @Bolum_Adi, Bolum_Tel = @Bolum_Tel, Yonetici_ID = @Yonetici_ID WHERE Bolum_ID=@Bolum_ID">
                        <InsertParameters>
                            <asp:Parameter Name="Bolum_Adi" />
                            <asp:Parameter Name="Bolum_Tel" />
                            <asp:Parameter Name="Yonetici_ID" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Bolum_Adi" />
                            <asp:Parameter Name="Bolum_Tel" />
                            <asp:Parameter Name="Yonetici_ID" />
                            <asp:Parameter Name="Bolum_ID" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
                <td class="auto-style5">
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">
                    <asp:SqlDataSource ID="SqlDataSource2" runat="server"></asp:SqlDataSource>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style4">
                    &nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
