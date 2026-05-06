<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="shopthoitrangdanang.Products" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Shop Thời Trang - Đà Nẵng</title>

    <style>
        body {
            font-family: Arial;
            margin: 0;
            background: #f5f5f5;
        }

/* HEADER */
.header {
    position: sticky;
    top: 0;
    z-index: 1000;

    background: rgba(30, 30, 30, 0.85); /* thay màu xám */
    backdrop-filter: blur(10px);

    color: white;
    padding: 15px 30px;

    display: flex;
    justify-content: space-between;
    align-items: center;

    box-shadow: 0 2px 10px rgba(0,0,0,0.3);
    transition: 0.3s;
}

/* LOGO (giữ style em + nâng nhẹ) */
.logo {
    font-size: 28px;
    font-weight: 600;
    letter-spacing: 3px;
    color: white;
    position: relative;
    cursor: pointer;
    transition: 0.3s;
}

.logo:hover {
    color: #00c3ff;
}

.logo::after {
    content: '';
    position: absolute;
    bottom: -5px;
    left: 0;
    width: 50%;
    height: 2px;
    background: #00c3ff;
    transition: 0.3s;
}

.logo:hover::after {
    width: 100%;
}

/* MENU */
.menu {
    display: flex;
    align-items: center;
}

/* LINK */
.menu a {
    color: white;
    margin-left: 20px;
    text-decoration: none;
    font-weight: 500;
    position: relative;
    transition: 0.3s;
}

/* hover underline animation */
.menu a::after {
    content: "";
    position: absolute;
    left: 0;
    bottom: -5px;
    width: 0%;
    height: 2px;
    background: #00c3ff;
    transition: 0.3s;
}

.menu a:hover::after {
    width: 100%;
}

.menu a:hover {
    color: #00c3ff;
}

/* NÚT LOGIN */
.menu a[href="UserLogin.aspx"] {
    background: linear-gradient(45deg, #007bff, #00c3ff);
    padding: 6px 14px;
    border-radius: 20px;
    transition: 0.3s;
}

.menu a[href="UserLogin.aspx"]:hover {
    transform: scale(1.05);
}

        /* BANNER */
        /* SLIDER */
.banner-slider {
    position: relative;
    height: 380px;
    overflow: hidden;
}

.banner-slider img {
    position: absolute;
    width: 100%;
    height: 100%;
    object-fit: cover;

    opacity: 0;
    transition: opacity 1s ease-in-out;
}

.banner-slider img.active {
    opacity: 1;
}

/*Danh sách sản phẩm*/
.section-title {
    text-align: center;
    margin: 40px 0;
}

.section-title span {
    font-size: 28px;
    font-weight: 600;
    position: relative;
}

/* gạch trái */
.section-title span::before,
.section-title span::after {
    content: "";
    position: absolute;
    top: 50%;
    width: 80px;
    height: 2px;
    background: #ccc;
}

.section-title span::before {
    left: -100px;
}

.section-title span::after {
    right: -100px;
}


/* SEARCH BOX */
.search-box {
    display: flex;
    justify-content: center;
    margin: 30px 0;
}

.search-container {
    display: flex;
    align-items: center;
    background: white;
    border-radius: 30px;
    padding: 5px;
    width: 400px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    transition: 0.3s;
}

.search-container:hover {
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* icon */
.search-icon {
    margin-left: 10px;
    font-size: 16px;
}

/* input */
.search-input {
    flex: 1;
    border: none;
    outline: none;
    padding: 10px;
    font-size: 14px;
}

/* button */
.search-btn {
    background: #007bff;
    color: white;
    border: none;
    padding: 8px 18px;
    border-radius: 20px;
    cursor: pointer;
    transition: 0.3s;
}

.search-btn:hover {
    background: #0056b3;
}
        /* GRID */
        .product-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            padding: 30px;
        }

        /* CARD */
        .product-card {
            background: white;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            transition: 0.3s;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .product-card img {
            width: 100%;
            height: 200px;
            object-fit: contain;
            background: #fff;
        }

        .btn {
            padding: 8px 12px;
            margin-top: 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-detail {
            background: #007bff;
            color: white;
        }

        .btn-cart {
            background: #28a745;
            color: white;
        }

        /* BANNER-2 */
#banner2 {
    display: flex;
    justify-content: center;   /* căn giữa */
    gap: 20px;                 /* khoảng cách giữa 2 banner */
    margin: 40px 0;
    padding: 0 30px;
}

/* MỖI BANNER */
#banner2 .banner-box {
    position: relative;
    width: 45%;
    height: 220px;
    border-radius: 10px;
    overflow: hidden;

    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: 20px;

    color: white;
    background: url('Images/banner-left.jpg') center/cover no-repeat;
    transition: 0.3s;
}

/* BANNER 2 */
#banner2 .banner-box1 {
    background: url('Images/banner-right.jpg') center/cover no-repeat;
}

