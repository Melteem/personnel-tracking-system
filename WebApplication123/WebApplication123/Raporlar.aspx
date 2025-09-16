<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Raporlar.aspx.cs" Inherits="WebApplication123.Raporlar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <p>
        <table class="w-100">
            <tr>
                <td class="text-center" colspan="2" style="height: 24px; background-color: #FFFFCC">
                    <strong><span style="color: #FF0066; background-color: #FFFFCC">Raporlar Formu</span><span style="color: #FF0066; background-color: #FFFFFF"><br />
                    <br />
                    </span></strong></td>
            </tr>
            <tr>
                <td style="background-color: #FFFFCC">
                    <strong>
        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click1" OnClientClick="target='_blank'" PostBackUrl="~/PersonelİletişimRaporu.aspx" Text="Personel İletişim Raporu" style="color: #FF3399; font-weight: bold; background-color: #FFCCFF" />
                    </strong>
                    <br />
                    <br />
                    <br />
                </td>
                <td style="background-color: #FFFFCC">
                    <strong>
        <asp:Button ID="Button2" runat="server" OnClick="Button1_Click1" OnClientClick="target='_blank'" PostBackUrl="~/PersoneleGöreMaasListesiaspx.aspx" Text="Personele Göre Maaş Listesi" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
                    </strong>
                    <br />
                    <br />
                </td>
            </tr>
            <tr>
                <td style="background-color: #FFFFCC">
                    <strong>
        <asp:Button ID="Button3" runat="server" OnClick="Button1_Click1" OnClientClick="target='_blank'" PostBackUrl="~/PersoneleGöreYıllıkMaasGrafiği.aspx" Text="Personel Maaş Grafiği" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
                    </strong>
                </td>
                <td style="background-color: #FFFFCC">
                    <strong>
        <asp:Button ID="Button4" runat="server" OnClick="Button1_Click1" OnClientClick="target='_blank'" PostBackUrl="~/BölümeGörePersonelListesi.aspx" Text="Bölümlere Göre Personel Listesi" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
                    </strong>
                </td>
            </tr>
        </table>
    </p>
    </asp:Content>
