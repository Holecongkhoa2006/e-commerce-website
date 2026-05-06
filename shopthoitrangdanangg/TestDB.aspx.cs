using System;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang
{
    public partial class TestDB : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            try
            {
                SqlConnection conn = new SqlConnection(connStr);
                conn.Open();

                lblMsg.Text = "✅ Kết nối thành công!";

                conn.Close();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "❌ Lỗi: " + ex.Message;
            }
        }
    }
}