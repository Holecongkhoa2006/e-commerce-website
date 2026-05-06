<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="shopthoitrangdanang.Admin.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Đăng nhập Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        /* nền admin */
body {
    background: linear-gradient(135deg, #141e30, #243b55);
    font-family: 'Poppins', Arial, sans-serif;
}

/* BOX LOGIN */
.admin-login {
    background: rgba(255,255,255,0.95);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.4);
    animation: fadeIn 0.8s ease;
}

/* tiêu đề */
.admin-login h3 {
    text-align: center;
    margin-bottom: 20px;
    font-weight: 600;
    color: #333;
}

/* label */
.admin-login label {
    font-weight: 500;
    margin-bottom: 5px;
}

/* input */
.admin-login .form-control {
    border-radius: 25px;
    padding: 10px 15px;
    transition: 0.3s;
}

/* focus input */
.admin-login .form-control:focus {
    border-color: #007bff;
    box-shadow: 0 0 8px rgba(0,123,255,0.4);
}

/* button */
.admin-login .btn {
    border-radius: 25px;
    padding: 10px;
    font-weight: 600;
    background: linear-gradient(45deg, #007bff, #00c3ff);
    border: none;
    transition: 0.3s;
}

.admin-login .btn:hover {
    transform: scale(1.05);
    background: linear-gradient(45deg, #0056b3, #0099cc);
}

/* animation */
@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(30px);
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

<div class="admin-login container mt-5" style="max-width:400px;">
    <h3>Đăng nhập Admin</h3>

    <div class="mb-3">
        <label>Email</label>
        <asp:TextBox ID="txtEmail" CssClass="form-control" runat="server" />
    </div>

    <div class="mb-3">
        <label>Mật khẩu</label>
        <asp:TextBox ID="txtPass" TextMode="Password" CssClass="form-control" runat="server" />
    </div>

    <asp:Button ID="btnLogin" runat="server"
        Text="Đăng nhập"
        CssClass="btn btn-primary w-100"
        OnClick="btnLogin_Click" />
</div>

</form>
</body>
</html>