using System;

namespace shopthoitrangdanang
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            Response.Write("<script>alert('Gửi liên hệ thành công!');</script>");
        }
    }
}