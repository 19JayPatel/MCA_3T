<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Product.aspx.cs" Inherits="MCA_3T.User.Add_Product" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Product</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Add Product</h2>

            Select Company:
           
            <asp:DropDownList ID="ddlCompany" runat="server">
                <asp:ListItem></asp:ListItem>
            </asp:DropDownList>
            <br />
            <br />

            Product Name:
           
            <asp:TextBox ID="txtProduct" runat="server"></asp:TextBox>
            <br />
            <br />

            Product Code:
           
            <asp:TextBox ID="txtCode" runat="server"></asp:TextBox>
            <br />
            <br />

            Product Price:
           
            <asp:TextBox ID="txtPrice" runat="server"></asp:TextBox>
            <br />
            <br />

            Product Weight:
           
            <asp:TextBox ID="txtWeight" runat="server"></asp:TextBox>
            <br />
            <br />

            Product Color:
           
            <asp:TextBox ID="txtColor" runat="server"></asp:TextBox>
            <br />
            <br />

            Product Description:
           
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine"></asp:TextBox>
            <br />
            <br />

            Product Image:
           
            <asp:FileUpload ID="fuProductImage" runat="server"></asp:FileUpload>
            <br />
            <br />

            <asp:Button ID="btnSave" runat="server"
                Text="Save Product" OnClick="btnSave_Click" />

            <br />
            <br />

            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
