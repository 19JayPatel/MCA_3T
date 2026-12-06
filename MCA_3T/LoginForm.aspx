<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginForm.aspx.cs" Inherits="MCA_3T.LoginForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
        rel="stylesheet" />

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        html {
            min-height: 100%;
        }

        body {
            min-height: 100vh;
            overflow-x: hidden;
            background: radial-gradient(circle at 8% 8%, rgba(196, 218, 255, 0.75) 0, transparent 30%), radial-gradient(circle at 92% 90%, rgba(219, 228, 255, 0.8) 0, transparent 32%), linear-gradient(135deg, #f5f8ff 0%, #ffffff 52%, #edf3ff 100%);
            color: #1e293b;
            font-family: 'Inter', sans-serif;
        }

        #form1 {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            padding: 32px 20px;
        }

        .login-shell {
            width: 100%;
            max-width: 430px;
        }

        .login-card {
            position: relative;
            width: 100%;
            padding: 38px 40px 30px;
            overflow: hidden;
            background: rgba(255, 255, 255, 0.98);
            border: 1px solid #e1e9f5;
            border-radius: 22px;
            box-shadow: 0 6px 16px rgba(15, 23, 42, 0.03), 0 22px 55px rgba(37, 99, 235, 0.11);
        }

            .login-card::before {
                position: absolute;
                top: 0;
                right: 0;
                left: 0;
                height: 4px;
                background: linear-gradient(90deg, #2563eb, #4f46e5);
                content: '';
            }

        .login-header {
            margin-bottom: 30px;
            text-align: center;
        }

        .login-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 54px;
            height: 54px;
            margin: 0 auto 18px;
            border-radius: 16px;
            background: linear-gradient(135deg, #e8f0ff, #f0edff);
            color: #315ed8;
        }

            .login-icon svg {
                width: 27px;
                height: 27px;
            }

        .login-header h1 {
            margin-bottom: 9px;
            color: #172554;
            font-size: clamp(24px, 5vw, 29px);
            font-weight: 800;
            letter-spacing: -0.8px;
            line-height: 1.3;
        }

        .login-header p {
            color: #718096;
            font-size: 13px;
            line-height: 1.6;
        }

        .form-group {
            width: 100%;
            margin-bottom: 21px;
        }

        .field-label {
            display: block;
            margin-bottom: 9px;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
            line-height: 1.5;
        }

        .input-wrapper {
            position: relative;
            width: 100%;
        }

        .form-control {
            display: block;
            width: 100%;
            height: 49px;
            padding: 0 14px 0 43px;
            border: 1px solid #dbe3ef;
            border-radius: 10px;
            outline: none;
            background: #fbfcff;
            color: #1e293b;
            font-family: inherit;
            font-size: 13px;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, background-color 0.2s ease;
        }

            .form-control.password-control {
                padding-right: 47px;
            }

            .form-control::placeholder {
                color: #a0aabd;
                opacity: 1;
            }

            .form-control:hover {
                border-color: #b8c6df;
            }

            .form-control:focus {
                border-color: #4f75f2;
                background: #ffffff;
                box-shadow: 0 0 0 3px rgba(79, 117, 242, 0.12);
            }

        .field-icon {
            position: absolute;
            top: 50%;
            left: 14px;
            display: flex;
            width: 18px;
            height: 18px;
            color: #93a4c0;
            pointer-events: none;
            transform: translateY(-50%);
        }

            .field-icon svg {
                width: 100%;
                height: 100%;
            }

        .password-toggle {
            position: absolute;
            top: 50%;
            right: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 32px;
            height: 32px;
            padding: 0;
            border: 0;
            border-radius: 7px;
            background: transparent;
            color: #8293af;
            cursor: pointer;
            transform: translateY(-50%);
            transition: background-color 0.2s ease, color 0.2s ease;
        }

            .password-toggle:hover,
            .password-toggle:focus-visible {
                background: #eef3ff;
                color: #315ed8;
                outline: none;
            }

            .password-toggle svg {
                width: 18px;
                height: 18px;
            }

        .login-button {
            display: block;
            width: 100%;
            min-height: 49px;
            margin-top: 5px;
            padding: 12px 18px;
            border: 0;
            border-radius: 10px;
            background: linear-gradient(135deg, #2563eb, #4f46e5);
            box-shadow: 0 7px 17px rgba(59, 91, 219, 0.2);
            color: #ffffff;
            cursor: pointer;
            font-family: inherit;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.1px;
            transition: filter 0.2s ease, box-shadow 0.2s ease, transform 0.2s ease;
        }

            .login-button:hover {
                filter: brightness(1.05);
                box-shadow: 0 11px 24px rgba(59, 91, 219, 0.27);
                transform: translateY(-1px);
            }

            .login-button:active {
                box-shadow: 0 5px 12px rgba(59, 91, 219, 0.18);
                transform: translateY(0);
            }

            .login-button:focus-visible {
                outline: 3px solid rgba(79, 117, 242, 0.35);
                outline-offset: 3px;
            }

        .message {
            display: block;
            min-height: 20px;
            margin-top: 14px;
            color: #dc2626;
            font-size: 12px;
            line-height: 1.5;
            text-align: center;
        }

        .signup-link {
            margin-top: 22px;
            padding-top: 22px;
            border-top: 1px solid #edf0f6;
            color: #7b8799;
            font-size: 13px;
            line-height: 1.6;
            text-align: center;
        }

            .signup-link a {
                color: #315ed8;
                font-weight: 700;
                text-decoration: none;
            }

                .signup-link a:hover,
                .signup-link a:focus-visible {
                    color: #2148b5;
                    text-decoration: underline;
                }

        .footer-text {
            margin-top: 22px;
            color: #94a3b8;
            font-size: 11px;
            line-height: 1.6;
            text-align: center;
        }

        @media (max-width: 600px) {
            #form1 {
                align-items: flex-start;
                padding: 24px 14px;
            }

            .login-card {
                padding: 32px 22px 25px;
                border-radius: 17px;
            }

            .login-header {
                margin-bottom: 27px;
            }
        }

        @media (max-width: 360px) {
            #form1 {
                padding: 18px 10px;
            }

            .login-card {
                padding: 28px 17px 22px;
            }

            .login-header h1 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <main class="login-shell">
            <section class="login-card" aria-labelledby="loginHeading">
                <header class="login-header">
                    <div class="login-icon" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4" />
                            <path d="M10 17l5-5-5-5" />
                            <path d="M15 12H3" />
                        </svg>
                    </div>

                    <h1 id="loginHeading">Welcome Back!</h1>
                    <p>Login to access your employee account.</p>
                </header>

                <div class="form-group">
                    <asp:Label ID="Label1" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtemail"
                        Text="Email Address">
                    </asp:Label>

                    <div class="input-wrapper">
                        <span class="field-icon" aria-hidden="true">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="5" width="18" height="14" rx="2" />
                                <path d="m3 7 9 6 9-6" />
                            </svg>
                        </span>

                        <asp:TextBox ID="txtemail" runat="server"
                            CssClass="form-control"
                            TextMode="Email"
                            placeholder="Enter your email address"
                            autocomplete="email">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <asp:Label ID="Label2" runat="server"
                        CssClass="field-label"
                        AssociatedControlID="txtpwd"
                        Text="Password">
                    </asp:Label>

                    <div class="input-wrapper">
                        <span class="field-icon" aria-hidden="true">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="4" y="10" width="16" height="11" rx="2" />
                                <path d="M8 10V7a4 4 0 0 1 8 0v3" />
                                <path d="M12 14v3" />
                            </svg>
                        </span>

                        <asp:TextBox ID="txtpwd" runat="server"
                            CssClass="form-control password-control"
                            TextMode="Password"
                            placeholder="Enter your password"
                            autocomplete="current-password">
                        </asp:TextBox>

                        <button type="button"
                            class="password-toggle"
                            id="passwordToggle"
                            aria-label="Show password"
                            aria-pressed="false">
                            <svg id="showPasswordIcon" viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="1.8" stroke-linecap="round"
                                stroke-linejoin="round">
                                <path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z" />
                                <circle cx="12" cy="12" r="2.5" />
                            </svg>
                        </button>
                    </div>
                </div>

                <asp:Button ID="Button1" runat="server"
                    Text="Login to Account"
                    CssClass="login-button"
                    OnClick="Button1_Click" />

                <asp:Label ID="lblmsg" runat="server"
                    CssClass="message"
                    role="alert">
                </asp:Label>

                <div class="signup-link">
                    Don't have an account?
                    <asp:HyperLink ID="lnkSignup" runat="server"
                        NavigateUrl="~/SignUpForm.aspx"
                        Text="Create Account">
                    </asp:HyperLink>
                </div>
            </section>

            <footer class="footer-text">
                Employee Management Portal
            </footer>
        </main>
    </form>

    <script>
        (function () {
            var passwordInput = document.getElementById('<%= txtpwd.ClientID %>');
            var passwordToggle = document.getElementById('passwordToggle');
            var passwordIcon = document.getElementById('showPasswordIcon');

            if (!passwordInput || !passwordToggle || !passwordIcon) {
                return;
            }

            passwordToggle.addEventListener('click', function () {
                var isPasswordVisible = passwordInput.type === 'text';

                passwordInput.type = isPasswordVisible ? 'password' : 'text';
                passwordToggle.setAttribute('aria-label',
                    isPasswordVisible ? 'Show password' : 'Hide password');
                passwordToggle.setAttribute('aria-pressed',
                    isPasswordVisible ? 'false' : 'true');

                passwordIcon.innerHTML = isPasswordVisible
                    ? '<path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"></path><circle cx="12" cy="12" r="2.5"></circle>'
                    : '<path d="M3 3l18 18"></path><path d="M10.6 6.2A10.7 10.7 0 0 1 12 6c6.5 0 10 6 10 6a17.2 17.2 0 0 1-3.1 3.8"></path><path d="M6.6 6.7C3.6 8.5 2 12 2 12s3.5 6 10 6a10.7 10.7 0 0 0 4.1-.8"></path><path d="M9.9 9.9a3 3 0 0 0 4.2 4.2"></path>';
            });
        }());
    </script>
</body>
</html>
