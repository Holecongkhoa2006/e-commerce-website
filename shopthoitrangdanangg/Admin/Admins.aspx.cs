using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang.Admin
{
    public partial class Admins : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdmin();
            }
        }

        void LoadAdmin()
        {
            SqlConnection conn = new SqlConnection(connStr);

            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Admins", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvAdmin.DataSource = dt;
            gvAdmin.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(connStr);

            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Admins(Name, Email, Password) VALUES(@n,@e,@p)", conn);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPass.Text);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();

            LoadAdmin();
        }

        protected void gvAdmin_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int id = int.Parse(e.CommandArgument.ToString());

                SqlConnection conn = new SqlConnection(connStr);

                SqlCommand cmd = new SqlCommand("DELETE FROM Admins WHERE Id=@id", conn);
                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                LoadAdmin();
            }
        }
    }
}