<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="shopthoitrangdanang.Admin.Orders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Quản lý đơn hàng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
<form runat="server">

<div class="container mt-4">
    <h2>Quản lý đơn hàng</h2>

    <asp:GridView ID="gvOrders" runat="server"
        AutoGenerateColumns="False"
        OnRowCommand="gvOrders_RowCommand"
        CssClass="table table-bordered">

        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Mã đơn" />
            <asp:BoundField DataField="UserId" HeaderText="User" />
            <asp:BoundField DataField="OrderDate" HeaderText="Ngày đặt" />
            <asp:BoundField DataField="Total" HeaderText="Tổng tiền" />
            <asp:BoundField DataField="Status" HeaderText="Trạng thái" />

            <asp:TemplateField HeaderText="Hành động">
                <ItemTemplate>

                    <asp:Button runat="server" Text="Đang giao"
                        CommandName="ship"
                        CommandArgument='<%# Eval("Id") %>' />

                    <asp:Button runat="server" Text="Chi tiết"
                        CommandName="view"
                        CommandArgument='<%# Eval("Id") %>' />

                    <asp:Button runat="server" Text="Hoàn thành"
                        CommandName="done"
                        CommandArgument='<%# Eval("Id") %>' />

                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

    <hr />

    <!-- CHI TIẾT ĐƠN -->
    <h4>Chi tiết đơn hàng</h4>

    <asp:Repeater ID="rptDetail" runat="server">
        <ItemTemplate>
            <div>
                <p>Tên sản phẩm: <%# Eval("Name") %></p>
                <p>Số lượng: <%# Eval("Quantity") %></p>
                <p>Giá: <%# String.Format("{0:N0} VNĐ", Eval("Price")) %></p>
                <hr />
            </div>
        </ItemTemplate>
    </asp:Repeater>

</div>

</form>
</body>
</html>