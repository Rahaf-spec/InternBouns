<%@ Page Title="Survey Results" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="surveyResults.aspx.cs" Inherits="rahaf14124App.adminPortal.surveyResults" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- استدعاء الخط والأيقونات -->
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

        .analytics-container, .analytics-container * {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .analytics-container {
            width: 100%;
            padding-bottom: 30px;
        }

         .page-title {
            color: var(--navy-dark);
            font-size: 35px;
            font-weight: 800;
            margin-bottom: 25px;
        }

        /* كرت الفلتر العلوي */
        .filter-header-card {
            background: #ffffff;
            border: 1px solid var(--card-border);
            border-radius: 16px;
            padding: 16px 20px;
            box-shadow: 0 4px 15px rgba(0, 29, 57, 0.03);
            margin-bottom: 20px;
        }

        .custom-select-box {
            border: 1.5px solid #bdd8e9;
            border-radius: 10px;
            padding: 8px 12px;
            font-size: 13.5px;
            color: var(--navy-dark);
            background-color: #ffffff;
            outline: none;
            width: 100%;
        }

        .custom-select-box:focus {
            border-color: var(--navy-primary);
            box-shadow: 0 0 0 3px rgba(10, 65, 116, 0.1);
        }

        /* كروت الإحصائيات */
        .stat-card-clean {
            background: #ffffff;
            border: 1px solid var(--card-border);
            border-radius: 16px;
            padding: 16px 20px;
            box-shadow: 0 4px 15px rgba(0, 29, 57, 0.03);
            display: flex;
            align-items: center;
            gap: 15px;
            height: 100%;
        }

        .stat-icon-wrapper {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background-color: #eef5fa;
            color: var(--navy-primary);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .stat-meta-title {
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--blue-soft);
            margin-bottom: 2px;
        }

        .stat-meta-value {
            font-size: 22px;
            font-weight: 800;
            color: var(--navy-dark);
            line-height: 1.2;
        }

        /* كروت الأقسام العامة */
        .section-box-card {
            background: #ffffff;
            border: 1px solid var(--card-border);
            border-radius: 18px;
            padding: 22px;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
            height: 100%;
        }

        .card-inner-title {
            color: var(--navy-dark);
            font-weight: 700;
            font-size: 16px;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        /* تنسيق شريط التقدم */
        .progress-custom {
            height: 7px;
            border-radius: 6px;
            background-color: #f1f5f9;
            overflow: hidden;
        }

        .progress-bar-custom {
            background-color: var(--navy-primary);
            border-radius: 6px;
        }

        /* تنسيق جدول إجابات الطلاب */
        .answers-grid-scroll {
            max-height: 480px;
            overflow-y: auto;
            border-radius: 12px;
            border: 1px solid #f0f4f8;
        }

        .custom-answers-table {
            width: 100%;
            margin-bottom: 0;
            border-collapse: separate;
            border-spacing: 0;
        }

        .custom-answers-table th {
            background-color: #f8fbfe;
            color: var(--blue-soft);
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 11px 14px;
            border-bottom: 1.5px solid #eef5fa;
            position: sticky;
            top: 0;
            z-index: 2;
        }

        .custom-answers-table td {
            padding: 11px 14px;
            font-size: 13px;
            color: #2d3748;
            border-bottom: 1px solid #f0f4f8;
            vertical-align: middle;
        }

        .custom-answers-table tr:hover td {
            background-color: #f8fbff;
        }

        .answer-pill {
            background-color: #eef5fa;
            color: var(--navy-primary);
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 8px;
            display: inline-block;
            font-size: 12.5px;
        }

        .feedback-bubble {
            background-color: #f8fafc;
            border: 1px solid #eef2f6;
            border-left: 3.5px solid var(--navy-primary);
            border-radius: 8px;
            padding: 12px 14px;
            margin-bottom: 10px;
        }
    </style>

    <div class="analytics-container" dir="ltr">
        <h1 class="page-title">Survey Analytics</h1>

        <!-- 1. شريط الاختيار العلوي (Survey & Question Dropdowns) -->
        <div class="filter-header-card">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label small fw-bold text-muted mb-1"><i class="bi bi-ui-checks me-1"></i>Select Survey:</label>
                    <asp:DropDownList ID="ddlSurveys" runat="server" CssClass="custom-select-box"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlSurveys_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <div class="col-md-6">
                    <label class="form-label small fw-bold text-muted mb-1"><i class="bi bi-question-circle me-1"></i>Select Question:</label>
                    <asp:DropDownList ID="ddlQuestions" runat="server" CssClass="custom-select-box"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlQuestions_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>
            </div>
        </div>

        <!-- 2. الكروت الإحصائية الثلاثة جنب بعض -->
        <div class="row g-3 mb-4">
            <div class="col-md-4">
                <div class="stat-card-clean">
                    <div class="stat-icon-wrapper">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <div>
                        <div class="stat-meta-title">Total Responses</div>
                        <div class="stat-meta-value">
                            <asp:Label ID="lblTotalResponses" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card-clean">
                    <div class="stat-icon-wrapper">
                        <i class="bi bi-pie-chart-fill"></i>
                    </div>
                    <div>
                        <div class="stat-meta-title">Participation Rate</div>
                        <div class="stat-meta-value">
                            <asp:Label ID="lblParticipationRate" runat="server" Text="0%"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="stat-card-clean">
                    <div class="stat-icon-wrapper">
                        <i class="bi bi-clock-history"></i>
                    </div>
                    <div>
                        <div class="stat-meta-title">Latest Submission</div>
                        <div class="stat-meta-value" style="font-size: 16px; font-weight: 700; margin-top: 4px;">
                            <asp:Label ID="lblLatestSubmission" runat="server" Text="N/A"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 3. تقسيم الصفحة الجديد: الجانب الأيسر نسب/آراء، والجانب الأيمن جدول الطلاب وإجاباتهم -->
        <div class="row g-4 align-items-stretch">
            
            <!-- العمود الأيسر (40%): توزيع الإجابات أو الآراء المفتوحة -->
            <div class="col-lg-5">
                
                <!-- في حال كان السؤال خيارات -->
                <asp:Panel ID="pnlChoiceDistribution" runat="server" CssClass="section-box-card">
                    <div class="card-inner-title">
                        <i class="bi bi-bar-chart-line text-primary"></i> Answer Breakdown
                    </div>
                    <asp:Repeater ID="rptDistribution" runat="server">
                        <ItemTemplate>
                            <div class="mb-3">
                                <div class="d-flex justify-content-between mb-1" style="font-size: 13px;">
                                    <span class="fw-bold" style="color: var(--navy-dark);"><%# Eval("AnswerText") %></span>
                                    <span style="color: var(--blue-soft); font-weight: 600;"><%# Eval("VoteCount") %> votes (<%# Eval("Percentage") %>%)</span>
                                </div>
                                <div class="progress-custom">
                                    <div class="progress-bar-custom" style='<%# "height: 100%; width: " + Eval("Percentage") + "%;" %>'></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>

                <!-- في حال كان السؤال نصي مفتوح -->
                <asp:Panel ID="pnlTextResults" runat="server" CssClass="section-box-card" Visible="false">
                    <div class="card-inner-title">
                        <i class="bi bi-chat-left-text text-primary"></i> Open Responses
                    </div>
                    <div style="max-height: 480px; overflow-y: auto;">
                        <asp:Repeater ID="rptFeedback" runat="server">
                            <ItemTemplate>
                                <div class="feedback-bubble">
                                    <div class="fw-bold small text-primary mb-1"><i class="bi bi-person-circle me-1"></i><%# Eval("internFullName") %></div>
                                    <div style="font-size: 13px; color: #334155;"><%# Eval("responseAnswer") %></div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Label ID="lblNoFeedback" runat="server" Text="No responses submitted yet." CssClass="text-muted small" Visible="false"></asp:Label>
                    </div>
                </asp:Panel>

            </div>

            <!-- العمود الأيمن (60%): القريد فيو التفصيلي لجميع الطلاب وإجاباتهم -->
            <div class="col-lg-7">
                <div class="section-box-card">
                    <div class="card-inner-title">
                        <i class="bi bi-table text-primary"></i> Interns Responses Details
                    </div>

                    <div class="answers-grid-scroll">
                        <asp:GridView ID="gvDetailedAnswers" runat="server" AutoGenerateColumns="False" 
                            CssClass="custom-answers-table" GridLines="None">
                            <Columns>
                                <asp:BoundField DataField="internFullName" HeaderText="Intern Name" />
                                <asp:BoundField DataField="internEmail" HeaderText="Email" />
                                <asp:TemplateField HeaderText="Answer">
                                    <ItemTemplate>
                                        <span class="answer-pill">
                                            <%# Eval("responseAnswer") %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="submissionDate" HeaderText="Submitted At" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

        </div>

    </div>

</asp:Content>