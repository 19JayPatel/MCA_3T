using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace MCA_3T.User
{
    public class Company_BL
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

        public void insert(string com_name, string com_email, string com_address, string com_mobile, string com_image)
        {
            cmd = new SqlCommand("INSERT INTO company_table(com_name, com_email, com_address, com_mobile, com_image) values('" + com_name + "','" + com_email + "','" + com_address + "','" + com_mobile + "','" + com_image + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("SELECT [com_id ], com_name FROM company_table", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }


        public DataSet selectall()
        {
            da = new SqlDataAdapter("SELECT * FROM company_table", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

    }
}