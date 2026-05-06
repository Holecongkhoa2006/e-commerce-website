using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang.Admin
{
    public partial class Orders : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // check login
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx?returnUrl=Orders.aspx");
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        // LOAD DANH SÁCH ĐƠN
        void LoadOrders()
        {
            SqlConnection conn = new SqlConnection(connStr);
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Orders", conn);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvOrders.DataSource = dt;
            gvOrders.DataBind();
        }

        // XỬ LÝ NÚT
        protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = int.Parse(e.CommandArgument.ToString());

            // 👉 XEM CHI TIẾT
            if (e.CommandName == "view")
            {
                SqlConnection conn = new SqlConnection(connStr);
                    string sql = @"
SELECT p.Name, od.Quantity, od.Price
FROM OrderDetails od
JOIN Products p ON od.ProductId = p.Id
WHERE od.OrderId = @id
";

                SqlDataAdapter da = new SqlDataAdapter(sql, conn);

                da.SelectCommand.Parameters.AddWithValue("@id", id);

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptDetail.DataSource = dt;
                rptDetail.DataBind();
            }
            // 👉 ĐANG GIAO
            if (e.CommandName == "ship")
            {
                SqlConnection conn = new SqlConnection(connStr);
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Orders SET Status=N'Đang giao' WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                LoadOrders();
            }

            // 👉 HOÀN THÀNH
            if (e.CommandName == "done")
            {
                SqlConnection conn = new SqlConnection(connStr);
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Orders SET Status=N'Hoàn thành' WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                LoadOrders();
            }
            // 👉 CẬP NHẬT TRẠNG THÁI
            if (e.CommandName == "done")
            {
                SqlConnection conn = new SqlConnection(connStr);

                SqlCommand cmd = new SqlCommand(
                    "UPDATE Orders SET Status=N'Hoàn thành' WHERE Id=@id", conn);

                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                LoadOrders();
            }
        }
    }
}