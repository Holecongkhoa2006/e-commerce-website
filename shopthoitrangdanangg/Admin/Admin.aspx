<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Admin.aspx.cs"
    Inherits="shopthoitrangdanang.Admin.Admin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin</title>

    <style>
        body { margin:0; font-family: Arial; }

        .container { display:flex; height:100vh; }

        .sidebar {
            width:220px;
            background:#111;
            color:white;
            padding:20px;
        }

        .sidebar a {
            display:block;
            color:white;
            padding:10px;
            text-decoration:none;
            cursor:pointer;
        }

        .sidebar a:hover { background:#333; }

        .content {
            flex:1;
            padding:20px;
            background:#f5f5f5;
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>

<body>
<form runat="server">

        <asp:ScriptManager runat="server" EnablePageMethods="true" />

<div class="container">

    <!-- MENU -->
    <div class="sidebar">
        <h3>ADMIN</h3>

        <asp:LinkButton runat="server" OnClick="LoadDashboard">Dashboard</asp:LinkButton>
        <asp:LinkButton runat="server" OnClick="LoadProducts">Sản phẩm</asp:LinkButton>
        <asp:LinkButton runat="server" OnClick="LoadOrders">Đơn hàng</asp:LinkButton>
        <asp:LinkButton runat="server" OnClick="LoadUsers">Users</asp:LinkButton>
        <asp:LinkButton runat="server" OnClick="Logout_Click">Đăng xuất</asp:LinkButton>
    </div>

    <!-- CONTENT -->
    <div class="content">
        <asp:Panel ID="pnlContent" runat="server"></asp:Panel>
    </div>

</div>

</form>
</body>
</html>