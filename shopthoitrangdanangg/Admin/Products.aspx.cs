using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang.Admin
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        static int editId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["admin"] == null)
            {
                Session["ReturnUrl"] = Request.Url.ToString();
                Response.Redirect("~/admin/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        // LOAD DATA
        void LoadProducts()
        {
            SqlConnection conn = new SqlConnection(connStr);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Products", conn);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvProduct.DataSource = dt;
            gvProduct.DataBind();
        }

        // THÊM + SỬA
        protected void btnSave_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(connStr);

            if (editId == 0)
            {
                // 👉 THÊM
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Products(Name, Price, Image) VALUES(@n,@p,@i)", conn);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@p", txtPrice.Text);
                cmd.Parameters.AddWithValue("@i", txtImage.Text);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                Response.Write("<script>alert('Thêm sản phẩm thành công!');</script>");
            }
            else
            {
                // 👉 SỬA
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Products SET Name=@n, Price=@p, Image=@i WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@p", txtPrice.Text);
                cmd.Parameters.AddWithValue("@i", txtImage.Text);
                cmd.Parameters.AddWithValue("@id", editId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                editId = 0;

                Response.Write("<script>alert('Cập nhật thành công!');</script>");
            }

            // reset form
            txtName.Text = "";
            txtPrice.Text = "";
            txtImage.Text = "";

            LoadProducts();
        }

        // XỬ LÝ NÚT
        protected void gvProduct_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            // 👉 XÓA
            if (e.CommandName == "deleteProduct")
            {
                int id = int.Parse(e.CommandArgument.ToString());

                SqlConnection conn = new SqlConnection(connStr);
                SqlCommand cmd = new SqlCommand("DELETE FROM Products WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                LoadProducts();
            }

            // 👉 SỬA
            if (e.CommandName == "editProduct")
            {
                int id = int.Parse(e.CommandArgument.ToString());
                editId = id;

                SqlConnection conn = new SqlConnection(connStr);
                SqlCommand cmd = new SqlCommand("SELECT * FROM Products WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                SqlDataReader rd = cmd.ExecuteReader();

                if (rd.Read())
                {
                    txtName.Text = rd["Name"].ToString();
                    txtPrice.Text = rd["Price"].ToString();
                    txtImage.Text = rd["Image"].ToString();
                }

                conn.Close();
            }
        }
    }
}