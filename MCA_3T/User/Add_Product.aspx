<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Product.aspx.cs" Inherits="MCA_3T.User.Add_Product" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Product | MCA Portal</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
        rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet" />
    <link href="../Content/portal.css" rel="stylesheet" />
</head>
<body class="portal-body">
    <form id="form1" runat="server">

        <nav class="portal-navbar" aria-label="Main navigation">
            <div class="container portal-container">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">

                    <a class="portal-brand" href="../Dashboard.aspx">
                        <span class="portal-brand-mark" aria-hidden="true">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 3 3 7.5 12 12l9-4.5L12 3Z" />
                                <path d="m3 12 9 4.5 9-4.5" />
                                <path d="m3 16.5 9 4.5 9-4.5" />
                            </svg>
                        </span>
                        <span class="portal-brand-text">MCA <span>Portal</span></span>
                    </a>

                    <div class="portal-nav-links">
                        <a class="portal-nav-link" href="../Dashboard.aspx">Dashboard</a>
                        <a class="portal-nav-link" href="Show_Categories.aspx">Companies</a>
                        <a class="portal-nav-link" href="Add_Categories.aspx">Add Company</a>
                        <a class="portal-nav-link is-active" href="Add_Product.aspx"
                            aria-current="page">Add Product</a>
                    </div>

                </div>
            </div>
        </nav>

        <main class="portal-main">
            <div class="container portal-container">

                <header class="portal-page-heading">
                    <span class="portal-eyebrow">Product Management</span>
                    <h1>Register a new product</h1>
                    <p>Select a brand and add the product specifications. The saved product will be
                        linked to the selected company.</p>
                </header>

                <div class="row justify-content-center">
                    <div class="col-12 col-lg-10 col-xl-9">

                        <section class="portal-card" aria-labelledby="productFormHeading">
                            <div class="portal-card-head">
                                <span class="portal-card-icon" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z" />
                                        <path d="m3.3 7 8.7 5 8.7-5" />
                                        <path d="M12 22V12" />
                                    </svg>
                                </span>
                                <div>
                                    <h2 id="productFormHeading">Product details</h2>
                                    <p>Complete the fields below and upload a product image.</p>
                                </div>
                            </div>

                            <div class="portal-form">
                                <div class="row g-4">

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="ddlCompany">Company / Brand</label>
                                        <asp:DropDownList ID="ddlCompany" runat="server"
                                            CssClass="form-select">
                                            <asp:ListItem></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtProduct">Product Name</label>
                                        <asp:TextBox ID="txtProduct" runat="server"
                                            CssClass="form-control"
                                            placeholder="Enter the product name"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtCode">Product Code</label>
                                        <asp:TextBox ID="txtCode" runat="server"
                                            CssClass="form-control"
                                            placeholder="e.g. APL-001"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtPrice">Product Price</label>
                                        <asp:TextBox ID="txtPrice" runat="server"
                                            CssClass="form-control"
                                            placeholder="Enter the product price"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtWeight">Product Weight</label>
                                        <asp:TextBox ID="txtWeight" runat="server"
                                            CssClass="form-control"
                                            placeholder="e.g. 195g"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtColor">Product Color</label>
                                        <asp:TextBox ID="txtColor" runat="server"
                                            CssClass="form-control"
                                            placeholder="Enter the product colour"></asp:TextBox>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label" for="txtDescription">Product Description</label>
                                        <asp:TextBox ID="txtDescription" runat="server"
                                            CssClass="form-control portal-textarea"
                                            TextMode="MultiLine"
                                            Rows="4"
                                            placeholder="Write a short description of the product"></asp:TextBox>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label" for="fuProductImage">Product Image</label>
                                        <div class="portal-upload">
                                            <asp:FileUpload ID="fuProductImage" runat="server"
                                                CssClass="portal-file" />
                                            <p class="portal-upload-hint">
                                                Choose a PNG or JPG image from your device. The image is
                                                saved with the product record.
                                            </p>
                                        </div>
                                    </div>

                                </div>

                                <div class="portal-form-actions">
                                    <asp:Button ID="btnSave" runat="server"
                                        Text="Save Product"
                                        CssClass="portal-submit"
                                        OnClick="btnSave_Click" />

                                    <asp:Label ID="lblMsg" runat="server"
                                        CssClass="portal-alert"
                                        role="alert"
                                        aria-live="polite"></asp:Label>
                                </div>
                            </div>
                        </section>

                    </div>
                </div>

            </div>
        </main>

        <footer class="portal-footer">
            Employee and Product Management Portal &bull; Product Management
        </footer>

    </form>

    <script>
        (function () {
            var message = document.getElementById('<%= lblMsg.ClientID %>');

            if (!message) {
                return;
            }

            var text = (message.textContent || message.innerText || '').trim();

            if (!text) {
                return;
            }

            message.classList.add(/success/i.test(text) ? 'is-success' : 'is-error');
        }());
    </script>
</body>
</html>
