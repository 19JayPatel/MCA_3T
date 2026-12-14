# SQL source expressions

Dynamic values are source expressions, not actual user data. Existing SQL is not recommended as secure.

## MCA_3T/Dashboard.aspx.cs

```csharp
new SqlDataAdapter(
                    "SELECT * FROM Emp_tbl WHERE Email='" +
                    Session["email"].ToString() + "'", con);
```

## MCA_3T/LoginForm.aspx.cs

No direct SQL constructor.

## MCA_3T/SignUpForm.aspx.cs

No direct SQL constructor.

## MCA_3T/Signup_form_BL.cs

```csharp
new SqlCommand("INSERT INTO Emp_tbl(Name,Email,Password,Gender,City,Mobile,Image) values('" + nm + "','" + eml + "','" + pwd + "','" + gen + "','" + ct + "','" + mbl + "','" + img + "')", con);
new SqlDataAdapter("SELECT * FROM Emp_tbl", con);
new SqlDataAdapter("SELECT * FROM Emp_tbl WHERE Id=" + Id, con);
new SqlCommand(
                "SELECT COUNT(*) FROM Emp_tbl WHERE Email='" +
                eml + "' AND Password='" + pwd + "'", con);
new SqlCommand("UPDATE Emp_tbl SET Name='" + nm + "',Email='" + eml + "',Password='" + pwd + "',Gender='" + gen + "',City='" + ct + "',Mobile='" + mbl + "' WHERE Id=" + Id, con);
new SqlCommand("DELETE FROM Emp_tbl WHERE Id=" + Id, con);
```

## MCA_3T/User/Add_Categories.aspx.cs

No direct SQL constructor.

## MCA_3T/User/Add_Product.aspx.cs

```csharp
new SqlDataAdapter("SELECT * FROM company_table", con);
```

## MCA_3T/User/Company_BL.cs

```csharp
new SqlCommand("INSERT INTO company_table(com_name, com_email, com_address, com_mobile, com_image) values('" + com_name + "','" + com_email + "','" + com_address + "','" + com_mobile + "','" + com_image + "')", con);
new SqlDataAdapter("SELECT [com_id ], com_name FROM company_table", con);
new SqlDataAdapter("SELECT * FROM company_table", con);
```

## MCA_3T/User/Product_BL.cs

```csharp
new SqlCommand("INSERT INTO product_table(comp_id, pro_name, pro_code, pro_price, [pro_weight ], [pro_color ], [pro_descr ], pro_image) values(" + comp_id + ",'" + pro_name + "','" + pro_code + "','" + pro_price + "','" + pro_weight + "','" + pro_color + "','" + pro_descr + "','" + pro_image + "')", con);
```

## MCA_3T/User/Show_Categories.aspx.cs

No direct SQL constructor.


