# MCA_3T – Employee and Product Management System

A simple web-based management system developed using **ASP.NET Web Forms, C#, ADO.NET, and Microsoft SQL Server**.

The project includes employee management, company management, product management, image uploads, and database-driven category listing.

## Features

### 1. Employee Management
- Employee registration.
- Employee details management.
- Employee image upload.
- Database operations using ADO.NET.

### 2. Company Management
- Add new companies.
- Save company name, email, address, mobile number, and logo.
- Upload company logos.
- Store company information in `company_table`.

### 3. Product Management
- Add products under a selected company.
- Select a brand from a database-driven dropdown.
- Save product name, code, price, weight, color, description, and image.
- Store company ID with each product in `product_table`.
- Upload product images.

### 4. Category Listing
- Display company logos and names using ASP.NET `DataList`.
- Retrieve company records using `DataSet` and `SqlDataAdapter`.
- Bind database records dynamically.

## Technologies Used

| Technology | Purpose |
|---|---|
| C# | Programming language |
| ASP.NET Web Forms | Web application |
| .NET Framework | Application framework |
| Microsoft SQL Server | Database |
| ADO.NET | Database connectivity |
| DataSet | Store retrieved records |
| SqlDataAdapter | Retrieve database records |
| DataList | Display company categories |
| HTML and CSS | Web page design |
| Visual Studio | Development environment |

## Project Structure

```text
MCA_3T/
│
├── MCA_3T.sln
│
├── MCA_3T/
│   │
│   ├── App_Data/
│   │   └── Employee_db.mdf
│   │
│   ├── User/
│   │   │
│   │   ├── Add_Categories.aspx
│   │   ├── Add_Categories.aspx.cs
│   │   ├── Add_Categories.aspx.designer.cs
│   │   │
│   │   ├── Add_Product.aspx
│   │   ├── Add_Product.aspx.cs
│   │   ├── Add_Product.aspx.designer.cs
│   │   │
│   │   ├── Show_Categories.aspx
│   │   ├── Show_Categories.aspx.cs
│   │   ├── Show_Categories.aspx.designer.cs
│   │   │
│   │   ├── Company_BL.cs
│   │   ├── Product_BL.cs
│   │   │
│   │   ├── CompanyImages/
│   │   │   ├── Apple-Logo.png
│   │   │   ├── Google-Logo.png
│   │   │   ├── Motorola-Logo.png
│   │   │   ├── OnePlus-Logo.png
│   │   │   ├── OPPO-Logo.png
│   │   │   ├── POCO-Logo.png
│   │   │   ├── Samsung-Logo.png
│   │   │   ├── Vivo-Logo.png
│   │   │   └── Xiaomi-logo.png
│   │   │
│   │   └── ProductImages/
│   │       └── Product image files
│   │
│   ├── SignUpForm.aspx
│   ├── SignUpForm.aspx.cs
│   ├── Signup_form_BL.cs
│   │
│   ├── Web.config
│   ├── MCA_3T.csproj
│   └── Other project files
│
└── README.md
```

> This structure highlights the main files and folders used by the project. Visual Studio may generate additional files, such as `.designer.cs` files.

## Requirements

Install the following software:

1. Visual Studio with ASP.NET and web development support.
2. .NET Framework 4.7.2 or the version targeted by the project.
3. Microsoft SQL Server LocalDB.
4. SQL Server Management Studio (SSMS), recommended.
5. Git, for cloning the repository.

## Database Structure

The project uses two main tables:

1. `company_table` – Stores company or brand information.
2. `product_table` – Stores product information and its associated company ID.

### 1. Company Table

```sql
CREATE TABLE [dbo].[company_table] (
    [com_id ]     INT            IDENTITY (1, 1) NOT NULL,
    [com_name]    NVARCHAR (MAX) NOT NULL,
    [com_email]   NVARCHAR (MAX) NOT NULL,
    [com_address] NVARCHAR (MAX) NOT NULL,
    [com_mobile]  NVARCHAR (MAX) NOT NULL,
    [com_image]   NVARCHAR (MAX) NOT NULL,
    PRIMARY KEY CLUSTERED ([com_id ] ASC)
);
```

