<%@ Page Title="Manage Survey" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="manageSurvey.aspx.cs" Inherits="rahaf14124App.internPortal.manageSurvey" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- استدعاء خط Plus Jakarta Sans و Bootstrap Icons -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

    <style>
        :root {
            --navy-dark: #001D39;
            --navy-primary: #0A4174;
            --blue-soft: #49769F;
            --cyan-accent: #6EA2B3;
            --bg-page: #f4f7fb;
            --card-border: #eef2f6;
        }

        .manage-survey-container, .manage-survey-container * {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .manage-survey-container {
            width: 100%;
        }

        .page-title {
            color: var(--navy-dark);
            font-size: 32px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 20px;
        }

        .output-message {
            margin-bottom: 15px;
            font-weight: 600;
            font-size: 14px;
        }

        /* كروت الأقسام العصرية */
        .section-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 24px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
            margin-bottom: 22px;
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 1.5px solid #f0f4f8;
        }

        .section-header h5 {
            color: var(--navy-dark);
            font-weight: 700;
            font-size: 16px;
            margin: 0;
        }

        .section-badge {
            background-color: #eef5fa;
            color: #0A4174;
            font-weight: 800;
            width: 26px;
            height: 26px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
        }

        /* الحقول والتنسيقات */
        .form-group-custom {
            display: flex;
            flex-direction: column;
            gap: 5px;
            margin-bottom: 14px;
        }

        .form-label-custom {
            font-weight: 600;
            font-size: 12.5px;
            color: #49769F;
        }

        .custom-input, .custom-select {
            border: 1.5px solid #bdd8e9;
            border-radius: 10px;
            padding: 8px 12px;
            font-size: 13px;
            color: #001D39;
            background-color: #ffffff;
            outline: none;
            transition: all 0.2s;
            width: 100%;
            box-sizing: border-box;
        }

        .custom-input:focus, .custom-select:focus {
            border-color: #0A4174;
            box-shadow: 0 0 0 3px rgba(10, 65, 116, 0.1);
        }

        .form-helper-text {
            color: #718096;
            font-size: 11.5px;
            margin-top: 2px;
        }

        /* الأزرار المتناسقة */
        .btn-custom {
            background-color: #0A4174;
            color: #ffffff;
            font-weight: 600;
            font-size: 13px;
            padding: 10px 22px;
            border-radius: 10px;
            border: none;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-custom:hover {
            background-color: #001D39;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        .btn-outline-custom {
            background-color: transparent;
            color: #0A4174;
            border: 1.5px solid #0A4174;
            font-weight: 600;
            font-size: 13px;
            padding: 8px 18px;
            border-radius: 10px;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-outline-custom:hover {
            background-color: #0A4174;
            color: #ffffff;
            box-shadow: 0 4px 10px rgba(10, 65, 116, 0.12);
        }
    </style>

    <div class="manage-survey-container" dir="ltr">
        <h1 class="page-title" style="text-align: left;">Survey Management</h1>

        <div class="output-message" style="text-align: left;">
            <asp:Label ID="lblMsg" runat="server" Visible="false" CssClass="d-block p-2 mb-3 rounded fw-bold text-center"></asp:Label>
        </div>

        <div style="display: flex; gap: 24px; align-items: flex-start; width: 100%;">

            <!-- القسم الأيسر: 1. اختيار أو إنشاء استبيان جديد -->
            <div style="flex: 1; min-width: 0;">
                <div class="section-card">
                    <div class="section-header">
                        <span class="section-badge">1</span>
                        <h5>Select or Create Survey</h5>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Current Active Survey:</label>
                        <asp:DropDownList ID="ddlSurveys" runat="server" CssClass="custom-select"></asp:DropDownList>
                    </div>

                    <div style="margin: 20px 0 14px 0; border-top: 1px dashed #e2e8f0; padding-top: 15px;">
                        <span style="font-weight: 700; font-size: 13px; color: #001D39;">
                            <i class="bi bi-plus-circle me-1" style="color: #0A4174;"></i> Or create a new survey:
                        </span>
                    </div>

                    <div class="row g-2 mb-3">
                        <div class="col-md-6 form-group-custom">
                            <label class="form-label-custom">Survey Title (Arabic):</label>
                            <asp:TextBox ID="txtNewSurveyAr" runat="server" CssClass="custom-input" placeholder="عنوان الاستبيان..."></asp:TextBox>
                        </div>
                        <div class="col-md-6 form-group-custom">
                            <label class="form-label-custom">Survey Title (English):</label>
                            <asp:TextBox ID="txtNewSurveyEn" runat="server" CssClass="custom-input" placeholder="Survey Title..."></asp:TextBox>
                        </div>
                    </div>

                    <div>
                        <asp:Button ID="btnCreateSurvey" runat="server" Text="Create Survey" CssClass="btn-outline-custom" OnClick="btnCreateSurvey_Click" />
                    </div>
                </div>
            </div>

            <!-- القسم الأيمن: 2. إضافة الأسئلة للاستبيان -->
            <div style="flex: 1.2; min-width: 0;">
                <div class="section-card">
                    <div class="section-header">
                        <span class="section-badge">2</span>
                        <h5>Add Question to Selected Survey</h5>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Question Text (Arabic):</label>
                        <asp:TextBox ID="txtQuestionAr" runat="server" CssClass="custom-input" placeholder="نص السؤال بالعربية..."></asp:TextBox>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Question Text (English):</label>
                        <asp:TextBox ID="txtQuestionEn" runat="server" CssClass="custom-input" placeholder="Question text in English..."></asp:TextBox>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Response Type:</label>
                        <asp:DropDownList ID="ddlType" runat="server" CssClass="custom-select">
                            <asp:ListItem Value="singlechoice" Text="Single Choice"></asp:ListItem>
                            <asp:ListItem Value="multiplechoice" Text="Multiple Choice"></asp:ListItem>
                            <asp:ListItem Value="text" Text="Free Text"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Options (Arabic, comma-separated):</label>
                        <asp:TextBox ID="txtOptionsAr" runat="server" CssClass="custom-input" placeholder="ممتاز, جيد, مقبول..."></asp:TextBox>
                        <span class="form-helper-text"><i class="bi bi-info-circle me-1"></i> Leave blank if the response type is Free Text.</span>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Options (English, comma-separated):</label>
                        <asp:TextBox ID="txtOptionsEn" runat="server" CssClass="custom-input" placeholder="Excellent, Good, Fair..."></asp:TextBox>
                    </div>

                    <div style="margin-top: 18px;">
                        <asp:Button ID="btnAddQuestion" runat="server" Text="Save Question" CssClass="btn-custom" style="width: 100%;" OnClick="btnAddQuestion_Click" />
                    </div>
                </div>
            </div>

        </div>

    </div>
</asp:Content>