/* overlay cho chữ dễ đọc */
#banner2 .banner-box::before {
    content: "";
    position: absolute;
    inset: 0;
    background: rgba(0,0,0,0.4);
}

/* nội dung nằm trên overlay */
#banner2 .banner-box * {
    position: relative;
    z-index: 1;
}

/* TEXT */
#banner2 h4 {
    font-size: 16px;
}

#banner2 h2 {
    font-size: 24px;
    margin: 5px 0;
}

#banner2 span {
    font-size: 13px;
    margin-bottom: 10px;
}

/* BUTTON */
#banner2 .style1 {
    width: fit-content;
    padding: 6px 14px;
    border: none;
    background: #00c3ff;
    color: white;
    border-radius: 5px;
    cursor: pointer;
}

#banner2 .style1:hover {
    background: #007bff;
}

/* HOVER */
#banner2 .banner-box:hover {
    transform: scale(1.05);
    box-shadow: 0 5px 20px rgba(0,0,0,0.3);
}

/* RESPONSIVE */
@media (max-width: 768px) {
    #banner2 {
        flex-direction: column;
        align-items: center;
    }

    #banner2 .banner-box {
        width: 90%;
    }
}

        /* FOOTER */
.footer {
    background: #333333;
    color: #ccc;
    padding: 40px 20px;
    margin-top: 50px;
}

.footer-container {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 30px;
}

.footer-col h3,
.footer-col h4 {
    color: white;
    margin-bottom: 15px;
}

.footer-col p {
    font-size: 14px;
    line-height: 1.6;
}

.footer-col a {
    display: block;
    color: #ccc;
    text-decoration: none;
    margin-bottom: 8px;
    font-size: 14px;
}

.footer-col a:hover {
    color: white;
}

.footer hr {
    margin: 30px 0;
    border: 0.5px solid #222222;
}

.footer-bottom {
    text-align: center;
    font-size: 14px;
}

/*style gio hang*/

.cart-icon {
    position: relative;
    font-size: 18px;
}
.cart-count {
    background: red;
    color: white;
    border-radius: 50%;

    font-size: 10px;      /* nhỏ lại */
    padding: 2px 5px;     /* gọn hơn */
/**/
    position: absolute;
    top: -6px;            /* chỉnh lại vị trí */
    right: -8px;

    min-width: 16px;      /* giữ hình tròn đẹp */
    text-align: center;

    display: inline-block;
    line-height: 16px;
}

@media (max-width: 768px) {
    .footer-container {
        grid-template-columns: 1fr 1fr;
    }
}

    </style>

</head>
<body>

<form runat="server">

    <div class="header">
    <div class="logo">SHOP THỜI TRANG</div>

    <div class="menu">
    <a href="Products.aspx">Trang chủ</a>

    <a href="Products.aspx?cat=1">Áo</a>
    <a href="Products.aspx?cat=2">Quần</a>

    <a href="About.aspx">Giới thiệu</a>
    <a href="Contact.aspx">Liên hệ</a>
        <%--  --%>
    <% if (Session["user"] == null) { %>
        <a href="UserLogin.aspx">Đăng nhập</a>
        <a href="Register.aspx">Đăng ký</a>
    <% } else { %>
        <span style="color:yellow;">
            Xin chào: <%= Session["user"].ToString() %>
        </span>
        <a href="Logout.aspx">Đăng xuất</a>
    <% } %>

    <a href="Cart.aspx" class="cart-icon">
        🛒
        <span class="cart-count">
            <asp:Label ID="lblCartCount" runat="server" Text="0"></asp:Label>
        </span>
    </a>
</div>
    </div>

<!-- BANNER SLIDER -->
<div class="banner-slider">
    <img src="Images/banner1.jpg" class="active" />
    <img src="Images/banner2.jpg" />
    <img src="Images/banner3.jpg" />
