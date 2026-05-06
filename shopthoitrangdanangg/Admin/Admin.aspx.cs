using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Text;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Web;


namespace shopthoitrangdanang.Admin
{
    public partial class Admin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔒 CHECK LOGIN
            if (Session["admin"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            // 🔥 THÊM SẢN PHẨM
            if (Request["addProduct"] != null)
            {
                string name = Request["name"];
                string price = Request["price"];

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    SqlCommand cmd = new SqlCommand(
                        "INSERT INTO Products (Name, Price) VALUES (@name, @price)", conn);

                    cmd.Parameters.AddWithValue("@name", name);
                    cmd.Parameters.AddWithValue("@price", Convert.ToDouble(price));

                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("Admin.aspx?page=products");
            }

          

            // 🔥 2. LOAD ĐÚNG TRANG
            if (!IsPostBack)
            {
                string page = Request["page"];

                if (page == "products")
                {
                    LoadProducts(null, null);
                }
                else if (page == "orders")
                {
                    LoadOrders(null, null);
                }
                else if (page == "users")
                {
                    LoadUsers(null, null);
                }
                else
                {
                    ShowDashboard();
                }
            }
        }

        // ================= DASHBOARD =================
        protected void LoadDashboard(object sender, EventArgs e)
        {
            ShowDashboard();
        }

        void ShowDashboard()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                string total = new SqlCommand("SELECT ISNULL(SUM(Total),0) FROM Orders", conn).ExecuteScalar().ToString();
                string orders = new SqlCommand("SELECT COUNT(*) FROM Orders", conn).ExecuteScalar().ToString();
                string products = new SqlCommand("SELECT COUNT(*) FROM Products", conn).ExecuteScalar().ToString();
                string users = new SqlCommand("SELECT COUNT(*) FROM Users", conn).ExecuteScalar().ToString();

                pnlContent.Controls.Clear();

                pnlContent.Controls.Add(new Literal
                {
                    Text = $@"
    <h2>Dashboard</h2>

    <div class='row'>
        <div class='card blue'>Doanh thu<br><h2>{total}</h2></div>
        <div class='card green'>Đơn hàng<br><h2>{orders}</h2></div>
        <div class='card orange'>Sản phẩm<br><h2>{products}</h2></div>
        <div class='card red'>Users<br><h2>{users}</h2></div>
    </div>

    <canvas id='myChart' height='100'></canvas>

    <script>
        new Chart(document.getElementById('myChart'), {{
            type: 'bar',
            data: {{
                labels: ['Đơn hàng','Sản phẩm','Users'],
                datasets: [{{
                    label: 'Thống kê',
                    data: [{orders}, {products}, {users}]
                }}]
            }}
        }});
    </script>
    "
                });
            }
        }

        // ================= PRODUCTS =================
        protected void LoadProducts(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Products", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                string html = "<h2>Sản phẩm</h2>";

                // 🔥 NÚT THÊM
                html += "<button type='button' onclick='openForm()'>+ Thêm sản phẩm</button>";
                html += "<table>";
                html += "<tr><th>ID</th><th>Tên</th><th>Giá</th><th>Action</th></tr>";

                foreach (DataRow row in dt.Rows)
                {
                    html += "<tr>";
                    html += "<td>" + row["Id"] + "</td>";
                    html += "<td>" + row["Name"] + "</td>";
                    html += "<td>" + row["Price"] + "</td>";

                    // 🔥 ACTION
                    html += "<td>";
                    html += "<button type='button' onclick='editProduct(" + row["Id"] + ")'>Sửa</button>";
                    html += "<button type='button' class='btn btn-del' onclick='deleteProduct(" + row["Id"] + ", this)'>Xóa</button>"; html += "</td>";

                    html += "</tr>";
                }

                html += "</table>";

                // 🔥 POPUP FORM
                // 🔥 POPUP FORM
html += @"
<div id='popup' style='display:none;position:fixed;top:30%;left:40%;background:white;padding:20px;border-radius:10px;box-shadow:0 0 10px gray;'>
    <h3>Sản phẩm</h3>

    <input id='txtName' placeholder='Tên sản phẩm' /><br/><br/>
    <input id='txtPrice' placeholder='Giá' /><br/><br/>

    <input type='file' id='fileImage' /><br/><br/>

    <button type='button' onclick='saveProduct()'>Lưu</button>
    <button type='button' onclick='closeForm()'>Đóng</button>
</div>

<script>
function openForm(){
    document.getElementById('popup').style.display='block';
}

function closeForm(){
    document.getElementById('popup').style.display='none';
}

// 🔥 THÊM SẢN PHẨM
function saveProduct(){
    var name = document.getElementById('txtName').value;
    var price = document.getElementById('txtPrice').value;
    var file = document.getElementById('fileImage').files[0];

    if(name == '' || price == ''){
        alert('Nhập đầy đủ thông tin!');
        return;
    }

    var formData = new FormData();
    formData.append('name', name);
    formData.append('price', price);
    formData.append('file', file);

fetch('Admin.aspx/AddProductWithImage', {
method: 'POST',
        body: formData
    })
    .then(res => res.text())
    .then(data => {
        alert('Thêm thành công!');
        location.reload();
    })
    .catch(err => {
        console.log(err);
        alert('Lỗi!');
    });
}


// 🔥 SỬA (tạm)
function editProduct(id){
    alert('Sửa sản phẩm ID = ' + id);
}   
</script>
";

                html += @"
<script>
function deleteProduct(id, btn){
    if(!confirm('Xóa sản phẩm?')) return;

    console.log(""Gửi ID:"", id);

    fetch('/Admin/Admin.aspx/DeleteProductAjax', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ id: id })
    })
    .then(res => {
        console.log(""Response:"", res);
        return res.json();
    })
    .then(data => {
        console.log(""OK:"", data);

        var row = btn.closest('tr');
        row.remove();
    })
    .catch(err => {
        console.log(""Lỗi:"", err);
        alert('Lỗi AJAX!');
    });
}
</script>
";

                pnlContent.Controls.Clear();
                pnlContent.Controls.Add(new Literal { Text = html });
            }
        }

        // ================= ORDERS =================
        protected void LoadOrders(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Orders", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                string html = "<h2>Đơn hàng</h2><table border='1' cellpadding='10'>";
                html += "<tr><th>ID</th><th>Ngày</th><th>Tổng</th></tr>";

                foreach (DataRow row in dt.Rows)
                {
                    html += $"<tr><td>{row["Id"]}</td><td>{row["OrderDate"]}</td><td>{row["Total"]}</td></tr>";
                }

                html += "</table>";

                pnlContent.Controls.Clear();
                pnlContent.Controls.Add(new Literal { Text = html });
            }
        }

        // ================= USERS =================
        protected void LoadUsers(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                string html = "<h2>Users</h2><table border='1' cellpadding='10'>";
                html += "<tr><th>ID</th><th>Tên</th><th>Email</th></tr>";

                foreach (DataRow row in dt.Rows)
                {
                    var id = row["Id"];
                    var name = row["Username"];
                    var email = row["Email"];

                    html += $"<tr><td>{id}</td><td>{name}</td><td>{email}</td></tr>";
                }

                html += "</table>";

                pnlContent.Controls.Clear();
                pnlContent.Controls.Add(new Literal { Text = html });
            }
        }

        protected void Logout_Click(object sender, EventArgs e)
        {
            Session.Clear();          // xóa toàn bộ session
            Response.Redirect("Login.aspx"); // quay về login admin
        }

        [WebMethod]
        public static string DeleteProductAjax(int id)
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            conn.Open();

            SqlCommand cmd1 = new SqlCommand("DELETE FROM OrderDetails WHERE ProductId=@id", conn);
            cmd1.Parameters.AddWithValue("@id", id);
            cmd1.ExecuteNonQuery();

            SqlCommand cmd2 = new SqlCommand("DELETE FROM Products WHERE Id=@id", conn);
            cmd2.Parameters.AddWithValue("@id", id);
            cmd2.ExecuteNonQuery();
        }

        return "ok";
    }

        [WebMethod]
        public static string AddProductWithImage()
        {
            var context = HttpContext.Current;

            string name = context.Request["name"];
            string price = context.Request["price"];
            var file = context.Request.Files["file"];

            string fileName = "";

            if (file != null && file.ContentLength > 0)
            {
                fileName = System.IO.Path.GetFileName(file.FileName);

                string path = context.Server.MapPath("~/Images/" + fileName);
                file.SaveAs(path);
            }

            string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Products (Name, Price, ImageUrl) VALUES (@name, @price, @img)", conn);

                cmd.Parameters.AddWithValue("@name", name);
                cmd.Parameters.AddWithValue("@price", Convert.ToDouble(price));
                cmd.Parameters.AddWithValue("@img", "Images/" + fileName);

                cmd.ExecuteNonQuery();
            }

            return "ok";
        }
    }
}