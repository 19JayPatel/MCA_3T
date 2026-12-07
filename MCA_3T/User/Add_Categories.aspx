<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add_Categories.aspx.cs" Inherits="MCA_3T.User.Add_Categories" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Add Company | MCA Portal</title>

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
                        <a class="portal-nav-link is-active" href="Add_Categories.aspx"
                            aria-current="page">Add Company</a>
                        <a class="portal-nav-link" href="Add_Product.aspx">Add Product</a>
                    </div>

                </div>
            </div>
        </nav>

        <main class="portal-main">
            <div class="container portal-container">

                <header class="portal-page-heading">
                    <span class="portal-eyebrow">Company Management</span>
                    <h1>Register a new company</h1>
                    <p>Add a brand or partner organisation to your catalogue. Its name and logo will
                        appear in the company directory.</p>
                </header>

                <div class="row justify-content-center">
                    <div class="col-12 col-lg-9 col-xl-8">

                        <section class="portal-card" aria-labelledby="companyFormHeading">
                            <div class="portal-card-head">
                                <span class="portal-card-icon" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M3 21h18" />
                                        <path d="M5 21V7l7-4 7 4v14" />
                                        <path d="M9 21v-4h6v4" />
                                        <path d="M9 10h.01M15 10h.01M9 13h.01M15 13h.01" />
                                    </svg>
                                </span>
                                <div>
                                    <h2 id="companyFormHeading">Company details</h2>
                                    <p>Enter the company information and upload a logo for the directory.</p>
                                </div>
                            </div>

                            <div class="portal-form">
                                <div class="row g-4">

                                    <div class="col-12">
                                        <label class="form-label" for="txtName">Company Name</label>
                                        <asp:TextBox ID="txtName" runat="server"
                                            CssClass="form-control"
                                            placeholder="Enter the company name"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtEmail">Company Email</label>
                                        <asp:TextBox ID="txtEmail" runat="server"
                                            CssClass="form-control"
                                            placeholder="company@example.com"></asp:TextBox>
                                    </div>

                                    <div class="col-12 col-md-6">
                                        <label class="form-label" for="txtMobile">Company Mobile</label>
                                        <asp:TextBox ID="txtMobile" runat="server"
                                            CssClass="form-control"
                                            placeholder="Enter the mobile number"></asp:TextBox>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label" for="txtAddress">Company Address</label>
                                        <asp:TextBox ID="txtAddress" runat="server"
                                            CssClass="form-control portal-textarea"
                                            TextMode="MultiLine"
                                            Rows="4"
                                            placeholder="Enter the full company address"></asp:TextBox>
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label" for="fuImage">Company Image</label>
                                        <div class="portal-upload">
                                            <asp:FileUpload ID="fuImage" runat="server"
                                                CssClass="portal-file" />
                                            <p class="portal-upload-hint">
                                                Choose a PNG or JPG logo from your device. This image is shown
                                                on the company directory page.
                                            </p>
                                        </div>
                                    </div>

                                </div>

                                <div class="portal-form-actions">
                                    <asp:Button ID="btnSave" runat="server"
                                        Text="Save Company"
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
            Employee and Product Management Portal &bull; Company Management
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
