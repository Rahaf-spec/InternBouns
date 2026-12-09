<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="dashboard.aspx.cs" Inherits="rahaf14124App.adminPortal.dashboard" EnableEventValidation="false" ValidateRequest="false" 
 %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --navy-dark: #001D39;
            --navy-primary: #0A4174;
            --blue-soft: #49769F;
            --cyan-accent: #6EA2B3;
            --bg-page: #f4f7fb;
            --card-border: #eef2f6;
        }

        body {
            background-color: var(--navy-dark);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            overflow-x: hidden;
        }

        /* حاوية الصفحة البيضاء بجانب السايدبار */
        .main-wrapper {
            background-color: #ffffff;
            border-radius: 28px 0 0 28px;
            min-height: 100vh;

        }

        .page-title {
            color: var(--navy-dark);
            font-size: 35px;
            font-weight: 800;
            margin-bottom: 25px;
        }
        .top-header {
            font-size: 25px;
            font-weight: 700;
            color: var(--navy-dark);
            margin-bottom: 18px;
        }

        /* 1. تنسيق كروت المتصدرين في الأعلى (أفقي) */
        .top-performers-card {
            background: #ffffff;
            border: 1.5px solid var(--card-border);
            border-radius: 18px;
            padding: 16px 20px;
            transition: all 0.25s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .top-performers-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 22px rgba(10, 65, 116, 0.08);
        }

        .badge-medal-1 { border-color: #ffd166; background: #fffdf5; }
        .badge-medal-2 { border-color: #c5d3e8; background: #f8fbff; }
        .badge-medal-3 { border-color: #f4a261; background: #fffaf5; }

        .points-pill {
            background-color: #f0f4f8;
            color: var(--navy-primary);
            font-weight: 800;
            font-size: 15px;
            padding: 6px 14px;
            border-radius: 30px;
        }

        /* 2. بطاقات الرسوم البيانية */
        .chart-card {
            background: #ffffff;
            border: 1px solid var(--card-border);
            border-radius: 20px;
            padding: 22px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
            height: 100%;
        }

        .chart-header {
            font-size: 16px;
            font-weight: 700;
            color: var(--navy-dark);
            margin-bottom: 18px;
            text-align: center;
        }

        /* 3. شريط الفلتر والتصدير */
        .filter-export-bar {
            background: #f8fafc;
            border: 1px solid var(--card-border);
            border-radius: 14px;
            padding: 12px 20px;
            margin: 25px 0 15px 0;
            display: flex;
            align-items: center;
            justify-content: flex-start;
            gap: 15px;
        }

        .custom-select-box {
            border-radius: 10px;
            border: 1px solid #d0dbe5;
            padding: 7px 14px;
            font-size: 14px;
            min-width: 240px;
            color: var(--navy-dark);
            background-color: #ffffff;
        }

        .btn-export {
            background-color: var(--navy-primary);
            color: #ffffff;
            font-weight: 600;
            border-radius: 10px;
            padding: 7px 18px;
            border: none;
            transition: 0.2s ease;
        }
        .btn-export:hover {
            background-color: var(--navy-dark);
            color: #ffffff;
        }

        /* 4. جدول سجل النقاط */
        .table-container {
            border: 1px solid var(--card-border);
            border-radius: 18px;
            overflow: hidden;
            background: #ffffff;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
        }

        .custom-grid-table {
            width: 100%;
            margin-bottom: 0;
            border-collapse: separate;
        }
        .custom-grid-table th {
            background-color: #fafbfc;
            color: var(--blue-soft);
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            padding: 14px 16px;
            border-bottom: 1px solid var(--card-border);
        }
        .custom-grid-table td {
            padding: 14px 16px;
            font-size: 14px;
            color: #2b3a4a;
            border-bottom: 1px solid #f1f4f8;
            vertical-align: middle;
        }
        .custom-grid-table tr:hover td {
            background-color: #f8fbff;
        }
    </style>

    <div class="main-wrapper">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
            
            <!-- عنوان الصفحة -->
            <h1 class="page-title">Dashboard</h1>
             <div class="top-header">Top 3 Interns:</div>


            <!-- ================= 1. قسم التوب 3 (Top Performers) ================= -->
            <div class="row g-3 mb-4">
                <asp:Repeater ID="rptLeaderboard" runat="server">
                    <ItemTemplate>
                        <div class="col-md-4">
                            <div class='top-performers-card <%# Container.ItemIndex == 0 ? "badge-medal-1" : Container.ItemIndex == 1 ? "badge-medal-2" : "badge-medal-3" %>'>
                                <div class="d-flex align-items-center gap-3">
                                    <span style="font-size: 26px;">
                                        <%# Container.ItemIndex == 0 ? "🥇" : Container.ItemIndex == 1 ? "🥈" : "🥉" %>
                                    </span>
                                    <div>
                                        <h6 class="mb-0 fw-bold" style="color: var(--navy-dark); font-size: 15px;">
                                            <%# Eval("fullName") %>
                                        </h6>
                                        <small style="color: var(--blue-soft); font-size: 12px;">
                                            <%# Eval("majorName") %>
                                        </small>
                                    </div>
                                </div>
                                <div class="points-pill">
                                    <%# Eval("totalPoints") %> pts
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- ================= 2. الرسوم البيانية جنب بعض ================= -->
            <div class="row g-4 mb-4">
                
                <!-- اليسار: Points by Major -->
                <div class="col-lg-5">
                    <div class="chart-card">
                        <div class="chart-header">Points by Major</div>
                        <div style="height: 240px; position: relative;">
                            <canvas id="majorChart"></canvas>
                        </div>
                    </div>
                </div>

                <!-- اليمين: Points by University -->
                <div class="col-lg-7">
                    <div class="chart-card">
                        <div class="chart-header">Points by University</div>
                        <div style="height: 240px; position: relative;">
                            <canvas id="uniChart"></canvas>
                        </div>
                    </div>
                </div>

            </div>
        <asp:UpdatePanel ID="upDashboard" runat="server" UpdateMode="Conditional">
             <ContentTemplate>
            <!-- ================= 3. شريط الفلترة والتصدير ================= -->
            <div class="filter-export-bar">
                <div class="output-message" style="text-align: left;">
            <asp:Label ID="lblOutPut" runat="server" ClientIDMode="Static"></asp:Label>
        </div>
                <span class="fw-bold" style="color: var(--navy-primary); font-size: 14px;">Filter:</span>
                <asp:DropDownList ID="ddlInternFilter" runat="server" CssClass="custom-select-box"
                    AutoPostBack="True" OnSelectedIndexChanged="ddlInternFilter_SelectedIndexChanged">
                </asp:DropDownList>
                <span class="fw-bold" style="color: var(--navy-primary); font-size: 14px;">Internt ID:</span>
                <asp:TextBox ID="txtInternId" runat="server" CssClass="custom-select-box"></asp:TextBox>
                <asp:LinkButton ID="btnSearch" runat="server" CssClass="btn-export" OnClick="btnSearch_Click">
                    <i class="bi bi-search me-1"></i> 
                </asp:LinkButton>
                <span class="fw-bold" style="color: var(--navy-primary); font-size: 14px;">Export:</span>
                <asp:Button ID="btnExportToExcel" runat="server" Text="Excel" 
                    CssClass="btn-export" OnClick="btnExportToExcel_Click" />
                 <asp:Button ID="btnExportToWord" runat="server" Text="Word" 
                    CssClass="btn-export" OnClick="btnExportToWord_Click" />
                <asp:Button ID="btnExportToPdf" runat="server" Text="PDF" 
                    CssClass="btn-export" OnClick="btnExportToPdf_Click"  />
            </div>

            <!-- ================= 4. جدول السجل (Grid View) بعرض كامل ================= -->
            <div class="table-container">
                <asp:GridView ID="gvBonusLog" runat="server" AutoGenerateColumns="False" 
                    CssClass="custom-grid-table" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="internId" HeaderText="ID" />
                        <asp:BoundField DataField="internName" HeaderText="INTERN NAME" />
                        <asp:BoundField DataField="majorName" HeaderText="MAJOR" />
                        <asp:BoundField DataField="criteriaName" HeaderText="CRITERIA" />
                        <asp:BoundField DataField="points" HeaderText="POINTS" />
                        <asp:BoundField DataField="note" HeaderText="NOTES" />
                        <asp:BoundField DataField="createdAt" HeaderText="DATE" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    </Columns>
                </asp:GridView>
            </div>
                 </ContentTemplate>
          <Triggers>
            <asp:PostBackTrigger ControlID="btnExportToExcel" />
            <asp:PostBackTrigger ControlID="btnExportToWord" />
              <asp:PostBackTrigger ControlID="btnExportToPdf" />
        </Triggers>
            </asp:UpdatePanel>

        </div>


    <!-- Chart.js Script مع ألوان الباليت الزرقاء -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function () {

            // 1. Donut Chart - Points by Major
            var ctxMajor = document.getElementById('majorChart').getContext('2d');
            new Chart(ctxMajor, {
                type: 'doughnut',
                data: {
                    labels: <%= chartLabels %>,
                    datasets: [{
                        data: <%= chartData %>,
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
                            labels: { boxWidth: 12, font: { size: 11 } }
                        }
                    },
                    cutout: '70%'
                }
            });

            // 2. Bar Chart - Points by University
            var ctxUni = document.getElementById('uniChart').getContext('2d');
            new Chart(ctxUni, {
                type: 'bar',
                data: {
                    labels: <%= uniChartLabels %>,
                    datasets: [{
                        label: 'Points',
                        data: <%= uniChartData %>,
                        backgroundColor: '#0A4174',
                        hoverBackgroundColor: '#001D39',
                        borderRadius: 8,
                        barThickness: 50
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        x: {
                            grid: { display: false },
                            ticks: { font: { size: 11 } }
                        },
                        y: {
                            beginAtZero: true,
                            grid: { color: '#f1f4f8' },
                            ticks: { font: { size: 11 } }
                        }
                    }
                }
            });

        });
    </script>
</asp:Content>
