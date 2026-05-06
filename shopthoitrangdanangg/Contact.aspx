<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="shopthoitrangdanang.Contact" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Liên hệ</title>

    <style>
        body {
    font-family: 'Poppins', Arial, sans-serif;
    margin: 0;

    /* nền gradient + chiều sâu */
    background: linear-gradient(135deg, #1e3c72, #2a5298);
    min-height: 100vh;
}

/* ===== HEADER (giữ nhưng mượt hơn) ===== */
.header {
    position: sticky;
    top: 0;
    z-index: 1000;

    background: rgba(0,0,0,0.7);
    backdrop-filter: blur(10px);

    color: white;
    padding: 15px 30px;

    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 24px;
    font-weight: 600;
    letter-spacing: 2px;
}

.menu {
    display: flex;
    align-items: center;
}

.menu a {
    color: white;
    margin-left: 20px;
    text-decoration: none;
    position: relative;
    transition: 0.3s;
}

/* underline animation */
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

/* CART */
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

/* ===== FORM CONTAINER (NÂNG CẤP CHÍNH) ===== */
.container {
    width: 420px;
    margin: 90px auto;

    /* hiệu ứng kính */
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(15px);

    padding: 35px;
    border-radius: 20px;

    border: 1px solid rgba(255,255,255,0.2);

    box-shadow: 0 15px 40px rgba(0,0,0,0.4);

    animation: fadeIn 0.7s ease;
}

/* TITLE */
.container h2 {
    text-align: center;
    margin-bottom: 20px;
    color: white;
}

/* INPUT */
input, textarea {
    width: 100%;
    padding: 12px 15px;
    margin-bottom: 14px;

    border-radius: 30px;
    border: none;

    background: rgba(255,255,255,0.9);
    font-size: 14px;

    transition: 0.3s;
}

/* focus */
input:focus, textarea:focus {
    transform: scale(1.02);
    box-shadow: 0 0 10px rgba(0,123,255,0.5);
}

/* textarea riêng */
textarea {
    border-radius: 15px;
}
input, textarea {
    width: 100%;
    padding: 12px 15px;
    box-sizing: border-box;
}
/* BUTTON */
.btn {
    background: linear-gradient(45deg, #00c3ff, #007bff);
    color: white;
    padding: 12px;
    border: none;
    width: 100%;
    border-radius: 30px;

    font-weight: 600;
    letter-spacing: 1px;

    cursor: pointer;
    transition: 0.3s;
}

.btn:hover {
    transform: scale(1.07);
    box-shadow: 0 10px 25px rgba(0,0,0,0.4);
}

/* ANIMATION */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(40px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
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

    <!-- FORM LIÊN HỆ -->
    <div class="container">
        <h2>Liên hệ</h2>

        <asp:TextBox ID="txtName" runat="server" placeholder="Tên của bạn" />
        <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" />
        <asp:TextBox ID="txtMsg" runat="server" TextMode="MultiLine" Rows="4" placeholder="Nội dung" />

        <asp:Button ID="btnSend" runat="server" Text="Gửi liên hệ" CssClass="btn" OnClick="btnSend_Click" />
    </div>

</form>

</body>
</html>