using System;
using System.Data.SqlClient;

namespace MCA_3T
{
    public partial class LoginForm : System.Web.UI.Page
    {
        Signup_form_BL cs = new Signup_form_BL();
        SqlConnection con;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (txtemail.Text != "" && txtpwd.Text != "")
            {
                con = cs.getcon();

                int i = cs.login(txtemail.Text, txtpwd.Text);

                if (i > 0)
                {
                    Session["email"] = txtemail.Text;

                    Response.Redirect("Dashboard.aspx");
                }
                else
                {
                    lblmsg.Text = "Invalid Email or Password";
                }
            }
            else
            {
                Response.Write("<script>alert('Please enter Email and Password');</script>");
            }
        }
    }
}