using System;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang.Admin
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(connStr);

            SqlCommand cmd = new SqlCommand(
                "SELECT * FROM Admins WHERE Email=@e AND Password=@p", conn);

            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPass.Text);

            conn.Open();
            SqlDataReader rd = cmd.ExecuteReader();

            if (rd.Read())
            {
                Session["admin"] = rd["Email"].ToString();

                Response.Redirect("Admin.aspx");


                string returnUrl = Session["ReturnUrl"] as string;

                if (!string.IsNullOrEmpty(returnUrl))
                {
                    Session["ReturnUrl"] = null;
                    Response.Redirect(returnUrl);
                }
                else
                {
                    Response.Redirect("~/admin/Products.aspx");
                }
            }
            else
            {
                Response.Write("<script>alert('Sai tài khoản hoặc mật khẩu!');</script>");
            }

            conn.Close();
        }
    }
}