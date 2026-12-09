<%@ Page Title="Training Survey" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="survey.aspx.cs" Inherits="rahaf14124App.internPortal.survey" culture="auto" uiculture="auto" meta:resourcekey="PageResource1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- استدعاء خط Plus Jakarta Sans وأيقونات Bootstrap -->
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

        .survey-container, .survey-container * {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        .survey-container {
            width: 100%;
            max-width: 860px;
            margin: 0 auto;
        }

        /* شريط التحكم العلوي */
        .survey-top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            padding: 12px 20px;
            border-radius: 16px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 15px rgba(0, 29, 57, 0.03);
            margin-bottom: 22px;
        }

        .custom-select-survey {
            border: 1.5px solid #bdd8e9;
            border-radius: 10px;
            padding: 6px 12px;
            font-size: 13px;
            font-weight: 700;
            color: #001D39;
            background-color: #ffffff;
            outline: none;
            transition: all 0.2s;
            cursor: pointer;
        }

        .custom-select-survey:focus {
            border-color: #0A4174;
            box-shadow: 0 0 0 3px rgba(10, 65, 116, 0.1);
        }

        /* زر تبديل اللغة */
        .btn-lang-toggle {
            background-color: transparent;
            color: #0A4174;
            border: 1.5px solid #bdd8e9;
            font-weight: 700;
            font-size: 12.5px;
            padding: 6px 14px;
            border-radius: 10px;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-lang-toggle:hover {
            background-color: #0A4174;
            color: #ffffff;
            border-color: #0A4174;
            box-shadow: 0 4px 10px rgba(10, 65, 116, 0.12);
        }

        /* ترويسة الاستبيان */
        .survey-header-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 28px 20px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
            text-align: center;
            margin-bottom: 24px;
        }

        .survey-header-card h1 {
            color: var(--navy-dark);
            font-size: 26px;
            font-weight: 800;
            letter-spacing: -0.5px;
            margin-bottom: 8px;
        }

        .survey-header-card p {
            color: var(--blue-soft);
            font-size: 14px;
            font-weight: 500;
            margin: 0;
        }

        /* تنسيق بطاقات الأسئلة المنشأة برمجياً */
        .survey-container .card {
            background: #ffffff !important;
            border-radius: 18px !important;
            border: 1px solid #eef5fa !important;
            box-shadow: 0 4px 18px rgba(0, 29, 57, 0.04) !important;
            padding: 20px 24px !important;
            margin-bottom: 16px !important;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .survey-container .card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 29, 57, 0.08) !important;
        }

        .survey-container .card h6 {
            color: var(--navy-dark) !important;
            font-size: 15px !important;
            font-weight: 700 !important;
            margin-bottom: 14px !important;
        }

        /* تنسيق خيارات الأسئلة (RadioButtonList & CheckBoxList) */
        .survey-container table {
            width: 100%;
        }

        .survey-container table td {
            padding: 6px 4px;
        }

        .survey-container input[type="radio"], 
        .survey-container input[type="checkbox"] {
            accent-color: #0A4174;
            transform: scale(1.15);
            cursor: pointer;
            margin-inline-end: 8px;
        }

        .survey-container label {
            color: #2d3748;
            font-size: 13.5px;
            font-weight: 500;
            cursor: pointer;
        }

        .survey-container textarea.form-control {
            border: 1.5px solid #bdd8e9;
            border-radius: 12px;
            padding: 10px 14px;
            font-size: 13.5px;
            color: #001D39;
            outline: none;
            transition: all 0.2s;
        }

        .survey-container textarea.form-control:focus {
            border-color: #0A4174;
            box-shadow: 0 0 0 3px rgba(10, 65, 116, 0.1);
        }

        /* زر إرسال الاستبيان */
        .btn-submit-survey {
            background-color: #0A4174;
            color: #ffffff;
            font-weight: 700;
            font-size: 14.5px;
            padding: 12px 36px;
            border-radius: 12px;
            border: none;
            transition: all 0.2s ease;
            cursor: pointer;
            box-shadow: 0 4px 14px rgba(10, 65, 116, 0.2);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-submit-survey:hover {
            background-color: #001D39;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0, 29, 57, 0.25);
            color: #ffffff;
        }

        .survey-msg-box {
            font-size: 14px;
            font-weight: 600;
            margin-top: 14px;
        }
    </style>

    <div class="survey-container">
        
        <!-- شريط التحكم العلوي: اختيار رقم الاستبيان وتغيير اللغة -->
        <div class="survey-top-bar">
            <div style="display: flex; align-items: center; gap: 8px;">
                <i class="bi bi-ui-checks-grid me-1" style="font-size: 12.5px; color: #49769F;"></i>
                <asp:Label ID="lblSurveyName" runat="server" 
                    style="font-size: 12.5px; font-weight: 700; color: #49769F;" 
                    Text="Survey :" 
                    meta:resourcekey="lblSurveyNameResource1">
                </asp:Label>
                <asp:DropDownList ID="ddlSurveyNumber" runat="server" AutoPostBack="true" 
                    OnSelectedIndexChanged="ddlSurveyNumber_SelectedIndexChanged" 
                    CssClass="custom-select-survey" >
                </asp:DropDownList>
            </div>

            <div>
                <asp:Button ID="btnSwichLang" runat="server" CssClass="btn-lang-toggle" OnClick="btnSwichLang_Click" Text="English" />
            </div>
        </div>

        <!-- ترويسة الاستبيان الترحيبية -->
        <div class="survey-header-card">
            <h1><asp:Literal ID="litWelcome" runat="server" Text="Welcome to the Training Survey" meta:resourcekey="litWelcomeResource1"></asp:Literal></h1>
            <p><asp:Label ID="lblSubtitle" runat="server" Text="Please provide your feedback to improve future internships" meta:resourcekey="lblSubtitleResource1"></asp:Label></p>
            <p>
    <asp:Label ID="lblOutput" CssClass="survey-msg-box d-inline-block" style="color: green;" Text="You have already submitted this survey." runat="server" meta:resourcekey="lblOutputResource1"></asp:Label>
</p>  </div>

        <!-- مكان توليد أسئلة الاستبيان ديناميكياً -->
        <asp:PlaceHolder ID="phSurveyQuestions" runat="server"></asp:PlaceHolder>

        <!-- زر الإرسال والرسائل التنبيهية -->
        <div class="text-center mt-4 mb-4">
            <asp:Button ID="btnSubmitSurvey" Visible="false" runat="server" Text="Submit Survey" CssClass="btn-submit-survey" OnClick="btnSubmitSurvey_Click" meta:resourcekey="btnSubmitSurveyResource1" />
            <br />
            <asp:Label ID="lblMsg" runat="server" Visible="false" CssClass="survey-msg-box d-inline-block" meta:resourcekey="lblMsgResource1"></asp:Label>
        </div>

    </div>

</asp:Content>