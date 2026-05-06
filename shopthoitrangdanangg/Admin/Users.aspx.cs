using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang.Admin
{
    public partial class Users : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        // ================= LOAD =================
        void LoadUsers()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvUsers.DataSource = dt;
                gvUsers.DataBind();
            }
        }

        // ================= THÊM / SỬA =================
        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 👉 nếu có ID → update
                if (!string.IsNullOrEmpty(hfId.Value))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE Users SET Name=@n, Email=@e, Password=@p WHERE Id=@id", conn);

                    cmd.Parameters.AddWithValue("@id", hfId.Value);
                    cmd.Parameters.AddWithValue("@n", txtName.Text);
                    cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@p", txtPass.Text);

                    cmd.ExecuteNonQuery();
                }
                else // 👉 thêm mới
                {
                    SqlCommand cmd = new SqlCommand(
                        "INSERT INTO Users(Name, Email, Password) VALUES(@n,@e,@p)", conn);

                    cmd.Parameters.AddWithValue("@n", txtName.Text);
                    cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@p", txtPass.Text);

                    cmd.ExecuteNonQuery();
                }
            }

            ClearForm();
            LoadUsers();
        }

        // ================= XỬ LÝ GRID =================
        protected void gvUsers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // 👉 XÓA
                if (e.CommandName == "deleteUser")
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE Id=@id", conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();

                    LoadUsers();
                }

                // 👉 SỬA
                if (e.CommandName == "editUser")
                {
                    SqlCommand cmd = new SqlCommand("SELECT * FROM Users WHERE Id=@id", conn);
                    cmd.Parameters.AddWithValue("@id", id);

                    SqlDataReader rd = cmd.ExecuteReader();

                    if (rd.Read())
                    {
                        hfId.Value = id.ToString();
                        txtName.Text = rd["Name"].ToString();
                        txtEmail.Text = rd["Email"].ToString();
                        txtPass.Text = rd["Password"].ToString();
                    }
                }
            }
        }

        // ================= CLEAR =================
        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPass.Text = "";
            hfId.Value = "";
        }
    }
}