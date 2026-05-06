<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="shopthoitrangdanang.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Đăng ký</title>

    <style>
        body {
            font-family: Arial;
            background: #f5f5f5;
        }

        .box {
            width: 350px;
            margin: 100px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
        }

        .btn {
            background: #28a745;
            color: white;
            border: none;
            margin-top: 15px;
            cursor: pointer;
        }

        .link {
            text-align: center;
            margin-top: 10px;
        }
    </style>

</head>
<body>

<form runat="server">

<div class="box">
    <h2>Đăng ký</h2>

    <asp:TextBox ID="txtName" runat="server" Placeholder="Tên" />
    <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email" />
    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" Placeholder="Mật khẩu" />

    <asp:Button ID="btnRegister" runat="server" Text="Đăng ký"
        CssClass="btn"
        OnClick="btnRegister_Click" />

    <div class="link">
        <a href="UserLogin.aspx">Đã có tài khoản? Đăng nhập</a>
    </div>
</div>

</form>

</body>
</html>