using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Configuration;

namespace shopthoitrangdanang
{
    public partial class Cart : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
            }
        }

        // ================= LOAD GIỎ =================
        void LoadCart()
        {
            if (Session["cart"] != null)
            {
                List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

                rptCart.DataSource = cart;
                rptCart.DataBind();

                double total = 0;
                foreach (var item in cart)
                {
                    total += item.Price * item.Quantity;
                }

                Session["total"] = total;

                lblSubTotal.Text = total.ToString("N0") + " đ";
                lblDiscount.Text = "0 đ";
                lblTotal.Text = total.ToString("N0") + " đ";
            }
            else
            {
                lblSubTotal.Text = "0 đ";
                lblDiscount.Text = "0 đ";
                lblTotal.Text = "0 đ";
            }
        }

        // ================= UPDATE SỐ LƯỢNG =================
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["cart"] == null) return;

            List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

            for (int i = 0; i < rptCart.Items.Count; i++)
            {
                var txtQty = (System.Web.UI.WebControls.TextBox)rptCart.Items[i].FindControl("txtQty");

                int qty = int.Parse(txtQty.Text);
                if (qty < 1) qty = 1;

                cart[i].Quantity = qty;
            }

            Session["cart"] = cart;
            LoadCart();
        }

        // ================= XÓA SẢN PHẨM =================
        protected void rptCart_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int id = int.Parse(e.CommandArgument.ToString());

                List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

                cart.RemoveAll(x => x.Id == id);

                Session["cart"] = cart;
                LoadCart();
            }
        }

        // ================= MÃ GIẢM GIÁ =================
        protected void btnApply_Click(object sender, EventArgs e)
        {
            double total = (double)Session["total"];
            double discount = 0;

            if (txtCoupon.Text == "SALE10")
            {
                discount = total * 0.1;
            }

            lblDiscount.Text = "-" + discount.ToString("N0") + " đ";
            lblTotal.Text = (total - discount).ToString("N0") + " đ";
        }

        // ================= THANH TOÁN =================
        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            // 🔒 CHẶN CHƯA LOGIN
            if (Session["user"] == null || Session["userId"] == null)
            {
                Response.Write("<script>alert('Vui lòng đăng nhập để thanh toán');window.location='UserLogin.aspx';</script>");
                return;
            }

            // 🔒 CHẶN GIỎ TRỐNG
            if (Session["cart"] == null)
            {
                Response.Write("<script>alert('Giỏ hàng trống!');</script>");
                return;
            }

            List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

            SqlConnection conn = new SqlConnection(connStr);
            conn.Open();

            // 👉 TÍNH TỔNG
            double total = 0;
            foreach (var item in cart)
            {
                total += item.Price * item.Quantity;
            }

            // 👉 INSERT ORDER
            SqlCommand cmdOrder = new SqlCommand(
                "INSERT INTO Orders (UserId, OrderDate, Total, Status) OUTPUT INSERTED.Id VALUES (@uid, GETDATE(), @total, N'Đã đặt')",
                conn
            );

            cmdOrder.Parameters.AddWithValue("@uid", Session["userId"]);
            cmdOrder.Parameters.AddWithValue("@total", total);

            int orderId = (int)cmdOrder.ExecuteScalar();

            // 👉 INSERT ORDER DETAILS
            foreach (var item in cart)
            {
                SqlCommand cmdDetail = new SqlCommand(
                    "INSERT INTO OrderDetails (OrderId, ProductId, Quantity, Price) VALUES (@oid, @pid, @qty, @price)",
                    conn
                );

                cmdDetail.Parameters.AddWithValue("@oid", orderId);
                cmdDetail.Parameters.AddWithValue("@pid", item.Id);
                cmdDetail.Parameters.AddWithValue("@qty", item.Quantity);
                cmdDetail.Parameters.AddWithValue("@price", item.Price);

                cmdDetail.ExecuteNonQuery();
            }

            conn.Close();

            // 👉 CLEAR CART
            Session["cart"] = null;

            Response.Write("<script>alert('Đặt hàng thành công!'); window.location='Products.aspx';</script>");
        }
    }
}