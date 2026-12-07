<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Categories.aspx.cs" Inherits="MCA_3T.User.Add_Categories" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Company</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Add Company</h2>

            Company Name:
           
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <br />
            <br />

            Company Address:
           
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox>
            <br />
            <br />

            Company Email:
           
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <br />
            <br />

            Company Mobile:
           
            <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox>
            <br />
            <br />

            Company Image:
           
            <asp:FileUpload ID="fuImage" runat="server"></asp:FileUpload>
            <br />
            <br />

            <asp:Button ID="btnSave" runat="server"
                Text="Save Company" OnClick="btnSave_Click" />

            <br />
            <br />

            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
