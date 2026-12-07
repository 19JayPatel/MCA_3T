<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Show_Categories.aspx.cs" Inherits="MCA_3T.User.Show_Categories" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Companies | MCA Portal</title>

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
                        <a class="portal-nav-link is-active" href="Show_Categories.aspx"
                            aria-current="page">Companies</a>
                        <a class="portal-nav-link" href="Add_Categories.aspx">Add Company</a>
                        <a class="portal-nav-link" href="Add_Product.aspx">Add Product</a>
                    </div>

                </div>
            </div>
        </nav>

        <main class="portal-main">
            <div class="container portal-container">

                <header class="portal-page-heading">
                    <span class="portal-eyebrow">Partner Network</span>
                    <h1>Explore our companies</h1>
                    <p>Browse the brands and partner organisations registered in the product
                        catalogue.</p>
                </header>

                <section class="portal-card" aria-labelledby="companyDirectoryHeading">
                    <div class="portal-card-head">
                        <span class="portal-card-icon" aria-hidden="true">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="3" width="7" height="7" rx="1.5" />
                                <rect x="14" y="3" width="7" height="7" rx="1.5" />
                                <rect x="3" y="14" width="7" height="7" rx="1.5" />
                                <rect x="14" y="14" width="7" height="7" rx="1.5" />
                            </svg>
                        </span>
                        <div>
                            <h2 id="companyDirectoryHeading">Registered companies</h2>
                            <p>Company names and logos are loaded from the database.</p>
                        </div>
                    </div>

                    <asp:DataList ID="DataList1" runat="server"
                        RepeatLayout="Flow"
                        CssClass="company-grid">
                        <ItemTemplate>
                            <article class="company-card">
                                <div class="company-logo-wrap">
                                    <asp:Image ID="Image1" runat="server"
                                        ImageUrl='<%# Eval("com_image") %>'
                                        AlternateText="Company logo"
                                        CssClass="company-logo" />
                                </div>
                                <div class="company-card-body">
                                    <asp:LinkButton ID="LinkButton1" runat="server"
                                        Text='<%# Eval("com_name") %>'
                                        CssClass="company-name"></asp:LinkButton>
                                    <span class="company-label">Registered Company</span>
                                </div>
                            </article>
                        </ItemTemplate>
                    </asp:DataList>
                </section>

            </div>
        </main>

        <footer class="portal-footer">
            Employee and Product Management Portal &bull; Company Directory
        </footer>

    </form>
</body>
</html>
