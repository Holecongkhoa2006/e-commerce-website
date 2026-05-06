<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="shopthoitrangdanang.UserLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Đăng nhập</title>

    <style>
        body {
    font-family: 'Poppins', Arial, sans-serif;
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
    margin: 0;
}

/* BOX LOGIN */
.box {
    width: 350px;
    margin: 120px auto;
    background: rgba(255,255,255,0.95);
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    text-align: center;
    transition: 0.3s;
}

.box:hover {
    transform: translateY(-5px);
}

/* TIÊU ĐỀ */
.box h2 {
    margin-bottom: 20px;
    color: #333;
}

/* INPUT */
.box input {
    width: 100%;
    padding: 12px;
    margin-top: 12px;
    border-radius: 25px;
    border: 1px solid #ccc;
    outline: none;
    transition: 0.3s;
}

/* focus input */
.box input:focus {
    border-color: #007bff;
    box-shadow: 0 0 8px rgba(0,123,255,0.4);
}

/* BUTTON */
.btn {
    width: 100%;
    background: linear-gradient(45deg, #007bff, #00c3ff);
    color: white;
    border: none;
    padding: 12px;
    margin-top: 20px;
    border-radius: 25px;
    cursor: pointer;
    font-weight: 600;
    transition: 0.3s;
}

.btn:hover {
    transform: scale(1.05);
    background: linear-gradient(45deg, #0056b3, #0099cc);
}

/* LINK */
.link {
    text-align: center;
    margin-top: 15px;
    font-size: 14px;
}

.link a {
    color: #007bff;
    text-decoration: none;
}

.link a:hover {
    text-decoration: underline;
}
    </style>
</head>

<body>

<form runat="server">

<div class="box">
    <h2>Đăng nhập</h2>

    <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email" />
    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" Placeholder="Mật khẩu" />

    <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập"
        CssClass="btn"
        OnClick="btnLogin_Click" />

    <div class="link">
        <a href="Register.aspx">Chưa có tài khoản? Đăng ký</a>
    </div>
</div>

</form>

</body>
</html>