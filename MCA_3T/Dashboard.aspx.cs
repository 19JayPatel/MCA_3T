
using System;
using System.Data;
using System.Data.SqlClient;

namespace MCA_3T
{
    public partial class Dashboard : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        Signup_form_BL cs = new Signup_form_BL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["email"] == null)
            {
                Response.Redirect("LoginForm.aspx");
            }
            else
            {
                con = cs.getcon();

                da = new SqlDataAdapter(
                    "SELECT * FROM Emp_tbl WHERE Email='" +
                    Session["email"].ToString() + "'", con);

                ds = new DataSet();
                da.Fill(ds);

                con.Close();

                if (ds.Tables[0].Rows.Count > 0)
                {
                    lblname.Text =
                        ds.Tables[0].Rows[0]["Name"].ToString();

                    lblname2.Text =
                        ds.Tables[0].Rows[0]["Name"].ToString();

                    lblemail.Text =
                        ds.Tables[0].Rows[0]["Email"].ToString();
                }
                else
                {
                    Session.Abandon();
                    Response.Redirect("LoginForm.aspx");
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("LoginForm.aspx");
        }
    }
}
