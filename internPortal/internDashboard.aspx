<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="internDashboard.aspx.cs" Inherits="rahaf14124App.internPortal.internDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        /* كروت الإحصائيات العامة */
        .stat-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 22px;
            border: 1px solid #eef2f6;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            transition: transform 0.2s ease;
            height: 100%;
        }
        .stat-card:hover {
            transform: translateY(-2px);
        }

        .stat-title {
            color: #49769F;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .stat-value {
            color: #001D39;
            font-size: 28px;
            font-weight: 800;
            margin-bottom: 4px;
        }

        /* --- تخصيص كرت الرتبة Top 3 --- */
        .rank-card-gold {
            background: linear-gradient(135deg, #fffbf0 0%, #fff3cd 100%);
            border: 2px solid #ffeeba;
            box-shadow: 0 6px 20px rgba(255, 193, 7, 0.15);
        }
        .rank-card-silver {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border: 2px solid #dee2e6;
            box-shadow: 0 6px 20px rgba(108, 117, 125, 0.12);
        }
        .rank-card-bronze {
            background: linear-gradient(135deg, #fff8f5 0%, #fde2d7 100%);
            border: 2px solid #f8c6b5;
            box-shadow: 0 6px 20px rgba(220, 53, 69, 0.1);
        }
        .rank-card-normal {
            background: #ffffff;
            border: 1px solid #eef2f6;
        }

        /* كرت الرسم البياني والجدول */
        .dashboard-box {
            background: #ffffff;
            border: 1px solid #eef2f6;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            height: 100%;
        }

        .box-title {
            color: #001D39;
            font-weight: 700;
            font-size: 17px;
            margin-bottom: 20px;
        }

        /* جدول سجل النقاط */
        .custom-intern-table {
            width: 100%;
            border-collapse: separate;
        }
        .custom-intern-table th {
            background-color: #fafbfc;
            color: #49769F;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            padding: 12px 14px;
            border-bottom: 1px solid #eef2f6;
        }
        .custom-intern-table td {
            padding: 12px 14px;
            font-size: 13.5px;
            color: #2b3a4a;
            border-bottom: 1px solid #f1f4f8;
            vertical-align: middle;
        }
        .points-badge {
            background: #e8f5e9;
            color: #2e7d32;
            font-weight: 800;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        .table-scroll-container {
        max-height: 320px;
        overflow-y: auto;
        }
        .table-scroll-container::-webkit-scrollbar {
            width: 6px;
        }
        .table-scroll-container::-webkit-scrollbar-thumb {
            background: #bdd8e9;
            border-radius: 10px;
        }
    </style>

    <div class="container-fluid p-0">
        
        <!-- ترويسة الصفحة والترحيب -->
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 class="fw-bold mb-1" style="color: #001D39;">
                    Welcome back, <asp:Label ID="lblInternName" runat="server" Text="Intern"></asp:Label>
                </h2>
                <small style="color: #49769F;">
                    <asp:Label ID="lblMajorUni" runat="server"></asp:Label>
                </small>
            </div>
          
        </div>

        <!-- صف كروت الـ KPI (إجمالي النقاط، الرتبة المميزة، التكريمات) -->
        <div class="row g-3 mb-4">
            
            <!-- 1. إجمالي النقاط -->
            <div class="col-md-4">
                <div class="stat-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="stat-title">Total Points</div>
                        <div class="stat-value" style="color: #0A4174;">
                            <asp:Label ID="lblTotalPoints" runat="server" Text="0 pts"></asp:Label>
                        </div>
                        <small class="text-muted">Accumulated training score</small>
                    </div>
                    <div class="rounded-circle p-3" style="background: #e9f2fb; color: #0A4174; font-size: 24px;">
                        <i class="bi bi-star-fill"></i>
                    </div>
                </div>
            </div>

            <!-- 2. كرت الرتبة (تتغير ألوانه وأيقونته تلقائياً عند كونه Top 3) -->
            <div class="col-md-4">
                <div class="stat-card <%= rankCssClass %> d-flex align-items-center justify-content-between">
                    <div>
                        <div class="stat-title">Overall Rank</div>
                        <div class="stat-value">
                            <%= rankDisplay %>
                        </div>
                        <small class="fw-semibold"><%= rankSubtitle %></small>
                    </div>
                    <div style="font-size: 32px;">
                        <i class="bi <%= rankBadgeIcon %>"></i>
                    </div>
                </div>
            </div>

            <!-- 3. عدد مرات التكريم / البونص -->
            <div class="col-md-4">
                <div class="stat-card d-flex align-items-center justify-content-between">
                    <div>
                        <div class="stat-title">Awards Received</div>
                        <div class="stat-value" style="color: #6EA2B3;">
                            <asp:Label ID="lblTotalAwards" runat="server" Text="0"></asp:Label>
                        </div>
                        <small class="text-muted">Total bonus badges earned</small>
                    </div>
                    <div class="rounded-circle p-3" style="background: #f0f7f9; color: #6EA2B3; font-size: 24px;">
                        <i class="bi bi-check-circle-fill"></i>
                    </div>
                </div>
            </div>

        </div>

        <!-- صف الرسوم البيانية وسجل النقاط -->
        <div class="row g-4 align-items-stretch">
    
    <!-- 1. الرسم البياني (تمت زيادة عرضه إلى 5 أعمدة مع توسيط الرسم) -->
    <div class="col-lg-5">
                <div class="dashboard-box d-flex flex-column justify-content-between">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div class="box-title mb-0">Points by Criteria</div>
                        <span class="badge" style="background-color: #eef5fa; color: #0A4174; font-size: 11px;">Distribution</span>
                    </div>
            
                    <div style="height: 280px; position: relative;">
                        <canvas id="criteriaChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- 2. جدول سجل البونص والملاحظات (بعرض 7 أعمدة مع شريط تمرير داخلي) -->
            <div class="col-lg-7">
                <div class="dashboard-box d-flex flex-column">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div class="box-title mb-0">My Bonus History & Notes</div>
                        <small class="text-muted"><i class="bi bi-clock-history me-1"></i>Recent activities</small>
                    </div>
            
                    <div class="table-responsive table-scroll-container flex-grow-1">
                        <asp:GridView ID="gvMyBonusLog" runat="server" AutoGenerateColumns="False" 
                            CssClass="custom-intern-table" GridLines="None" EmptyDataText="No bonus points recorded yet. Keep up the effort!">
                            <Columns>
                                <asp:BoundField DataField="criteriaName" HeaderText="CRITERIA" />
                                <asp:TemplateField HeaderText="POINTS">
                                    <ItemTemplate>
                                        <span class="points-badge">+<%# Eval("points") %></span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="note" HeaderText="SUPERVISOR NOTE" />
                                <asp:BoundField DataField="createdAt" HeaderText="DATE" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

        </div>

    </div>

    <!-- سكربت الرسم البياني -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var ctx = document.getElementById('criteriaChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: <%= criteriaChartLabels %>,
                    datasets: [{
                        data: <%= criteriaChartData %>,
                        backgroundColor: ['#0A4174', '#49769F', '#6EA2B3', '#7BBDE8', '#2A628F'],
                        borderWidth: 2,
                        borderColor: '#ffffff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: { boxWidth: 10, font: { size: 11 } }
                        }
                    },
                    cutout: '65%'
                }
            });
        });
    </script>
</asp:Content>