### 2. Product Table

```sql
CREATE TABLE [dbo].[product_table] (
    [pro_id]      INT            IDENTITY (1, 1) NOT NULL,
    [comp_id]     INT            NOT NULL,
    [pro_name]    NVARCHAR (MAX) NOT NULL,
    [pro_code]    NVARCHAR (MAX) NOT NULL,
    [pro_price]   NVARCHAR (MAX) NOT NULL,
    [pro_weight ] NVARCHAR (MAX) NOT NULL,
    [pro_color ]  NVARCHAR (MAX) NOT NULL,
    [pro_descr ]  NVARCHAR (MAX) NOT NULL,
    [pro_image]   NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([pro_id] ASC)
);
```

**Important database notes:**

- `com_id ` has a trailing space in its column name.
- `pro_weight `, `pro_color `, and `pro_descr ` also have trailing spaces.
- `comp_id` stores the ID of the company associated with a product.
- The current table definition does not declare a foreign key between these tables.
- Keep these column names exactly as defined when using the existing application code.

## Database Setup and Sample Data

Open SQL Server Management Studio or Visual Studio SQL Server Object Explorer.

Select your project database and execute the following SQL queries in order.

### 1. Insert Company Records

```sql
INSERT INTO company_table
(com_name, com_email, com_address, com_mobile, com_image)
VALUES
('Apple', 'apple@gmail.com', 'India', '0000000001', '~/User/CompanyImages/Apple-Logo.png'),
('Google', 'google@gmail.com', 'India', '0000000002', '~/User/CompanyImages/Google-Logo.png'),
('Motorola', 'motorola@gmail.com', 'India', '0000000003', '~/User/CompanyImages/Motorola-Logo.png'),
('OnePlus', 'oneplus@gmail.com', 'India', '0000000004', '~/User/CompanyImages/OnePlus-Logo.png'),
('OPPO', 'oppo@gmail.com', 'India', '0000000005', '~/User/CompanyImages/OPPO-Logo.png'),
('POCO', 'poco@gmail.com', 'India', '0000000006', '~/User/CompanyImages/POCO-Logo.png'),
('Samsung', 'samsung@gmail.com', 'India', '0000000007', '~/User/CompanyImages/Samsung-Logo.png'),
('Vivo', 'vivo@gmail.com', 'India', '0000000008', '~/User/CompanyImages/Vivo-Logo.png'),
('Xiaomi', 'xiaomi@gmail.com', 'India', '0000000009', '~/User/CompanyImages/Xiaomi-logo.png');
```

### 2. Insert Product Records

