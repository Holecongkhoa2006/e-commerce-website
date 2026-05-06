<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProductDetail.aspx.cs" Inherits="shopthoitrangdanang.ProductDetail" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Chi tiết sản phẩm</title>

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

        .menu a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
        }

        /* DETAIL */
        .container {
            display: flex;
            gap: 30px;
            padding: 40px;
        }

        .left img {
            width: 350px;
            border-radius: 10px;
        }

        .right {
            background: white;
            padding: 20px;
            border-radius: 10px;
            width: 400px;
        }

        .price {
            color: red;
            font-size: 22px;
            font-weight: bold;
        }

        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-cart {
            background: #28a745;
            color: white;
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
        <a href="Cart.aspx">Giỏ hàng</a>
    </div>
</div>

<!-- CONTENT -->
<div class="container">

    <!-- LEFT -->
    <div class="left">
        <img id="imgProduct" runat="server" />
    </div>

    <!-- RIGHT -->
    <div class="right">

        <h2><asp:Label ID="lblName" runat="server"></asp:Label></h2>

        <p class="price">
            <asp:Label ID="lblPrice" runat="server"></asp:Label>
        </p>

        <p>
            <asp:Label ID="lblDesc" runat="server"></asp:Label>
        </p>

        <asp:Button ID="btnAdd" runat="server"
            Text="Thêm vào giỏ hàng"
            CssClass="btn btn-cart"
            OnClick="btnAdd_Click" />

    </div>

</div>

</form>
</body>
</html>