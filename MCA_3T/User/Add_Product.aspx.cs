using System;
using System.Data;
using System.IO;
using System.Web.UI;

namespace MCA_3T.User
{
    public partial class Add_Product : System.Web.UI.Page
    {
        Product_BL product;
        Company_BL company;
        string path, fnm;
        DataSet ds;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();

            if (!IsPostBack)
            {
                fillcompany();
            }
        }

        void startcon()
        {
            product = new Product_BL();
            product.getcon();
        }

        void fillcompany()
        {
            company = new Company_BL();
            company.getcon();

            ddlCompany.DataSource = company.select();
            ddlCompany.DataTextField = "com_name";
            ddlCompany.DataValueField = "com_id ";
            ddlCompany.DataBind();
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

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (btnSave.Text == "Save Product")
            {
                if (fuProductImage.HasFile)
                {
                    imageupload();

                    product = new Product_BL();
                    product.getcon();

                    product.insert(
                        Convert.ToInt32(ddlCompany.SelectedValue),
                        txtProduct.Text,
                        txtCode.Text,
                        txtPrice.Text,
                        txtWeight.Text,
                        txtColor.Text,
                        txtDescription.Text,
                        fnm
                    );

                    lblMsg.Text = "Product Added Successfully!";
                    clear();
                }
                else
                {
                    lblMsg.Text = "Please select product image!";
                }
            }
        }
    }
}
