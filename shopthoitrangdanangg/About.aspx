<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="shopthoitrangdanang.About" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Giới thiệu</title>

    <style>
        body {
            font-family: Arial;
            margin: 0;
            background: #f5f5f5;
        }

        /* HEADER */
        .header {
            background: #111;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
        }

        .logo {
            font-size: 22px;
            font-weight: bold;
        }

        .menu {
            display: flex;
            align-items: center;
        }

        .menu a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
        }

        .menu a:hover {
            color: #00bfff;
        }

        /* GIỎ HÀNG */
        .cart-icon {
            position: relative;
        }

        .cart-count {
            background: red;
            color: white;
            border-radius: 50%;
            font-size: 10px;
            padding: 2px 5px;
            position: absolute;
            top: -6px;
            right: -8px;
        }

        /* CONTENT */
        .content {
            padding: 40px;
            background: white;
            margin: 30px;
            border-radius: 10px;
        }
    </style>
</head>

<body>

<form runat="server">

    <!-- HEADER -->
    <div class="header">
        <div class="logo">SHOP THỜI TRANG</div>

        <div class="menu">
            <a href="Products.aspx">Trang chủ</a>
            <a href="Products.aspx?cat=1">Áo</a>
            <a href="Products.aspx?cat=2">Quần</a>
            <a href="About.aspx">Giới thiệu</a>
            <a href="Contact.aspx">Liên hệ</a>

            <% if (Session["user"] == null) { %>
                <a href="UserLogin.aspx">Đăng nhập</a>
                <a href="Register.aspx">Đăng ký</a>
            <% } else { %>
                <span style="color:yellow;">
                    Xin chào: <%= Session["user"] %>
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

    <!-- NỘI DUNG -->
    <div class="content">
        <h2>Giới thiệu</h2>

        <p>
            Shop Thời Trang Đà Nẵng chuyên cung cấp quần áo chất lượng cao,
            giá tốt, phù hợp với mọi phong cách.
        </p>

        <p>
            Chúng tôi luôn cập nhật xu hướng mới nhất để mang đến cho khách hàng
            trải nghiệm mua sắm tốt nhất.
        </p>

        <p>
            📍 Địa chỉ: Đà Nẵng  
            📞 Hotline: 0123 456 789
        </p>
    </div>

</form>

</body>
</html>