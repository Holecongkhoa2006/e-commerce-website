using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;

namespace shopthoitrangdanang
{
    public partial class ProductDetail : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        int productId;
        string name;
        double price;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
            {
                productId = int.Parse(Request.QueryString["id"]);

                if (!IsPostBack)
                {
                    LoadProduct();
                }
            }
        }

        void LoadProduct()
        {
            SqlConnection conn = new SqlConnection(connStr);
            SqlCommand cmd = new SqlCommand("SELECT * FROM Products WHERE Id=@id", conn);

            cmd.Parameters.AddWithValue("@id", productId);

            conn.Open();
            SqlDataReader rd = cmd.ExecuteReader();

            if (rd.Read())
            {
                lblName.Text = rd["Name"].ToString();
                lblPrice.Text = String.Format("{0:N0} VNĐ", rd["Price"]);
                lblDesc.Text = rd["Description"].ToString();
                imgProduct.Src = rd["Image"].ToString();

                // lưu lại để add giỏ
                name = rd["Name"].ToString();
                price = Convert.ToDouble(rd["Price"]);
            }

            conn.Close();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            if (Session["cart"] == null)
            {
                Session["cart"] = new List<Products.CartItem>();
            }

            List<Products.CartItem> cart = (List<Products.CartItem>)Session["cart"];

            // kiểm tra đã có chưa
            bool found = false;
            foreach (var item in cart)
            {
                if (item.Id == productId)
                {
                    item.Quantity++;
                    found = true;
                    break;
                }
            }

            if (!found)
            {
                cart.Add(new Products.CartItem
                {
                    Id = productId,
                    Name = lblName.Text,
                    Price = price,
                    Quantity = 1
                });
            }

            Response.Redirect("Cart.aspx");
        }
    }
}