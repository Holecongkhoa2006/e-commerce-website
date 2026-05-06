<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="shopthoitrangdanang.Admin.Products" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Quản lý sản phẩm</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <script>
        function previewImage() {
            var url = document.getElementById("<%= txtImage.ClientID %>").value;
            document.getElementById("imgPreview").src = url;
        }
    </script>

    <style>
        .img-preview {
            width: 120px;
            border-radius: 10px;
            margin-top: 10px;
        }

        .btn-action {
            margin-right: 5px;
        }
    </style>

</head>

<body>
<form runat="server">

<div class="container mt-4">
    <h2>Quản lý sản phẩm</h2>

    <div class="mb-3">
        <label>Tên sản phẩm</label>
        <asp:TextBox ID="txtName" CssClass="form-control" runat="server" />
    </div>

    <div class="mb-3">
        <label>Giá</label>
        <asp:TextBox ID="txtPrice" CssClass="form-control" runat="server" />
    </div>

    <div class="mb-3">
        <label>Ảnh (link)</label>
        <asp:TextBox ID="txtImage" CssClass="form-control" runat="server"
            onkeyup="previewImage()" />

        <img id="imgPreview" class="img-preview" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="Lưu sản phẩm"
        CssClass="btn btn-primary" OnClick="btnSave_Click" />

    <hr />

    <asp:GridView ID="gvProduct" runat="server"
        AutoGenerateColumns="False"
        OnRowCommand="gvProduct_RowCommand"
        CssClass="table table-bordered table-hover">

        <Columns>
            <asp:BoundField DataField="Id" HeaderText="ID" />

            <asp:BoundField DataField="Name" HeaderText="Tên" />

            <asp:BoundField 
    DataField="Price" 
    HeaderText="Giá" 
    DataFormatString="{0:N0} VNĐ" 
    HtmlEncode="false" />


            <asp:TemplateField HeaderText="Ảnh">
                <ItemTemplate>
                    <img src='<%# Eval("Image") %>' style="width:80px; border-radius:8px;" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Hành động">
                <ItemTemplate>

                    <asp:Button runat="server" Text="Sửa"
                        CssClass="btn btn-warning btn-sm btn-action"
                        CommandName="editProduct"
                        CommandArgument='<%# Eval("Id") %>' />

                    <asp:Button runat="server" Text="Xóa"
                        CssClass="btn btn-danger btn-sm"
                        CommandName="deleteProduct"
                        CommandArgument='<%# Eval("Id") %>' />

                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>
</div>

</form>
</body>
</html>