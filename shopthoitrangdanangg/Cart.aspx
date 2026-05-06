<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="shopthoitrangdanang.Cart" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Giỏ hàng</title>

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

        /* CART */
        .container {
            padding: 30px;
        }

        .cart-item {
            display: flex;
            justify-content: space-between;
            background: white;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 10px;
        }

        .total {
            font-size: 20px;
            font-weight: bold;
            color: red;
            margin-top: 20px;
        }

        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .btn-checkout {
            background: #28a745;
            color: white;
        }
    </style>
</head>

<body>

    <form runat="server">

<div style="display:flex; gap:20px; padding:30px;">

    <!-- LEFT -->
    <div style="flex:3;">
        <h2>Giỏ hàng của bạn</h2>

        <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
            <ItemTemplate>

                <div style="display:flex; align-items:center; border-bottom:1px solid #ddd; padding:10px;">

                    <img src='<%# Eval("Image") %>' style="width:80px; margin-right:15px;" />

                    <div style="flex:2;">
                        <b><%# Eval("Name") %></b>
                    </div>

                    <!-- SỐ LƯỢNG -->
                    <div style="flex:1;">
                        <asp:TextBox ID="txtQty" runat="server"
                            Text='<%# Eval("Quantity") %>' Width="50" />
                    </div>

                    <!-- THÀNH TIỀN -->
                    <div style="flex:1; color:red;">
                        <%# (Convert.ToDouble(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))).ToString("N0") %> đ
                    </div>

                    <!-- XÓA -->
                    <div style="flex:1;">
                        <asp:Button runat="server"
                            Text="Xóa"
                            CommandName="delete"
                            CommandArgument='<%# Eval("Id") %>' />
                    </div>

                </div>

            </ItemTemplate>
        </asp:Repeater>

        <br />

        <asp:Button ID="btnUpdate" runat="server"
            Text="Cập nhật giỏ hàng"
            OnClick="btnUpdate_Click" />

    </div>

    <!-- RIGHT -->
    <div style="flex:1; background:#f5f5f5; padding:20px; border-radius:10px;">

        <h3>Tóm tắt đơn hàng</h3>

        <!-- MÃ GIẢM GIÁ -->
        <asp:TextBox ID="txtCoupon" runat="server" placeholder="Nhập mã giảm giá" />
        <asp:Button ID="btnApply" runat="server"
            Text="Áp dụng"
            OnClick="btnApply_Click" />

        <p>Tạm tính: <asp:Label ID="lblSubTotal" runat="server" /></p>
        <p>Giảm giá: <asp:Label ID="lblDiscount" runat="server" /></p>

        <h4>Tổng cộng: <asp:Label ID="lblTotal" runat="server" /></h4>

        <asp:Button ID="btnCheckout" runat="server"
            Text="Thanh toán ngay"
            PostBackUrl="Checkout.aspx" />

    </div>

</div>
        </form>
</body>
</html>