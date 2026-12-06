<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="MCA_3T.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Dashboard</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            min-height: 100vh;
        }

        .navbar {
            background: #172554;
            color: white;
            padding: 20px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

            .navbar h2 {
                font-size: 23px;
            }

        .logout-button {
            background: #ef4444;
            color: white;
            border: none;
            padding: 10px 22px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

            .logout-button:hover {
                background: #dc2626;
            }

        .main-container {
            max-width: 1100px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .welcome-section {
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 25px;
        }

            .welcome-section h1 {
                color: #172554;
                font-size: 28px;
                margin-bottom: 12px;
            }

            .welcome-section p {
                color: #64748b;
                font-size: 15px;
                line-height: 1.6;
            }

        .dashboard-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }

            .dashboard-card h3 {
                color: #172554;
                margin-bottom: 20px;
                font-size: 20px;
            }

        .info-row {
            padding: 16px 0;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            gap: 15px;
        }

            .info-row:last-child {
                border-bottom: none;
            }

        .info-label {
            color: #64748b;
            font-weight: bold;
        }

        .info-value {
            color: #172554;
            font-weight: bold;
            text-align: right;
            overflow-wrap: anywhere;
        }

        @media (max-width: 600px) {
            .navbar {
                padding: 18px 20px;
            }

            .welcome-section {
                padding: 25px 20px;
            }

                .welcome-section h1 {
                    font-size: 23px;
                }

            .dashboard-card {
                padding: 22px 18px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="navbar">

            <h2>Employee Dashboard</h2>

            <asp:Button ID="Button1" runat="server"
                Text="Logout"
                CssClass="logout-button"
                OnClick="Button1_Click" />

        </div>

        <div class="main-container">

            <div class="welcome-section">

                <h1>Welcome,
                    <asp:Label ID="lblname" runat="server"></asp:Label>!
                </h1>

                <p>
                    You have successfully logged into your employee account.
                    Welcome to your dashboard.
               
                </p>

            </div>

            <div class="dashboard-card">

                <h3>Account Information</h3>

                <div class="info-row">
                    <span class="info-label">Employee Name</span>

                    <asp:Label ID="lblname2" runat="server"
                        CssClass="info-value">
                    </asp:Label>
                </div>

                <div class="info-row">
                    <span class="info-label">Email Address</span>

                    <asp:Label ID="lblemail" runat="server"
                        CssClass="info-value">
                    </asp:Label>
                </div>

            </div>

        </div>

    </form>
</body>
</html>
