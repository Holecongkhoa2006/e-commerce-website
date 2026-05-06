using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;

namespace shopthoitrangdanang
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        // ===== CLASS GIỎ HÀNG =====
        public class CartItem
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public double Price { get; set; }
            public int Quantity { get; set; }
            public string Image { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
                LoadCartCount();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string keyword = txtSearch.Text.Trim();
            LoadProducts(keyword);
        }

        /*ham hien thi so luong gio hang */
        void LoadCartCount()
        {
            if (Session["cart"] != null)
            {
                List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

                int totalQty = 0;

                foreach (var item in cart)
                {
                    totalQty += item.Quantity;
                }

                lblCartCount.Text = totalQty.ToString();
            }
            else
            {
                lblCartCount.Text = "0";
            }
        }

        // ===== LOAD SẢN PHẨM =====
        void LoadProducts(string keyword = "")
        {
            string cat = Request.QueryString["cat"];

            SqlConnection conn = new SqlConnection(connStr);

            string query = "SELECT * FROM Products WHERE 1=1";

            // 👉 lọc theo category
            if (!string.IsNullOrEmpty(cat))
            {
                query += " AND CategoryId = @cat";
            }

            // 👉 tìm kiếm
            if (!string.IsNullOrEmpty(keyword))
            {
                query += " AND Name LIKE @kw";
            }

            SqlCommand cmd = new SqlCommand(query, conn);

            if (!string.IsNullOrEmpty(cat))
            {
                cmd.Parameters.AddWithValue("@cat", cat);
            }

            if (!string.IsNullOrEmpty(keyword))
            {
                cmd.Parameters.AddWithValue("@kw", "%" + keyword + "%");
            }

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptProducts.DataSource = dt;
            rptProducts.DataBind();
        }

        // ===== XỬ LÝ NÚT THÊM GIỎ =====
        protected void rptProducts_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {

            if (e.CommandName == "add")
            {

                // 🔒 CHẶN CHƯA LOGIN
                if (Session["user"] == null)
                {
                    Response.Write("<script>alert('Vui lòng đăng nhập');window.location='UserLogin.aspx';</script>");
                    return;
                }

                int id = int.Parse(e.CommandArgument.ToString());

                SqlConnection conn = new SqlConnection(connStr);
                SqlCommand cmd = new SqlCommand("SELECT * FROM Products WHERE Id=@id", conn);
                cmd.Parameters.AddWithValue("@id", id);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    CartItem item = new CartItem()
                    {
                        Id = id,
                        Name = reader["Name"].ToString(),
                        Price = Convert.ToDouble(reader["Price"]),
                        Quantity = 1,
                        Image = reader["Image"].ToString()
                    };

                    List<CartItem> cart;

                    if (Session["cart"] == null)
                    {
                        cart = new List<CartItem>();
                    }
                    else
                    {
                        cart = (List<CartItem>)Session["cart"];
                    }

                    // ===== kiểm tra nếu đã có thì tăng số lượng =====
                    bool found = false;
                    foreach (var c in cart)
                    {
                        if (c.Id == id)
                        {
                            c.Quantity++;
                            found = true;
                            break;
                        }
                    }

                    if (!found)
                    {
                        cart.Add(item);
                    }

                    Session["cart"] = cart;
                    // 🔥 THÊM DÒNG NÀY
                    LoadCartCount();

                    // 👉 thông báo
                    string cat = Request.QueryString["cat"];

                    string url = "Products.aspx";

                    if (!string.IsNullOrEmpty(cat))
                    {
                        url += "?cat=" + cat;
                    }

                    Response.Write("<script>alert('Đã thêm vào giỏ hàng');window.location='" + url + "';</script>");
                }

                conn.Close();
            }
        }
    }
}