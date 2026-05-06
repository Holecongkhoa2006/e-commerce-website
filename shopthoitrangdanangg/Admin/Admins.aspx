<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admins.aspx.cs" Inherits="shopthoitrangdanang.Admin.Admins" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Quản lý Admin</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>

<form runat="server">

<h2>Quản lý Admin</h2>

<div>
    <asp:TextBox ID="txtName" runat="server" placeholder="Tên" />
    <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" />
    <asp:TextBox ID="txtPass" runat="server" placeholder="Mật khẩu" />

    <asp:Button ID="btnAdd" runat="server" Text="Thêm" OnClick="btnAdd_Click" />
</div>

<br />

<asp:GridView ID="gvAdmin" runat="server" AutoGenerateColumns="False"
    OnRowCommand="gvAdmin_RowCommand">

    <Columns>
        <asp:BoundField DataField="Id" HeaderText="ID" />
        <asp:BoundField DataField="Name" HeaderText="Tên" />
        <asp:BoundField DataField="Email" HeaderText="Email" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button runat="server"
                    Text="Xóa"
                    CommandName="delete"
                    CommandArgument='<%# Eval("Id") %>' />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>

</asp:GridView>

</form>
</body>
</html>