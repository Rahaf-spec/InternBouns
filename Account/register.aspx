<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="rahaf14124App.Account.register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --navy-dark: #001D39;
            --navy-primary: #0A4174;
            --blue-soft: #49769F;
            --cyan-accent: #6EA2B3;
        }

        /* ضبط الصفحة لتكون بارتفاع الشاشة كاملة وتوسيط المحتوى تماماً */
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background-color: var(--navy-dark) !important;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        /* حاوية التوسيط التام في منتصف الشاشة */
        .register-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }

        /* كرت عريض ومريح في منتصف الشاشة */
        .single-register-card {
            background: #ffffff;
            border-radius: 24px;
            padding: 45px 55px;
            width: 100%;
            max-width: 760px; /* زيادة العرض لتبدو الحقول أوسع */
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

        /* تكبير وتوسيع الحقول */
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

        /* زر التسجيل */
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

        /* إلغاء أي تأثيرات إطارات سابقة */
        .main-content, .app-wrapper {
            background: transparent !important;
            box-shadow: none !important;
            border: none !important;
            padding: 0 !important;
        }
    </style>
    <div class="register-wrapper">
            <div class="single-register-card">
                
                <!-- الشعار والعنوان -->
                <div class="text-center mb-4">
                    <div class="brand-title">★ Tamyuz | تميّز</div>
                    <div class="brand-sub mt-1">Intern Account Activation</div>
                </div>

                <!-- الصف الأول: رقم المتدرب + الإيميل -->
                <div class="row g-4 mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Intern ID</label>
                        <asp:TextBox ID="txtInternId" runat="server" CssClass="form-control" placeholder="e.g. 11"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Registered email"></asp:TextBox>
                    </div>
                </div>

                <!-- الصف الثاني: كلمة المرور + تأكيد كلمة المرور -->
                <div class="row g-4 mb-4">
                    <div class="col-md-6">
                        <label class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Minimum 3 characters"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Confirm Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Re-type password"></asp:TextBox>
                    </div>
                </div>

                <!-- زر تفعيل الحساب -->
                <asp:Button ID="btnRegister" runat="server" Text="Active Account" CssClass="btn-custom" OnClick="btnRegister_Click" />

                <!-- رسائل النجاح أو التنبيه -->
                <div class="mt-3 text-center">
                    <asp:Label ID="lblMsg" runat="server" Font-Bold="true"></asp:Label>
                </div>

                <!-- رابط تسجيل الدخول -->
                <div class="mt-3 text-center">
                    <small style="color: #6c757d; font-size: 14px;">Already have an account? 
                        <a href="login.aspx" style="color: var(--navy-primary); font-weight: bold; text-decoration: none;">Log In</a>
                    </small>
                </div>

            </div>
        </div>
</asp:Content>
