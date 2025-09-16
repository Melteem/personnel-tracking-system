<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Formlar.aspx.cs" Inherits="WebApplication123.Formlar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <table class="w-100">
    <tr>
        <td class="text-center" colspan="2" style="height: 25px; background-color: #FFFFCC">
            <h2><strong><span style="color: #FF0066; background-color: #FFFFCC">PMTP Formları</span></strong></h2>
        </td>
    </tr>
    <tr>
        <td style="height: 24px; background-color: #FFFFCC"></td>
        <td style="height: 24px; background-color: #FFFFCC"></td>
    </tr>
    <tr>
        <td style="background-color: #FFFFCC">
            <strong>
            <asp:Button ID="Button3" runat="server" OnClientClick="target='_blank'" PostBackUrl="~/PersonelVeriGirişFormu.aspx" Text="Personel Veri giriş formu" OnClick="Button3_Click" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
        <td style="background-color: #FFFFCC">
            <strong>
            <asp:Button ID="Button5" runat="server" Text="Maaş Veri Giriş Formu" OnClientClick="target='_blank'" PostBackUrl="~/MaasVeriGirisFormu.aspx" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
    </tr>
    <tr>
        <td style="background-color: #FFFFCC">&nbsp;</td>
        <td style="background-color: #FFFFCC">&nbsp;</td>
    </tr>
    <tr>
        <td style="height: 24px; background-color: #FFFFCC;">
            <strong>
            <asp:Button ID="Button4" runat="server" Text="Personel Veri Güncelleme Formu" OnClientClick="target='_blank'" PostBackUrl="~/PersonelVeriGüncellemeFormu.aspx" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
        <td style="height: 24px; background-color: #FFFFCC;">
            <strong>
            <asp:Button ID="Button6" runat="server" Text="Maaş Veri  Güncelleme Formu" OnClick="Button6_Click" OnClientClick="target='_blank'" PostBackUrl="~/MaasVeriGüncelleme.aspx" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
    </tr>
    <tr>
        <td style="background-color: #FFFFCC">&nbsp;</td>
        <td style="background-color: #FFFFCC">&nbsp;</td>
    </tr>
    <tr>
        <td style="height: 24px; background-color: #FFFFCC;">
            <strong>
            <asp:Button ID="Button8" runat="server" Text="Bölüm Veri Güncelleme  Formu" OnClientClick="target='_blank'" PostBackUrl="~/BölümVeriGüncellemeFormu.aspx" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
        <td style="height: 24px; background-color: #FFFFCC;">
            <strong>
            <asp:Button ID="Button7" runat="server" Text="Bölüm Veri Giriş Formu" OnClientClick="target='_blank'" PostBackUrl="~/BölümVeriGirisFormu.aspx" style="font-weight: bold; color: #FF3399; background-color: #FFCCFF" />
            </strong>
        </td>
    </tr>
    <tr>
        <td style="background-color: #FFFFCC">&nbsp;</td>
        <td style="background-color: #FFFFCC">&nbsp;</td>
    </tr>
</table>
</asp:Content>
