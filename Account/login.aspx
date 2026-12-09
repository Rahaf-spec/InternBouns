<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" 
    Inherits="rahaf14124App.Account.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --navy-dark: #001D39;
            --navy-primary: #0A4174;
            --blue-soft: #49769F;
            --cyan-accent: #6EA2B3;
        }


        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background-color: var(--navy-dark) !important;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

  
        .login-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }

        .single-login-card {
            background: #ffffff;
            border-radius: 24px;
            padding: 45px 55px;
            width: 100%;
            max-width: 580px; 
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.4);
        }

        .brand-title {
            color: var(--navy-dark);
            font-weight: 800;
            font-size: 28px;
        }

        .brand-sub {
            color: var(--blue-soft);
            font-size: 15px;
            font-weight: 500;
        }

        .form-label {
            color: var(--navy-primary);
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .form-control {
            border-radius: 12px;
            border: 1.5px solid #d0dbe5;
            padding: 12px 16px;
            font-size: 15px;
            color: var(--navy-dark);
            transition: all 0.2s ease;
        }

        .form-control:focus {
            border-color: var(--navy-primary);
            box-shadow: 0 0 0 0.25rem rgba(10, 65, 116, 0.15);
        }


        .btn-custom {
            background-color: var(--navy-primary);
            color: #ffffff;
            font-weight: 700;
            font-size: 16px;
            border-radius: 12px;
            padding: 14px;
            border: none;
            width: 100%;
            transition: all 0.2s ease;
        }

        .btn-custom:hover {
            background-color: #001529;
            color: #ffffff;
            transform: translateY(-1px);
        }


        .main-content, .app-wrapper {
            background: transparent !important;
            box-shadow: none !important;
            border: none !important;
            padding: 0 !important;
        }
    </style>
      <div class="login-wrapper">
            <div class="single-login-card">
                

                <div class="text-center mb-4">
                    <div class="brand-title">★ Tamyuz | تميّز</div>
                    <div class="brand-sub mt-1">Sign In to Your Account</div>
                </div>

            
                <div class="mb-3">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" placeholder="Enter your email or username"></asp:TextBox>
                </div>

                <div class="mb-4">
                    <label class="form-label">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                </div>


                <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn-custom" OnClick="btnLogin_Click" />

                <div class="mt-3 text-center">
                    <asp:Label ID="lblOutput" runat="server" Font-Bold="true"></asp:Label>
                </div>

                <div class="mt-3 text-center">
                    <small style="color: #6c757d; font-size: 14px;">First time here? 
                        <a href="register.aspx" style="color: var(--navy-primary); font-weight: bold; text-decoration: none;">Activate Account</a>
                    </small>
                </div>

            </div>
        </div>
</asp:Content>
