<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginForm.aspx.cs" Inherits="MCA_3T.LoginForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Login</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #172554, #2563eb);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .login-container {
            width: 100%;
            max-width: 420px;
            background: white;
            padding: 40px 35px;
            border-radius: 15px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
        }

        .login-header {
            text-align: center;
            margin-bottom: 30px;
        }

            .login-header h2 {
                color: #172554;
                font-size: 28px;
                margin-bottom: 10px;
            }

            .login-header p {
                color: #64748b;
                font-size: 14px;
            }

        .form-group {
            margin-bottom: 20px;
        }

            .form-group label {
                display: block;
                color: #334155;
                font-size: 14px;
                font-weight: bold;
                margin-bottom: 8px;
            }

        .form-control {
            width: 100%;
            padding: 13px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 14px;
            outline: none;
        }

            .form-control:focus {
                border-color: #2563eb;
                box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
            }

        .login-button {
            width: 100%;
            padding: 14px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 7px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

            .login-button:hover {
                background: #1d4ed8;
            }

        .message {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #dc2626;
            font-size: 14px;
        }

        .signup-link {
            text-align: center;
            margin-top: 25px;
            color: #64748b;
            font-size: 14px;
        }

            .signup-link a {
                color: #2563eb;
                font-weight: bold;
                text-decoration: none;
            }

                .signup-link a:hover {
                    text-decoration: underline;
                }

        @media (max-width: 480px) {
            .login-container {
                padding: 30px 22px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="login-container">

            <div class="login-header">
                <h2>Welcome Back!</h2>
                <p>Login to your employee account</p>
            </div>

            <div class="form-group">
                <asp:Label ID="Label1" runat="server"
                    Text="Email Address"></asp:Label>

                <asp:TextBox ID="txtemail" runat="server"
                    CssClass="form-control"
                    TextMode="Email"
                    placeholder="Enter your email">
                </asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="Label2" runat="server"
                    Text="Password"></asp:Label>

                <asp:TextBox ID="txtpwd" runat="server"
                    CssClass="form-control"
                    TextMode="Password"
                    placeholder="Enter your password">
                </asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server"
                Text="Login"
                CssClass="login-button"
                OnClick="Button1_Click" />

            <asp:Label ID="lblmsg" runat="server"
                CssClass="message">
            </asp:Label>

            <div class="signup-link">
                Don't have an account?

               

                <asp:HyperLink ID="lnkSignup" runat="server"
                    NavigateUrl="~/SignUpForm.aspx"
                    Text="Sign Up">
                </asp:HyperLink>
            </div>

        </div>

    </form>
</body>
</html>
