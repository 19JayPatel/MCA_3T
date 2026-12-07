<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MCA_3T.Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard | MCA Portal</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
        rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet" />
    <link href="Content/portal.css" rel="stylesheet" />
</head>
<body class="portal-body">
    <form id="form1" runat="server">

        <nav class="portal-navbar" aria-label="Main navigation">
            <div class="container portal-container">
                <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">

                    <a class="portal-brand" href="Dashboard.aspx">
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
                        <a class="portal-nav-link is-active" href="Dashboard.aspx"
                            aria-current="page">Dashboard</a>
                        <a class="portal-nav-link" href="User/Show_Categories.aspx">Companies</a>
                        <a class="portal-nav-link" href="User/Add_Categories.aspx">Add Company</a>
                        <a class="portal-nav-link" href="User/Add_Product.aspx">Add Product</a>

                        <asp:Button ID="Button1" runat="server"
                            Text="Logout"
                            CssClass="portal-logout"
                            OnClick="Button1_Click" />
                    </div>

                </div>
            </div>
        </nav>

        <main class="portal-main">
            <div class="container portal-container">

                <header class="portal-page-heading dashboard-heading">
                    <span class="portal-eyebrow">Employee Portal</span>
                    <h1>Welcome back, <asp:Label ID="lblname" runat="server"></asp:Label></h1>
                    <p>You are signed in to your employee account. Use the shortcuts below to manage
                        companies, products and your organisation directory.</p>
                </header>

                <div class="row g-4 justify-content-center">

                    <div class="col-12 col-xl-7">
                        <section class="portal-card" aria-labelledby="quickActionsHeading">
                            <div class="portal-card-head">
                                <span class="portal-card-icon" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M13 2 3 14h7l-1 8 10-12h-7l1-8Z" />
                                    </svg>
                                </span>
                                <div>
                                    <h2 id="quickActionsHeading">Quick actions</h2>
                                    <p>Jump straight to the management tools you use most.</p>
                                </div>
                            </div>

                            <div class="dashboard-actions">

                                <a class="dashboard-action" href="User/Add_Categories.aspx">
                                    <span class="dashboard-action-icon" aria-hidden="true">
                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M3 21h18" />
                                            <path d="M5 21V7l7-4 7 4v14" />
                                            <path d="M9 21v-4h6v4" />
                                            <path d="M9 10h.01M15 10h.01M9 13h.01M15 13h.01" />
                                        </svg>
                                    </span>
                                    <h3>Add Company</h3>
                                    <p>Register a brand and upload its logo.</p>
                                </a>

                                <a class="dashboard-action" href="User/Add_Product.aspx">
                                    <span class="dashboard-action-icon" aria-hidden="true">
                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M21 8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16Z" />
                                            <path d="m3.3 7 8.7 5 8.7-5" />
                                            <path d="M12 22V12" />
                                        </svg>
                                    </span>
                                    <h3>Add Product</h3>
                                    <p>Create a product under a registered brand.</p>
                                </a>

                                <a class="dashboard-action" href="User/Show_Categories.aspx">
                                    <span class="dashboard-action-icon" aria-hidden="true">
                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                            <rect x="3" y="3" width="7" height="7" rx="1.5" />
                                            <rect x="14" y="3" width="7" height="7" rx="1.5" />
                                            <rect x="3" y="14" width="7" height="7" rx="1.5" />
                                            <rect x="14" y="14" width="7" height="7" rx="1.5" />
                                        </svg>
                                    </span>
                                    <h3>View Companies</h3>
                                    <p>Browse every company in the directory.</p>
                                </a>

                            </div>
                        </section>
                    </div>

                    <div class="col-12 col-xl-5">
                        <section class="portal-card" aria-labelledby="accountHeading">
                            <div class="portal-card-head">
                                <span class="portal-card-icon" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
                                        <circle cx="12" cy="7" r="4" />
                                    </svg>
                                </span>
                                <div>
                                    <h2 id="accountHeading">Account information</h2>
                                    <p>Your registered employee details.</p>
                                </div>
                            </div>

                            <div class="info-list">
                                <div class="info-row">
                                    <span class="info-label">Employee Name</span>
                                    <asp:Label ID="lblname2" runat="server"
                                        CssClass="info-value"></asp:Label>
                                </div>

                                <div class="info-row">
                                    <span class="info-label">Email Address</span>
                                    <asp:Label ID="lblemail" runat="server"
                                        CssClass="info-value"></asp:Label>
                                </div>
                            </div>
                        </section>
                    </div>

                </div>

            </div>
        </main>

        <footer class="portal-footer">
            Employee and Product Management Portal &bull; Dashboard
        </footer>

    </form>
</body>
</html>