```sql
INSERT INTO product_table
(comp_id, pro_name, pro_code, pro_price, [pro_weight ], [pro_color ], [pro_descr ], pro_image)
VALUES

-- APPLE
((SELECT [com_id ] FROM company_table WHERE com_name='Apple'), 'Apple iPhone 13', 'APL-001', '₹49,999', '174g', 'Pink', 'Apple iPhone 13 with 6.1-inch Super Retina display, dual 12MP cameras and A15 Bionic processor.', '~/User/ProductImages/Apple-iPhone-13-Pink-3.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Apple'), 'Apple iPhone Pro', 'APL-002', '₹1,19,999', '204g', 'Dark Burgundy', 'Premium Apple smartphone with OLED display, triple camera system and high-performance processor.', '~/User/ProductImages/Apple1.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Apple'), 'Apple iPhone', 'APL-003', '₹59,999', '180g', 'Black', 'Apple smartphone with stylish design, high-quality display and advanced dual camera system.', '~/User/ProductImages/Apple2.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Apple'), 'Apple iPhone 15', 'APL-004', '₹69,999', '171g', 'Pink', 'iPhone 15 with 6.1-inch OLED display, 48MP main camera and A16 Bionic processor.', '~/User/ProductImages/iphone_15_pink_1_1.png'),

-- GOOGLE
((SELECT [com_id ] FROM company_table WHERE com_name='Google'), 'Google Pixel 10', 'GOO-001', '₹79,999', '198g', 'Grey', 'Google Pixel smartphone with AI camera features, OLED display and powerful Tensor processor.', '~/User/ProductImages/Googlepixel10.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Google'), 'Google Pixel 11', 'GOO-002', '₹84,999', '195g', 'Lavender', 'Google Pixel smartphone featuring advanced photography, AI tools and premium display.', '~/User/ProductImages/Googlepixel11.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Google'), 'Google Pixel 11 Pro', 'GOO-003', '₹99,999', '210g', 'Green', 'Pixel Pro smartphone with advanced camera technology, high refresh rate display and AI features.', '~/User/ProductImages/Googlepixel11pro.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Google'), 'Google Pixel 11 Pro Fold', 'GOO-004', '₹1,49,999', '260g', 'Green', 'Foldable Pixel smartphone with large inner display, multitasking support and advanced cameras.', '~/User/ProductImages/Googlepixel11profold.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Google'), 'Google Pixel 11 Pro XL', 'GOO-005', '₹1,09,999', '225g', 'Grey', 'Large-screen Pixel Pro smartphone with premium OLED display and professional camera features.', '~/User/ProductImages/Googlepixel11proXL.png'),

-- SAMSUNG
((SELECT [com_id ] FROM company_table WHERE com_name='Samsung'), 'Samsung Galaxy S26', 'SAM-001', '₹79,999', '190g', 'Pink', 'Samsung Galaxy smartphone with AMOLED display, powerful processor and advanced camera features.', '~/User/ProductImages/images.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Samsung'), 'Samsung Galaxy Smartphone', 'SAM-002', '₹64,999', '195g', 'Green', 'Samsung smartphone with Super AMOLED display, triple rear camera and fast charging support.', '~/User/ProductImages/Samsung1.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Samsung'), 'Samsung Galaxy S26 Ultra', 'SAM-003', '₹1,29,999', '228g', 'Purple', 'Samsung flagship smartphone with large AMOLED display, S Pen support and advanced multi-camera system.', '~/User/ProductImages/in-galaxy-s26-ultra.png'),

-- MOTOROLA
((SELECT [com_id ] FROM company_table WHERE com_name='Motorola'), 'Motorola Razr Fold', 'MOT-001', '₹1,19,999', '250g', 'Gold', 'Motorola foldable smartphone with large flexible display, premium design and advanced cameras.', '~/User/ProductImages/Motorola Razr Fold.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Motorola'), 'Motorola Edge 70 Pro Plus', 'MOT-002', '₹59,999', '190g', 'Brown', 'Motorola Edge smartphone with curved display, fast charging and high-resolution camera.', '~/User/ProductImages/Motorolaedge70propluse.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Motorola'), 'Motorola Razr 70 Ultra', 'MOT-003', '₹99,999', '199g', 'Bronze', 'Flip-style foldable smartphone with external display, flexible screen and premium camera system.', '~/User/ProductImages/MotorolaRazr70ultra5g.png'),

-- ONEPLUS
((SELECT [com_id ] FROM company_table WHERE com_name='OnePlus'), 'OnePlus 13s', 'ONE-001', '₹54,999', '185g', 'Purple', 'OnePlus smartphone with AMOLED display, Snapdragon processor and fast charging technology.', '~/User/ProductImages/OnePlus13s5G.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='OnePlus'), 'OnePlus 15', 'ONE-002', '₹69,999', '205g', 'Silver', 'Premium OnePlus smartphone with high refresh rate display, powerful performance and advanced cameras.', '~/User/ProductImages/OnePlus15.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='OnePlus'), 'OnePlus 15R', 'ONE-003', '₹49,999', '195g', 'Green', 'OnePlus smartphone with large AMOLED screen, long battery life and fast charging support.', '~/User/ProductImages/OnePlus15R.png'),

-- OPPO
((SELECT [com_id ] FROM company_table WHERE com_name='OPPO'), 'OPPO Find X10', 'OPP-001', '₹74,999', '198g', 'Pink', 'OPPO Find smartphone with premium AMOLED display, high-quality cameras and fast charging.', '~/User/ProductImages/OPPOfindx10.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='OPPO'), 'OPPO Find X10 Pro Max', 'OPP-002', '₹1,09,999', '220g', 'Silver', 'Premium OPPO smartphone with advanced camera system, large display and powerful processor.', '~/User/ProductImages/OPPOfindx10promax.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='OPPO'), 'OPPO Find X9', 'OPP-003', '₹64,999', '195g', 'Silver', 'OPPO smartphone featuring AMOLED display, high-resolution camera and fast charging technology.', '~/User/ProductImages/OPPOfindx9.png'),

-- POCO
((SELECT [com_id ] FROM company_table WHERE com_name='POCO'), 'POCO F8', 'POC-001', '₹34,999', '190g', 'Blue', 'POCO performance smartphone with AMOLED display, gaming processor and large battery.', '~/User/ProductImages/POCOf8.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='POCO'), 'POCO F9 Pro', 'POC-002', '₹39,999', '195g', 'White', 'POCO smartphone with high refresh rate display, powerful chipset and fast charging.', '~/User/ProductImages/POCOf9pro.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='POCO'), 'POCO F9 Ultra', 'POC-003', '₹44,999', '200g', 'Black', 'POCO smartphone designed for gaming and multitasking with a large display and high-capacity battery.', '~/User/ProductImages/POCOf9ultra.png'),

-- VIVO
((SELECT [com_id ] FROM company_table WHERE com_name='Vivo'), 'Vivo V80', 'VIV-001', '₹39,999', '185g', 'Orange', 'Vivo smartphone with stylish design, AMOLED display and portrait photography features.', '~/User/ProductImages/vivov80.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Vivo'), 'Vivo X500 Pro', 'VIV-002', '₹89,999', '215g', 'Grey', 'Vivo premium smartphone with advanced camera system, AMOLED display and fast performance.', '~/User/ProductImages/vivox500pro.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Vivo'), 'Vivo X500 Pro Max', 'VIV-003', '₹1,09,999', '225g', 'Gold', 'Vivo flagship smartphone with premium camera technology, large display and powerful processor.', '~/User/ProductImages/vivox500promax.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Vivo'), 'Vivo X Fold 6', 'VIV-004', '₹1,29,999', '260g', 'Teal', 'Vivo foldable smartphone with large flexible display, multitasking features and premium cameras.', '~/User/ProductImages/vivoxfold6.png'),

-- XIAOMI
((SELECT [com_id ] FROM company_table WHERE com_name='Xiaomi'), 'Xiaomi 17T', 'XIA-001', '₹44,999', '195g', 'Purple', 'Xiaomi smartphone with AMOLED display, high-resolution camera and powerful performance.', '~/User/ProductImages/xiaomi-17t-front-back-1.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Xiaomi'), 'Xiaomi 17T', 'XIA-002', '₹44,999', '195g', 'Blue', 'Xiaomi smartphone with premium design, AMOLED screen and advanced photography features.', '~/User/ProductImages/xiaomi-17t-front-back-2.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Xiaomi'), 'Xiaomi 18', 'XIA-003', '₹59,999', '190g', 'Black', 'Xiaomi smartphone with premium display, fast processor and multi-camera photography system.', '~/User/ProductImages/xiaomi-18.png'),
((SELECT [com_id ] FROM company_table WHERE com_name='Xiaomi'), 'Xiaomi 18T', 'XIA-004', '₹49,999', '195g', 'Grey', 'Xiaomi smartphone with modern design, AMOLED display and fast charging support.', '~/User/ProductImages/xiaomi-18T.png');
```

