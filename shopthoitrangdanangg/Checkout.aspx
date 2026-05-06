<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="shopthoitrangdanang.Checkout" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Thanh toán</title>

    <style>
        body { font-family: Arial; background:#f5f5f5; }

        .container {
            display:flex;
            gap:20px;
            padding:30px;
        }

        .left, .right {
            background:white;
            padding:20px;
            border-radius:10px;
        }

        .left { flex:2; }
        .right { flex:1; }

        input, textarea {
            width:100%;
            padding:8px;
            margin-bottom:10px;
        }

        .btn {
            padding:10px;
            background:#007bff;
            color:white;
            border:none;
            cursor:pointer;
            width:100%;
        }

        .qr {
            text-align:center;
            margin-top:10px;
        }

        .qr img {
            width:200px;
        }
    </style>
</head>

<body>
<form runat="server">

<div class="container">

    <!-- LEFT -->
    <div class="left">

        <h2>Thông tin nhận hàng</h2>

        <asp:TextBox ID="txtName" runat="server" placeholder="Họ tên" />
        <asp:TextBox ID="txtPhone" runat="server" placeholder="Số điện thoại" />
        <asp:TextBox ID="txtAddress" runat="server" placeholder="Địa chỉ" />

        <h3>Phương thức thanh toán</h3>

        <asp:RadioButtonList ID="rdoPayment" runat="server"
            AutoPostBack="true"
            OnSelectedIndexChanged="rdoPayment_SelectedIndexChanged">

            <asp:ListItem Text="Thanh toán khi nhận hàng (COD)" Value="COD" Selected="True" />
            <asp:ListItem Text="Chuyển khoản ngân hàng" Value="BANK" />

        </asp:RadioButtonList>

        <!-- QR -->
        <asp:Panel ID="pnlBank" runat="server" Visible="false" CssClass="qr">

            <h4>Quét QR để thanh toán</h4>

            <img src="https://img.vietqr.io/image/970436-123456789-compact.png" />

            <p>Ngân hàng: Vietcombank</p>
            <p>Số TK: 9327 210 241</p>
            <p>Chủ TK: SHOP THOI TRANG</p>

        </asp:Panel>

        <asp:Button ID="btnOrder" runat="server"
            Text="Đặt hàng"
            CssClass="btn"
            OnClick="btnOrder_Click" />

    </div>

    <!-- RIGHT -->
    <div class="right">

        <h3>Đơn hàng</h3>

        <p>Tổng tiền:</p>
        <h2 style="color:red;">
            <asp:Label ID="lblTotal" runat="server" />
        </h2>

    </div>

</div>

</form>
</body>
</html>