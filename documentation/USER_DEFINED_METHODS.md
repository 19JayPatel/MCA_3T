# Exact source method declarations

## MCA_3T/Dashboard.aspx.cs

- `protected void Page_Load(object sender, EventArgs e)`
- `protected void Button1_Click(object sender, EventArgs e)`

## MCA_3T/LoginForm.aspx.cs

- `protected void Page_Load(object sender, EventArgs e)`
- `protected void Button1_Click(object sender, EventArgs e)`

## MCA_3T/SignUpForm.aspx.cs

- `protected void Page_Load(object sender, EventArgs e)`
- `void startcon()`
- `void fillgrid()`
- `void imageupload()`
- `void clear()`
- `void filltext()`
- `protected void Button1_Click(object sender, EventArgs e)`
- `protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)`

## MCA_3T/Signup_form_BL.cs

- `public SqlConnection getcon()`
- `public void insert(string nm, string eml, string pwd, string gen, string ct, string mbl, string img)`
- `public DataSet select()`
- `public DataSet selectbyID(int Id)`
- `public int login(string eml, string pwd)`
- `public void update(int Id, string nm, string eml, string pwd, string gen, string ct, string mbl)`
- `public void delete(int Id)`

## MCA_3T/User/Add_Categories.aspx.cs

- `protected void Page_Load(object sender, EventArgs e)`
- `void startcon()`
- `void imageupload()`
- `void clear()`
- `protected void btnSave_Click(object sender, EventArgs e)`

## MCA_3T/User/Add_Product.aspx.cs

- `protected void Page_Load(object sender, EventArgs e)`
- `void startcon()`
- `void fillcompany()`
- `void clear()`
- `void imageupload()`
- `protected void btnSave_Click(object sender, EventArgs e)`

## MCA_3T/User/Company_BL.cs

- `public SqlConnection getcon()`
- `public void insert(string com_name, string com_email, string com_address, string com_mobile, string com_image)`
- `public DataSet select()`
- `public DataSet selectall()`

## MCA_3T/User/Product_BL.cs

- `public SqlConnection getcon()`
- `public void insert(int comp_id, string pro_name, string pro_code, string pro_price, string pro_weight, string pro_color, string pro_descr, string pro_image)`

## MCA_3T/User/Show_Categories.aspx.cs

- `public SqlConnection getcon()`
- `void filldatalist()`
- `protected void Page_Load(object sender, EventArgs e)`


