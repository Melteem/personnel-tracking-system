<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PersoneleGöreYıllıkMaasGrafiği.aspx.cs" Inherits="WebApplication123.PersoneleGöreYıllıkMaasGrafiği" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            background-color: #FFFFCC;
        }
        .auto-style2 {
            text-align: center;
            color: #FF0066;
            background-color: #FFFFCC;
        }
        .auto-style3 {
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
            text-align: left;
            width: 476px;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style5 {
            width: 476px;
        }
        .auto-style6 {
            background-color: #FFFFCC;
        }
        .auto-style7 {
            width: 476px;
            background-color: #FFFFCC;
        }
        .auto-style8 {
            color: #FF3399;
            background-color: #FFCCCC;
        }
        .auto-style9 {
            height: 26px;
            text-align: left;
            color: #FF3399;
            background-color: #FFFFCC;
        }
        .auto-style10 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style9" colspan="2">
                        <h2 class="auto-style10">Toplam Personel Maaşları Grafiği</h2>
                        <p class="auto-style10">
                            &nbsp;</p>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4"><strong>Yıl Seçiniz:</strong></td>
                    <td class="auto-style3">
                        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" CssClass="auto-style6" DataSourceID="SqlDataSource2" DataTextField="Maas_Yili" DataValueField="Maas_Yili">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlDataSource1">
                            <Series>
                                <asp:Series Name="Series1" XValueMember="Personel" YValueMembers="Toplam">
                                </asp:Series>
                            </Series>
                            <ChartAreas>
                                <asp:ChartArea Name="ChartArea1">
                                </asp:ChartArea>
                            </ChartAreas>
                        </asp:Chart>
                    </td>
                    <td class="auto-style6">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT tbl_Personeller.Pers_Adi AS Personel, tbl_Maaslar.Maas_Yili AS Yıl, SUM(tbl_Maaslar.Maas_Toplam) AS Toplam FROM tbl_Maaslar INNER JOIN tbl_Personeller ON tbl_Maaslar.Pers_ID = tbl_Personeller.Pers_ID GROUP BY tbl_Personeller.Pers_Adi, tbl_Maaslar.Maas_Yili"></asp:SqlDataSource>
                    </td>
                    <td>
                        <asp:Button ID="Button1" runat="server" OnClientClick="window.close()" Text="Sayfayı Kapat" CssClass="auto-style8" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_ptmpConnectionString %>" SelectCommand="SELECT DISTINCT [Maas_Yili] FROM [tbl_Maaslar]"></asp:SqlDataSource>
                    </td>
                    <td class="auto-style6">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td class="auto-style6">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
