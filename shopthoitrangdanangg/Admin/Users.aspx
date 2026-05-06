<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Users.aspx.cs"
    Inherits="shopthoitrangdanang.Admin.Users" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Quản lý Users</title>
</head>

<body>
<form runat="server">

<h2>Quản lý Users</h2>

<!-- FORM THÊM / SỬA -->
<div>
    Tên:
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

    Email:
    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>

    Password:
    <asp:TextBox ID="txtPass" runat="server"></asp:TextBox>

    <asp:HiddenField ID="hfId" runat="server" />

    <asp:Button ID="btnSave" runat="server" Text="Lưu"
        OnClick="btnSave_Click" />

    <asp:Button ID="btnClear" runat="server" Text="Clear"
        OnClick="btnClear_Click" />
</div>

<br />

<!-- DANH SÁCH -->
<asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False"
    OnRowCommand="gvUsers_RowCommand">

    <Columns>
        <asp:BoundField DataField="Id" HeaderText="ID" />
        <asp:BoundField DataField="Name" HeaderText="Tên" />
        <asp:BoundField DataField="Email" HeaderText="Email" />

        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button runat="server" Text="Sửa"
                    CommandName="editUser"
                    CommandArgument='<%# Eval("Id") %>' />

                <asp:Button runat="server" Text="Xóa"
                    CommandName="deleteUser"
                    CommandArgument='<%# Eval("Id") %>'
                    OnClientClick="return confirm('Xóa user này?');" />
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>

</asp:GridView>

</form>
</body>
</html>