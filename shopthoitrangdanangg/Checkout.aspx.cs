using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["cart"] == null)
                {
                    Response.Redirect("Products.aspx");
                }

                if (Session["total"] != null)
                {
                    lblTotal.Text = ((double)Session["total"]).ToString("N0") + " đ";
                }
            }
        }

        // 👉 HIỆN QR
        protected void rdoPayment_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (rdoPayment.SelectedValue == "BANK")
                pnlBank.Visible = true;
            else
                pnlBank.Visible = false;
        }

        // 👉 ĐẶT HÀNG
        protected void btnOrder_Click(object sender, EventArgs e)
        {
            // 🔒 check login
            if (Session["userId"] == null)
            {
                Response.Write("<script>alert('Vui lòng đăng nhập');window.location='UserLogin.aspx';</script>");
                return;
            }

            List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

            SqlConnection conn = new SqlConnection(connStr);
            conn.Open();

            double total = 0;
            foreach (var item in cart)
            {
                total += item.Price * item.Quantity;
            }

            string payment = rdoPayment.SelectedValue;

            // 👉 INSERT ORDER
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Orders(UserId, OrderDate, Total, Status, Name, Phone, Address, PaymentMethod) " +
                "OUTPUT INSERTED.Id VALUES(@uid, GETDATE(), @total, N'Đã đặt', @name, @phone, @address, @pay)",
                conn);

            cmd.Parameters.AddWithValue("@uid", Session["userId"]);
            cmd.Parameters.AddWithValue("@total", total);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@phone", txtPhone.Text);
            cmd.Parameters.AddWithValue("@address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@pay", payment);

            int orderId = (int)cmd.ExecuteScalar();

            // 👉 ORDER DETAILS
            foreach (var item in cart)
            {
                SqlCommand cmdDetail = new SqlCommand(
                    "INSERT INTO OrderDetails(OrderId, ProductId, Quantity, Price) VALUES(@oid,@pid,@qty,@price)",
                    conn);

                cmdDetail.Parameters.AddWithValue("@oid", orderId);
                cmdDetail.Parameters.AddWithValue("@pid", item.Id);
                cmdDetail.Parameters.AddWithValue("@qty", item.Quantity);
                cmdDetail.Parameters.AddWithValue("@price", item.Price);

                cmdDetail.ExecuteNonQuery();
            }

            conn.Close();

            // 👉 CLEAR CART
            Session["cart"] = null;

            Response.Write("<script>alert('Đặt hàng thành công!');window.location='Products.aspx';</script>");
        }
    }
}