**Sample data summary:**

| Company | Products |
|---|---:|
| Apple | 4 |
| Google | 5 |
| Samsung | 3 |
| Motorola | 3 |
| OnePlus | 3 |
| OPPO | 3 |
| POCO | 3 |
| Vivo | 4 |
| Xiaomi | 4 |
| **Total** | **32** |

## Image Storage

Company images are stored in:

```text
User/CompanyImages/
```

Product images are stored in:

```text
User/ProductImages/
```

The image paths are saved in the database using ASP.NET application-relative paths.

Example:

```text
~/User/CompanyImages/Apple-Logo.png
~/User/ProductImages/Apple-iPhone-13-Pink-3.png
```

In ASP.NET, `~` represents the application root. Use `Server.MapPath()` when converting this path to a physical server path for file operations.

**Important:** Keep the image filenames and extensions exactly the same as the paths stored in the database. The SQL queries do not upload images; the image files must already exist in the project folders.

## Database Connection Configuration

The project uses a connection string named `db` in `Web.config`.

Example configuration for SQL Server LocalDB:

```xml
<connectionStrings>
    <add name="db"
         connectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=YOUR_DATABASE_PATH\Employee_db.mdf;Integrated Security=True"
         providerName="System.Data.SqlClient" />
</connectionStrings>
```

