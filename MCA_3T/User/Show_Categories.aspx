<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Show_Categories.aspx.cs" Inherits="MCA_3T.User.Show_Categories" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Show Categories</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Categories</h2>

            <asp:DataList ID="DataList1" runat="server">
                <ItemTemplate>

                    <asp:Image ID="Image1" runat="server"
                        ImageUrl='<%# Eval("com_image") %>'
                        Width="150px" Height="120px" />

                    <br />

                    <asp:LinkButton ID="LinkButton1" runat="server"
                        Text='<%# Eval("com_name") %>'>
                    </asp:LinkButton>

                    <br />
                    <br />

                </ItemTemplate>
            </asp:DataList>

        </div>
    </form>
</body>
</html>
