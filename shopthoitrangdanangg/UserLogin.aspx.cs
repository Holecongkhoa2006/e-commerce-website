using System;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang
{
    public partial class UserLogin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(connStr);

            SqlCommand cmd = new SqlCommand(
                "SELECT * FROM Users WHERE Email=@e AND Password=@p", conn);

            cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@p", txtPass.Text.Trim());


            conn.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            if (reader.Read())
            {
                // 👉 Lưu session
                Session["user"] = reader["Email"].ToString();
                Session["userId"] = reader["Id"];
                // 👉 chuyển về trang sản phẩm
                Response.Redirect("Products.aspx");
            }
            else
            {
                Response.Write("<script>alert('Sai tài khoản hoặc mật khẩu');</script>");
            }

            conn.Close();
        }
    }
}