Replace `YOUR_DATABASE_PATH` with the actual path to your database file.

The database classes access this connection string using:

```csharp
string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;
```

If you clone the project on another computer, update the database path in `Web.config` to match that computer.

## How the Brand Dropdown Works

The Product page loads company names dynamically from `company_table` using `DataSet` and `SqlDataAdapter`.

Example:

```csharp
void fillcombo()
{
    con = company.getcon();
    da = new SqlDataAdapter("SELECT * FROM company_table", con);
    ds = new DataSet();
    da.Fill(ds);

    ddlCompany.Items.Add("SELECT Brand");

    for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
    {
        ddlCompany.Items.Add(ds.Tables[0].Rows[i][1].ToString());
    }
}
```

The first dropdown item is `SELECT Brand`, followed by the company names retrieved from the database.

> The current simple dropdown example displays company names. To insert the correct `comp_id` into `product_table`, the dropdown must also store the corresponding company ID as its value.

## How Category Listing Works

The `Show_Categories.aspx` page uses an ASP.NET `DataList` to display company information.

The basic data flow is:

```text
SQL Server
    |
    v
SqlDataAdapter
    |
    v
DataSet
    |
    v
DataList
    |
    v
Company Images and Names
```

The `Company_BL` class provides the database retrieval method, and the page binds the returned `DataSet` to the `DataList`.

## Run the Project

1. Clone or download the repository.
2. Open `MCA_3T.sln` in Visual Studio.
3. Make sure the required .NET Framework and SQL Server LocalDB are installed.
4. Check the database file inside `App_Data`.
5. Update the `db` connection string in `Web.config`.
6. Make sure the `CompanyImages` and `ProductImages` folders contain the required images.
7. Create the company and product tables if they do not already exist.
8. Execute the company INSERT query.
9. Execute the product INSERT query.
10. Run the application using IIS Express.
11. Open the Company, Product, and Category pages to test their functionality.

## Learning Objectives

This project helps students understand:

- ASP.NET Web Forms and page life cycle.
- C# classes, objects, and methods.
- ADO.NET database connectivity.
- SQL Server table creation and INSERT queries.
- DataSet and SqlDataAdapter.
- Dynamic DropDownList population.
- DataList data binding.
- Image upload using `FileUpload`.
- Database relationships through company IDs.
- ASP.NET application-relative image paths.

## Author

**Jay Patel**

GitHub: [19JayPatel](https://github.com/19JayPatel)

Repository: [MCA_3T](https://github.com/19JayPatel/MCA_3T)
