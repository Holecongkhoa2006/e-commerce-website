using System;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang
{
    public partial class Register : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(connStr);

            // 🔍 CHECK TRÙNG EMAIL
            SqlCommand check = new SqlCommand(
                "SELECT COUNT(*) FROM Users WHERE Email=@e", conn);

            check.Parameters.AddWithValue("@e", txtEmail.Text.Trim());

            conn.Open();
            int exists = (int)check.ExecuteScalar();
            conn.Close();

            if (exists > 0)
            {
                Response.Write("<script>alert('Email đã tồn tại!');</script>");
                return;
            }

            // 👉 INSERT USER
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Users(Name, Email, Password) VALUES(@n,@e,@p)", conn);

            cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@p", txtPass.Text.Trim());

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();

            Response.Write("<script>alert('Đăng ký thành công!'); window.location='UserLogin.aspx';</script>");
        }
    }
}