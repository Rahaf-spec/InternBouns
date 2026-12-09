<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="addBonusPoints.aspx.cs" Inherits="rahaf14124App.adminPortal.addBonusPoints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- استدعاء خط Plus Jakarta Sans العصري -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap Icons -->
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
        .manage-container, .manage-container * {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .manage-container {
            width: 100%;
        }

        .page-title {
            color: var(--navy-dark);
            font-size: 35px;
            font-weight: 800;
            margin-bottom: 25px;

        }

        .output-message {
            margin-bottom: 15px;
            font-weight: 600;
            font-size: 14px;
        }

        /* كرت نموذج الإدخال */
        .form-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 30px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
        }

        /* تخطيط الشبكة: النوت يمين والحقول يسار */
        .form-grid-layout {
            display: flex;
            gap: 30px;
            align-items: flex-start;
        }

        .form-column-left {
            flex: 1.2;
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-column-right {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-row-custom {
            display: flex;
            gap: 15px;
        }

        .form-group-custom {
            flex: 2;
            min-width: 0;
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .form-label-custom {
            font-weight: 600;
            font-size: 13px;
            color: #49769F;
            text-align: left;
        }

        .custom-input, .custom-select {
            border: 1.5px solid #bdd8e9;
            border-radius: 12px;
            padding: 10px 14px;
            font-size: 13px;
            color: #001D39;
            background-color: #ffffff;
            outline: none;
            transition: all 0.2s;
            width: 100%;
            text-align: left;
        }

        .custom-input:focus, .custom-select:focus {
            border-color: #0A4174;
            box-shadow: 0 0 0 3px rgba(10, 65, 116, 0.1);
        }

        /* تنسيق قائمة الأسباب (Checkboxes) */
        .checkbox-list-custom label {
            margin-right: 8px;
            font-size: 13px;
            color: #2d3748;
            font-weight: 500;
            cursor: pointer;
        }
        .checkbox-list-custom table td {
            padding-bottom: 8px;
        }

        .form-check-label {
            font-size: 13px;
            color: #2d3748;
            font-weight: 500;
        }

        /* الأزرار بجانب بعضها وفي المنتصف */
        .action-buttons-container {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        .btn-search-icon {
            background-color: #0A4174;
            color: #ffffff;
            border: none;
            border-radius: 10px;
            width: 38px;
            height: 38px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            flex-shrink: 0;
        }

        .btn-search-icon:hover {
            background-color: #001D39;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        .btn-search-icon i {
            font-size: 14px;
        }
        .btn-custom {
            background-color: #0A4174;
            color: #ffffff;
            font-weight: 600;
            font-size: 13px;
            padding: 12px 24px;
            border-radius: 12px;
            border: none;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            min-width: 100px;
        }

        .btn-custom:hover {
            background-color: #001D39;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        .btn-secondary-custom {
            background-color: #6EA2B3;
            color: #ffffff;
        }
        .btn-secondary-custom:hover {
            background-color: #49769F;
            color: #ffffff;
        }
        .btn-secondary-custom:disabled {
            background-color: #cbd5e0;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
    </style>

    <div class="manage-container" dir="ltr">
        <br />
        <h1 class="page-title" style="text-align: left;">Add Bonus Points</h1>

        <div class="output-message" style="text-align: left;">
            <asp:Label ID="lblOutPut" runat="server" ClientIDMode="Static"></asp:Label>
        </div>

        <div class="form-card">
            
            <div class="form-grid-layout">
                
                <!-- القسم الأيسر: الحقول واختيار المتدرب والأسباب -->
                <div class="form-column-left">
                    <asp:RequiredFieldValidator ID="rfvIntern" runat="server"
                            ControlToValidate="ddlIntern" InitialValue="0"
                            ErrorMessage="Please select an intern" ForeColor="#e53e3e" Display="Dynamic" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    <!-- Choose the intern -->
                    <div class="form-row-custom">

                        <div class="form-group-custom" style="flex: 2;">
                            <label class="form-label-custom">Choose the intern:</label>
                            <asp:DropDownList ID="ddlIntern" runat="server" CssClass="custom-select"></asp:DropDownList>
                            </div>
                        <div class="form-group-custom" style="flex: 1;">
                            <label class="form-label-custom">Enter intern ID:</label>
                            <div class="form-row-custom">
                            <asp:TextBox ID="txtInternId" runat="server" placeholder="optional" CssClass="custom-select"></asp:TextBox>
                               <asp:LinkButton ID="btnSearch" runat="server" 
                                    CssClass="btn-search-icon" 
                                    CausesValidation="false" 
                                    OnClick="btnSearch_Click" 
                                    title="Search">
                                    <i class="bi bi-search"></i>
                                </asp:LinkButton>
                                </div>
                        </div>
                        
                       
                        
                    </div>

                    <!-- Choose the reason for the bonus -->
                    <div class="form-group-custom">
                        <label class="form-label-custom">Choose the reason for the bonus:</label>
                        <asp:CheckBoxList ID="cblCriteria" runat="server" CssClass="checkbox-list-custom"></asp:CheckBoxList>
                    </div>

                    <!-- Enter other reason -->
                    <div class="form-row-custom">
                        <div class="form-group-custom" style="flex: 2;">
                            <label class="form-label-custom">Enter other reason:</label>
                            <asp:TextBox ID="txtOtherReason" runat="server" MaxLength="100" CssClass="custom-input" placeholder="Type custom reason..."></asp:TextBox>
                        </div>
                        <div class="form-group-custom" style="flex: 1;">
                            <label class="form-label-custom">Points:</label>
                            <asp:TextBox ID="txtOtherPoints" runat="server" placeholder="Points" CssClass="custom-input"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group-custom">
                        <asp:RangeValidator ID="rvOtherPoints" runat="server"
                            ControlToValidate="txtOtherPoints" Type="Integer"
                            MinimumValue="1" MaximumValue="100"
                            ErrorMessage="Points must be a whole number between 1 and 100" ForeColor="#e53e3e" Display="Dynamic" style="font-size: 11px; font-weight: 500;"></asp:RangeValidator>
                        
                    </div>
                </div>

                <!-- القسم الأيمن: حقل الملاحظات (Note) -->
                <div class="form-column-right">
                    <div class="form-group-custom" style="height: 100%;">
                        <label class="form-label-custom">Note: (The intern can see this note)</label>
                        <asp:TextBox ID="txtNote" runat="server" TextMode="MultiLine" Rows="12" MaxLength="255" CssClass="custom-input" style="resize: vertical; height: 100%; min-height: 220px;"></asp:TextBox>
                    </div>
                </div>

            </div>

            <!-- الأزرار بجانب بعضها في المنتصف -->
            <div class="action-buttons-container">
                <asp:Button ID="btnInsert" runat="server" Text=" Insert" OnClick="btnInsert_Click" ClientIDMode="Static" CssClass="btn-custom" />
                <asp:Button ID="btnSendEmail" runat="server" Text=" Send Email" Enabled="false" OnClick="btnSendEmail_Click" CausesValidation="false" ClientIDMode="Static" CssClass="btn-custom btn-secondary-custom" />
            </div>

        </div>
    </div>

    <!-- إضافة الأيقونات للأزرار برمجياً -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var btnIns = document.getElementById('<%= btnInsert.ClientID %>');
            if (btnIns) btnIns.innerHTML = '<i class="bi bi-plus-circle-fill"></i> Insert';

            var btnMail = document.getElementById('<%= btnSendEmail.ClientID %>');
            if (btnMail) btnMail.innerHTML = '<i class="bi bi-envelope-fill"></i> Send it to intern email';
        });
    </script>
</asp:Content>