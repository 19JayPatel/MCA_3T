using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace MCA_3T.User
{
    public partial class Add_Product : System.Web.UI.Page
    {
        Product_BL product;
        string path, fnm;
        DataSet ds;
        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
        }

        void startcon()
        {
            product = new Product_BL();
            product.getcon();
        }

        void clear()
        {
            txtProduct.Text = "";
            txtCode.Text = "";
            txtPrice.Text = "";
            txtWeight.Text = "";
            txtColor.Text = "";
            txtDescription.Text = "";
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (btnSave.Text == "Save")
            {
                imageupload();
                product = new Product_BL();
                product.getcon();
                product.insert(txtProduct.Text, txtCode.Text, txtPrice.Text, txtWeight.Text, txtColor.Text, txtDescription.Text, fnm);
                clear();
            }
        }

        void imageupload()
        {
            path = Path.GetExtension(fuProductImage.FileName);

            if (path == ".png" || path == ".jpg")
            {
                fnm = "~/User/ProductImages/" + fuProductImage.FileName;
                fuProductImage.SaveAs(Server.MapPath(fnm));
            }
            else
            {
                Response.Write("Please select .png or .jpg file");
            }
        }
    }
}