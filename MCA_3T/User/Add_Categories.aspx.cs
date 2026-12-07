using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MCA_3T.User
{
    public partial class Add_Categories : System.Web.UI.Page
    {
        Company_BL companey;
        string path, fnm;
        DataSet ds;
        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
        }
        void startcon()
        {
            companey = new Company_BL();
            companey.getcon();
        }

        void imageupload()
        {
            path = Path.GetExtension(fuImage.FileName);

            if (path == ".png" || path == ".jpg")
            {
                fnm = "~/User/CompanyImages/" + fuImage.FileName;
                fuImage.SaveAs(Server.MapPath(fnm));
            }
            else
            {
                Response.Write("Please select .png or .jpg file");
            }
        }

        void clear()
        {
            txtName.Text = "";
            txtAddress.Text = "";
            txtEmail.Text = "";
            txtMobile.Text = "";
        }


        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (btnSave.Text == "Save Company")
            {
                imageupload();

                companey = new Company_BL();
                companey.getcon();

                companey.insert(txtName.Text, txtEmail.Text, txtAddress.Text, txtMobile.Text, fnm);

                lblMsg.Text = "Company Added Successfully!";
                clear();
            }
        }


    }
}