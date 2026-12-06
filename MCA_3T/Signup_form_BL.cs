using System;
using System.Collections.Generic;
//Add new namespaces
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace MCA_3T
{
    public class Signup_form_BL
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

        public void insert(string nm, string eml, string pwd, string gen, string ct, string mbl, string img)
        {
            cmd = new SqlCommand("INSERT INTO Emp_tbl(Name,Email,Password,Gender,City,Mobile,Image) values('" + nm + "','" + eml + "','" + pwd + "','" + gen + "','" + ct + "','" + mbl + "','" + img + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("SELECT * FROM Emp_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectbyID(int Id)
        {
            da = new SqlDataAdapter("SELECT * FROM Emp_tbl WHERE Id=" + Id, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public int login(string eml, string pwd)
        {
            cmd = new SqlCommand(
                "SELECT COUNT(*) FROM Emp_tbl WHERE Email='" +
                eml + "' AND Password='" + pwd + "'", con);

            int i = Convert.ToInt32(cmd.ExecuteScalar());

            return i;
        }

        public void update(int Id, string nm, string eml, string pwd, string gen, string ct, string mbl)
        {
            cmd = new SqlCommand("UPDATE Emp_tbl SET Name='" + nm + "',Email='" + eml + "',Password='" + pwd + "',Gender='" + gen + "',City='" + ct + "',Mobile='" + mbl + "' WHERE Id=" + Id, con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int Id)
        {
            cmd = new SqlCommand("DELETE FROM Emp_tbl WHERE Id=" + Id, con);
            cmd.ExecuteNonQuery();
        }
    }
}