</div>

<h2 class="section-title">
    <span>🔥 Danh sách sản phẩm 🔥</span>
</h2>

<!-- 🔍 SEARCH -->
<div class="search-box">
    <div class="search-container">
        <span class="search-icon">🔍</span>

        <asp:TextBox ID="txtSearch" runat="server"
            CssClass="search-input"
            placeholder="Nhập tên sản phẩm..." />

        <asp:Button ID="btnSearch" runat="server"
            Text="Tìm"
            CssClass="search-btn"
            OnClick="btnSearch_Click" />
    </div>
</div>

<div class="product-container">

<asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
    <ItemTemplate>

        <div class="product-card">

<img src='<%# ResolveUrl("~/" + Eval("ImageUrl")) %>' 
     onerror="this.src='Images/no-image.png'" />
            <h3><%# Eval("Name") %></h3>

            <p><b><%# Eval("Price", "{0:N0}") %> VNĐ</b></p>

            <!-- XEM CHI TIẾT -->
            <a href='ProductDetail.aspx?id=<%# Eval("Id") %>'>
                <button type="button" class="btn btn-detail">Xem chi tiết</button>
            </a>

            <br />

            <!-- THÊM GIỎ -->
            <asp:Button 
                runat="server"
                Text="Thêm vào giỏ"
                CssClass="btn btn-cart"
                CommandName="add"
                CommandArgument='<%# Eval("Id") %>' />

        </div>

    </ItemTemplate>
</asp:Repeater>

</div>

    <section id="banner2" class="section-p1">

    <div class="banner-box">
        <h4>Ưu đãi cực hấp dẫn</h4>
        <h2>Mua 1 tặng 1</h2>
        <span>Những mẫu áo khoác - áo thun - giày hiện đại</span>
        <button class="style1">Tìm hiểu thêm</button>
    </div>

    <div class="banner-box banner-box1">
        <h4>Giày - Dép hiện đại</h4>
        <h2>Mua 1 tặng 1</h2>
        <span>Phong cách trẻ trung - năng động</span>
        <button class="style1">Bộ sưu tập</button>
    </div>

    </section>

    <div class="footer">

    <div class="footer-container">

        <!-- CỘT 1 -->
        <div class="footer-col">
            <h3>SHOP THỜI TRANG</h3>
            <p>Chuyên bán quần áo thời trang chất lượng cao, giá tốt.</p>
        </div>

        <!-- CỘT 2 -->
        <div class="footer-col">
            <h4>Shop</h4>
            <a href="#">Sản phẩm</a>
            <a href="#">Khuyến mãi</a>
            <a href="#">Tin tức</a>
        </div>

        <!-- CỘT 3 -->
        <div class="footer-col">
            <h4>Hỗ trợ</h4>
            <a href="#">Liên hệ</a>
            <a href="#">Chính sách</a>
            <a href="#">Hướng dẫn</a>
        </div>

        <!-- CỘT 4 -->
        <div class="footer-col">
            <h4>Thông tin</h4>
            <a href="#">Về chúng tôi</a>
            <a href="#">Tuyển dụng</a>
            <a href="#">Điều khoản</a>
        </div>

    </div>

    <hr />

    <div class="footer-bottom">
        © 2026 Shop Thời Trang | All rights reserved
    </div>

    <div style="text-align:center; margin-top:10px;">
    <span>🌐 Facebook</span> | 
    <span>📸 Instagram</span> | 
    <span>🐦 Twitter</span>
    </div>

</div>

</form>

    <script>
    window.addEventListener("scroll", function () {
        let header = document.querySelector(".header");

        if (window.scrollY > 50) {
            header.style.padding = "10px 30px";
            header.style.background = "rgba(0,0,0,0.95)";
        } else {
            header.style.padding = "15px 30px";
            header.style.background = "rgba(30,30,30,0.85)";
        }
    });
    </script>

    <!-- banner -->
    <script>
    let index = 0;
    const images = document.querySelectorAll(".banner-slider img");

    setInterval(() => {
        images[index].classList.remove("active");

        index++;
        if (index >= images.length) {
            index = 0;
        }

        images[index].classList.add("active");
    }, 3000); // 3 giây đổi ảnh
</script>

</body>
</html>