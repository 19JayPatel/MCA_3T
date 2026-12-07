using System;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MCA_3T.User
{
    public partial class Add_Product : System.Web.UI.Page
    {
        Product_BL product;
        Company_BL company;
        string path, fnm;
        DataSet ds;
        SqlConnection con;
        SqlDataAdapter da;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            fillcompany();
        }

        void startcon()
        {
            product = new Product_BL();
            product.getcon();
        }

        void fillcompany()
        {
            company = new Company_BL();
            con = company.getcon();

            da = new SqlDataAdapter("SELECT * FROM company_table", con);
            ds = new DataSet();
            da.Fill(ds);

            ddlCompany.Items.Clear();

            // First item at index 0
            ddlCompany.Items.Add(new ListItem("SELECT Brand", "0"));

            // Fill dropdown dynamically
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlCompany.Items.Add(new ListItem(
                    ds.Tables[0].Rows[i]["com_name"].ToString(),
                    ds.Tables[0].Rows[i]["com_id "].ToString()
                ));
            }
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
