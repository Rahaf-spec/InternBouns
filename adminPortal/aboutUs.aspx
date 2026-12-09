<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="aboutUs.aspx.cs" Inherits="rahaf14124App.adminPortal.aboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- استدعاء خط Plus Jakarta Sans و Bootstrap Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

    <style>
        .about-container, .about-container * {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        .about-container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding-top: 20px;
            padding-bottom: 40px;
        }

        /* تخطيط الشبكة (قسمين جنب بعض) */
        .about-grid-layout {
            display: flex;
            gap: 25px;
            align-items: flex-start;
            width: 100%;
        }

        /* القسم الأيسر: نظرة عامة عن المشروع (أبيض) */
        .overview-card {
            flex: 1.5;
            background: #ffffff;
            border-radius: 20px;
            padding: 30px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
        }

        .section-tag {
            font-size: 11px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #49769F;
            margin-bottom: 8px;
        }

        .card-main-title {
            font-size: 26px;
            font-weight: 800;
            color: #001D39;
            margin-bottom: 15px;
        }

        .text-body-custom {
            font-size: 14px;
            line-height: 1.7;
            color: #4a5568;
            margin-bottom: 25px;
        }

        /* شبكة المميزات */
        .features-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .feature-box {
            background: #f8fbfe;
            border: 1.5px solid #eef5fa;
            border-radius: 14px;
            padding: 16px;
            transition: all 0.2s ease;
        }

        .feature-box:hover {
            border-color: #bdd8e9;
            background: #f1f6fa;
        }

        .feature-title {
            font-size: 13px;
            font-weight: 700;
            color: #001D39;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .feature-desc {
            font-size: 12px;
            color: #718096;
            line-height: 1.4;
            margin: 0;
        }

        /* القسم الأيمن: معلومات المتدربين (كحلي داكن) */
        .developer-card {
            flex: 1;
            background: #001D39;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        .developer-card .section-tag {
            color: #6EA2B3;
        }

        .developer-card .card-main-title {
            color: #ffffff;
            margin-bottom: 25px;
        }

        .dev-info-group {
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .dev-info-group:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .info-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #6EA2B3;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 15px;
            font-weight: 700;
            color: #ffffff;
        }

        /* لون أيقونة النجمة الذهبية للميزات */
        .star-icon-gold {
            color: #ffc107;
        }

        /* التجاوب مع الشاشات الصغيرة */
        @media (max-width: 900px) {
            .about-grid-layout {
                flex-direction: column;
            }
        }
    </style>

    <div class="about-container" dir="ltr">

        <div class="about-grid-layout">
            
            <!-- القسم الأيسر: نظرة عامة عن المشروع والمميزات بصياغة بسيطة -->
            <div class="overview-card">
                <div class="section-tag">PROJECT OVERVIEW</div>
                <h2 class="card-main-title">About the Project</h2>
                
                <p class="text-body-custom">
                    <strong>Tamyuz</strong> is an easy-to-use web platform designed to help supervisors manage interns smoothly. It allows adding interns one by one or all at once using Excel, creating online surveys in Arabic and English, awarding bonus points, and viewing clear leaderboards and performance charts in one place.
                </p>

                <!-- شبكة المميزات الست بمصطلحات واضحة ومباشرة -->
                <div class="features-grid">
                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Excel File Upload
                        </div>
                        <p class="feature-desc">Add many interns at the same time by simply uploading an Excel file.</p>
                    </div>

                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Online Surveys
                        </div>
                        <p class="feature-desc">Create and send questions in Arabic and English with single submission control.</p>
                    </div>

                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Intern Portal
                        </div>
                        <p class="feature-desc">A simple page where interns can log in, view their points and rankings on a dashboard, switch survey language and fill surveys.</p>
                    </div>

                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Bonus Points System
                        </div>
                        <p class="feature-desc">Give reward points to interns for their work and keep track of their scores.</p>
                    </div>

                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Top Interns Board
                        </div>
                        <p class="feature-desc">See the highest-scoring interns on a live podium and compare results by major.</p>
                    </div>

                    <div class="feature-box">
                        <div class="feature-title">
                            <i class="bi bi-star-fill star-icon-gold"></i> Reports & Analytics
                        </div>
                        <p class="feature-desc">Check survey answers, review intern numbers, and download records easily.</p>
                    </div>
                </div>
            </div>

            <!-- القسم الأيمن: معلومات المتدربات -->
            <div class="developer-card">
                <div class="section-tag">INTERN INFORMATION</div>
                <h2 class="card-main-title">Project Developers</h2>

                <div class="dev-info-group">
                    <div class="info-label">Team Leader:</div>
                    <div class="info-value">Rahaf Mohammed Salem Bin-Madhi</div>
                    <div class="info-label" style="margin-top: 8px;">File Number</div>
                    <div class="info-value" style="color: #6EA2B3;">14124</div>
                </div>

                <div class="dev-info-group">
                    <div class="info-label">Team Member:</div>
                    <div class="info-value">Aljazi Awad Hassan Alshahrani</div>
                    <div class="info-label" style="margin-top: 8px;">File Number</div>
                    <div class="info-value" style="color: #6EA2B3;">14257</div>
                </div>

                <div class="dev-info-group">
                    <div class="info-label">Team Member:</div>
                    <div class="info-value">Tayf Mohammed Saeed Alahmari</div>
                    <div class="info-label" style="margin-top: 8px;">File Number</div>
                    <div class="info-value" style="color: #6EA2B3;">14254</div>
                </div>

            </div>

        </div>
    </div>
</asp:Content>