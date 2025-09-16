using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication123
{
    public partial class PersonelVeriGirişFormu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
       

        protected void Button1_Click1(object sender, EventArgs e)
        {
           
                SqlDataSource5.InsertParameters["Pers_Adi"].DefaultValue = TextBox2.Text;
                SqlDataSource5.InsertParameters["Pers_Soyadi"].DefaultValue = TextBox1.Text;
                SqlDataSource5.InsertParameters["Cinsiyet_ID"].DefaultValue = RadioButtonList1.SelectedValue;
                SqlDataSource5.InsertParameters["Pers_DTarihi"].DefaultValue = TextBox6.Text;
                SqlDataSource5.InsertParameters["Unvan_ID"].DefaultValue = DropDownList2.Text;
                SqlDataSource5.InsertParameters["Bolum_ID"].DefaultValue = DropDownList4.Text;
                SqlDataSource5.InsertParameters["Pers_Giris_Tarihi"].DefaultValue = TextBox3.Text;
                SqlDataSource5.InsertParameters["Pers_Tel"].DefaultValue = TextBox7.Text;
                SqlDataSource5.InsertParameters["Pers_Cep"].DefaultValue = TextBox4.Text;
                SqlDataSource5.InsertParameters["Pers_Email"].DefaultValue = TextBox8.Text;
                SqlDataSource5.InsertParameters["Pers_Adresi"].DefaultValue = TextBox5.Text;
                SqlDataSource5.InsertParameters["Pers_Ilcesi"].DefaultValue = DropDownList3.Text;
                SqlDataSource5.InsertParameters["Pers_Ili"].DefaultValue = DropDownList1.Text;
                SqlDataSource5.InsertParameters["Kaydeden"].DefaultValue = DropDownList5.Text;
                bool d = false;
                if (CheckBox1.Checked == true)
                {
                    d = true;
                }
                SqlDataSource5.InsertParameters["Pers_Aktif_Mi"].DefaultValue = d.ToString(); ;
                int s = SqlDataSource5.Insert();
                if (s > 0)
                {
                    Label1.Text = "Yeni Personel verisi: <b>" + TextBox2.Text + "</b><p>Başarı ile Eklendi";
                    Label1.Visible = true;
                }
                else
                    Label1.Text = "Yeni Personel Kaydı Başarısız. Verilerinizi Kontrol ettikten sonra Tekrar deneyiniz";
                Label1.Visible = true;
            }
        }
    }