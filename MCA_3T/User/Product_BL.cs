using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace MCA_3T.User
{
    public class Product_BL
    {
        SqlConnection con; //For connection with database
        SqlDataAdapter da; // Run time container
        DataSet ds; // Run time container to store data
        SqlCommand cmd; //insert, update, delete, select command

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }
        public void insert(int comp_id, string pro_name, string pro_code, string pro_price, string pro_weight, string pro_color, string pro_descr, string pro_image)
        {
            cmd = new SqlCommand("INSERT INTO product_table(comp_id, pro_name, pro_code, pro_price, [pro_weight ], [pro_color ], [pro_descr ], pro_image) values(" + comp_id + ",'" + pro_name + "','" + pro_code + "','" + pro_price + "','" + pro_weight + "','" + pro_color + "','" + pro_descr + "','" + pro_image + "')", con);
            cmd.ExecuteNonQuery();
        }

    }
}