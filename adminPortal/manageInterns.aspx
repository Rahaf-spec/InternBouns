<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="manageInterns.aspx.cs" Inherits="rahaf14124App.adminPortal.manageInterns" EnableEventValidation="false" ValidateRequest="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- استدعاء خط Plus Jakarta Sans -->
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

        /* شريط البحث المخصص أعلى الجدول */
        .table-toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 14px;
            gap: 12px;
        }

        .search-box-wrapper {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .btn-search-icon {
            background-color: #0A4174;
            color: #ffffff;
            border: none;
            border-radius: 10px;
            width: 36px;
            height: 36px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s ease;
            flex-shrink: 0;
            text-decoration: none;
        }

        .btn-search-icon:hover {
            background-color: #001D39;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        /* زر الاستيراد السريع في شريط الأدوات */
        .btn-import-toolbar {
            background-color: transparent;
            color: #0A4174;
            border: 1.5px solid #0A4174;
            font-weight: 600;
            font-size: 13px;
            padding: 7px 15px;
            border-radius: 10px;
            transition: all 0.2s ease;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
        }

        .btn-import-toolbar:hover {
            background-color: #0A4174;
            color: #ffffff;
            box-shadow: 0 4px 10px rgba(10, 65, 116, 0.15);
        }

        /* بطاقة معرف المتدرب المختار */
        .selected-id-badge {
            background-color: #eef5fa;
            border: 1px dashed #bdd8e9;
            border-radius: 10px;
            padding: 8px 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 5px;
        }

        .selected-id-badge .badge-title {
            font-size: 12px;
            font-weight: 600;
            color: #49769F;
        }

        .selected-id-badge .badge-value {
            font-size: 14px;
            font-weight: 800;
            color: #0A4174;
        }

        /* كرت نموذج الإدخال (يمين) */
        .form-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 22px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .form-group-custom {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .form-label-custom {
            font-weight: 600;
            font-size: 12.5px;
            color: #49769F;
        }

        .custom-input, .custom-select {
            border: 1.5px solid #bdd8e9;
            border-radius: 10px;
            padding: 7px 11px;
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

        .radio-group label {
            margin-left: 12px;
            margin-right: 5px;
            font-size: 13px;
            color: #2d3748;
            font-weight: 500;
        }

        /* شبكة الأزرار */
        .action-buttons-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 8px;
            margin-top: 10px;
        }

        .btn-custom {
            background-color: #0A4174;
            color: #ffffff;
            font-weight: 600;
            font-size: 13px;
            padding: 9px 0;
            border-radius: 10px;
            border: none;
            transition: all 0.2s ease;
            cursor: pointer;
            text-align: center;
        }

        .btn-custom:hover {
            background-color: #001D39;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(0, 29, 57, 0.15);
            color: #ffffff;
        }

        /* كرت الجدول الجانبي (يسار) */
        .table-card {
            background: #ffffff;
            border-radius: 20px;
            border: 1px solid #eef5fa;
            box-shadow: 0 4px 20px rgba(0, 29, 57, 0.04);
            overflow: hidden;
            width: 100%;
        }

        .custom-table-scroll {
            max-height: 500px;
            overflow-y: auto;
            overflow-x: auto;
            border-radius: 18px;
        }

        .custom-grid {
            width: 100%;
            margin-bottom: 0;
            border-collapse: separate;
            border-spacing: 0;
        }

        .custom-grid th {
            background-color: #f7fafc !important;
            color: #49769F;
            font-weight: 700;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 12px 14px;
            border-bottom: 1.5px solid #eef5fa;
            position: sticky;
            top: 0;
            z-index: 2;
        }

        .custom-grid td {
            padding: 11px 14px;
            font-size: 13px;
            color: #2d3748;
            border-bottom: 1px solid #f0f4f8;
            vertical-align: middle;
        }

        .custom-grid tr:last-child td {
            border-bottom: none;
        }

        .custom-grid tr:hover td {
            background-color: #f8fbfe;
        }

        .custom-grid a {
            color: #0A4174;
            font-weight: 600;
            text-decoration: none;
        }
        .custom-grid a:hover {
            color: #001D39;
            text-decoration: underline;
        }

        .custom-table-scroll::-webkit-scrollbar {
            width: 6px;
            height: 10px;
        }
        .custom-table-scroll::-webkit-scrollbar-track {
            background: #f1f6fa;
            border-radius: 10px;
        }
        .custom-table-scroll::-webkit-scrollbar-thumb {
            background: #6EA2B3;
            border-radius: 10px;
        }
        .custom-table-scroll::-webkit-scrollbar-thumb:hover {
            background: #0A4174;
        }

        .btn-select-center {
            background-color: #0A4174;
            color: #ffffff;
            font-weight: 700;
            font-size: 15px;
            padding: 12px 32px;
            border-radius: 12px;
            border: none;
            cursor: pointer;
            box-shadow: 0 4px 14px rgba(10, 65, 116, 0.2);
            transition: all 0.25s ease;
        }

        .btn-select-center:hover {
            background-color: #001D39;
            transform: translateY(-2px);
            box-shadow: 0 6px 18px rgba(0, 29, 57, 0.25);
        }

        /*********************************/
 /* طبقة التغطية الخاصة بالنافذة المنبثقة */
.modal-overlay-loader {
    display: none;
    position: absolute;
    inset: 0;
    background: rgba(255, 255, 255, 0.85);
    z-index: 1050;
    border-radius: 20px; /* نفس انحناء حواف الـ modal */
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 12px;
}

.modal-overlay-loader.active {
    display: flex;
}

.loader-spinner {
    width: 42px;
    height: 42px;
    border: 4px solid #eef5fa;
    border-top-color: #0A4174;
    border-radius: 50%;
    animation: spin 0.8s linear infinite;
}

.loader-text {
    font-size: 13.5px;
    font-weight: 600;
    color: #0A4174;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}
    </style>

    <div class="manage-container" dir="ltr">
        <h1 class="page-title" style="text-align: left;">Manage Interns</h1>

        <div class="output-message" style="text-align: left;">
            <asp:Label ID="lblOutPut" runat="server" ClientIDMode="Static"></asp:Label>
        </div>

        <!-- تقسيم الشاشة: الجدول يسار بمساحة كاملة والفورم يمين -->
        <div style="display: flex; gap: 24px; align-items: flex-start; width: 100%;">

            <!-- 1. القسم الأيسر: جدول المتدربين + شريط البحث أعلاه -->
            <div style="flex: 1; min-width: 0;">
                
                <!-- شريط البحث السريع بالـ ID وزر إعادة العرض الكامل + زر الاستيراد من إكسل -->
                <div class="table-toolbar">
                    <div class="search-box-wrapper">
                        <asp:TextBox ID="txtSearchId" runat="server" CssClass="custom-input" placeholder="Search by Intern ID..." style="width: 190px; height: 36px;"></asp:TextBox>
                        <asp:LinkButton ID="btnSearch" runat="server" CssClass="btn-search-icon" CausesValidation="false" OnClick="btnSearch_Click" title="Search">
                            <i class="bi bi-search"></i>
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnResetSearch" runat="server" CssClass="btn-search-icon" CausesValidation="false" OnClick="btnResetSearch_Click" title="Reset / View All" style="background-color: #49769F;">
                            <i class="bi bi-arrow-counterclockwise"></i>
                        </asp:LinkButton>
                    </div>

                    <!-- زر فتح نافذة الاستيراد الجماعي من إكسل -->
                    <div>
                        <button type="button" class="btn-import-toolbar" 
                            data-bs-toggle="modal" data-bs-target="#importModal"
                            data-toggle="modal" data-target="#importModal">
                            <i class="bi bi-file-earmark-excel"></i> Import from Excel
                        </button>
                    </div>
                </div>

                <asp:Panel ID="pnlSelectPrompt" runat="server" CssClass="empty-state-box text-center py-5">
                    <div class="mb-3">
                        <i class="bi bi-people-fill" style="font-size: 55px; color: #0A4174;"></i>
                    </div>
                    <h4 style="color: #001D39; font-weight: 700;">Interns Directory</h4>
                    <p style="color: #49769F; font-size: 14px; margin-bottom: 20px;">
                        Click below to view and select interns from the database.
                    </p>
                    <asp:Button ID="btnSelectCenter" runat="server" Text="View All Interns" 
                        CssClass="btn-select-center" OnClick="btnSelect_Click" CausesValidation="false" />
                </asp:Panel>
                
                <div class="table-card">
                    <div class="custom-table-scroll">
                        <asp:GridView ID="gvInterns" runat="server" AutoGenerateColumns="false" CssClass="custom-grid" GridLines="None"
                            DataKeyNames="internId" OnRowCommand="gvInterns_RowCommand">
                            <Columns>
                                <asp:TemplateField HeaderText="ID">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lbtnInternId" runat="server"
                                            Text='<%# Eval("internId") %>'
                                            CommandName="pickId"
                                            CommandArgument='<%# Eval("internId") %>'
                                            CausesValidation="false"></asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="fName" HeaderText="First Name" />
                                <asp:BoundField DataField="lName" HeaderText="Last Name" />
                                <asp:BoundField DataField="email" HeaderText="Email" />
                                <asp:BoundField DataField="gender" HeaderText="Gender" />
                                <asp:BoundField DataField="majorName" HeaderText="Major" />
                                <asp:BoundField DataField="university" HeaderText="University" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>

            <!-- 2. القسم الأيمن: نموذج الإدخال -->
            <div style="width: 290px; flex-shrink: 0;">
                <div class="form-card">
                    
                    <!-- حقل معرف المتدرب: يظهر فقط عند اختيار متدرب كـ Badge أنيق -->
                    <asp:Panel ID="pnlSelectedId" runat="server" Visible="false" CssClass="selected-id-badge">
                        <span class="badge-title"><i class="bi bi-person-badge me-1"></i> Selected ID:</span>
                        <asp:Label ID="lblInternId" runat="server" CssClass="badge-value"></asp:Label>
                    </asp:Panel>

                    <div class="form-group-custom">
                        <label class="form-label-custom">First Name:</label>
                        <asp:TextBox ID="txtFName" runat="server" CssClass="custom-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFName" runat="server" ControlToValidate="txtFName"
                            ErrorMessage="First name is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Last Name:</label>
                        <asp:TextBox ID="txtLName" runat="server" CssClass="custom-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLName" runat="server" ControlToValidate="txtLName"
                            ErrorMessage="Last name is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Intern Email:</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="custom-input"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Major:</label>
                        <asp:DropDownList ID="ddlMajor" runat="server" CssClass="custom-select">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvMajor" runat="server" ControlToValidate="ddlMajor"
                            InitialValue="" ErrorMessage="Major is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">University:</label>
                        <asp:DropDownList ID="ddlUni" runat="server" CssClass="custom-select">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="ddlUni"
                            InitialValue="" ErrorMessage="University is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-custom">
                        <label class="form-label-custom">Gender:</label>
                        <div class="radio-group">
                            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                                <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                            </asp:RadioButtonList>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="rblGender"
                            ErrorMessage="Gender is required" ForeColor="#e53e3e" Display="Dynamic" ValidationGroup="vgInsert" style="font-size: 11px; font-weight: 500;"></asp:RequiredFieldValidator>
                    </div>

                    <!-- الأزرار الثلاثة -->
                    <div class="action-buttons-grid">
                        <asp:Button ID="btnInsert" runat="server" Text="Insert" OnClick="btnInsert_Click" ValidationGroup="vgInsert" ClientIDMode="Static" CssClass="btn-custom" />
                        <asp:Button ID="btnUpDate" runat="server" Text="Update" OnClick="btnUpDate_Click" CssClass="btn-custom" />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click"
                            OnClientClick="return confirm('Are you sure you want to delete this intern?');" CssClass="btn-custom" />
                    </div>

                </div>
            </div>

        </div>

    </div>

    <!-- ======================================================== -->
    <!-- نافذة الرفع الجماعي للطلاب (Bulk Import Modal) بتنسيق الصفحة -->
    <!-- ======================================================== -->
    <div class="modal fade" id="importModal" tabindex="-1" aria-labelledby="importModalLabel" aria-hidden="true" dir="ltr">
    <div class="modal-dialog modal-dialog-centered">
        <!-- أضفنا position-relative هنا -->
        <div class="modal-content position-relative" style="border-radius: 20px; border: 1px solid #eef5fa; box-shadow: 0 10px 30px rgba(0, 29, 57, 0.08); font-family: 'Segoe UI', sans-serif;">
            
            <!-- طبقة التحميل (السبينر في منتصف النافذة) -->
            <div id="modalSpinner" class="modal-overlay-loader">
                <div class="loader-spinner"></div>
                <div class="loader-text">Uploading & Processing...</div>
            </div>

            <!-- رأس النافذة المنبثقة -->
            <div class="modal-header" style="border-bottom: 1.5px solid #f0f4f8; padding: 20px 24px;">
                <div class="d-flex align-items-center gap-2">
                    <span style="background-color: #eef5fa; color: #0A4174; width: 30px; height: 30px; border-radius: 8px; display: inline-flex; align-items: center; justify-content: center;">
                        <i class="bi bi-file-earmark-arrow-up" style="font-size: 14px;"></i>
                    </span>
                    <h5 class="modal-title mb-0" id="importModalLabel" style="color: var(--navy-dark); font-weight: 700; font-size: 16px;">
                        Bulk Import Interns
                    </h5>
                </div>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- جسم النافذة المنبثقة -->
            <div class="modal-body" style="padding: 24px;">
                <div class="d-flex justify-content-between align-items-center mb-4 p-3" 
                     style="background-color: #f8fafc; border: 1.5px dashed #bdd8e9; border-radius: 12px;">
                    <div>
                        <div style="font-weight: 700; font-size: 13px; color: var(--navy-dark);">
                            <i class="bi bi-info-circle me-1" style="color: var(--navy-primary);"></i> Standard Excel Template
                        </div>
                        <div style="color: #718096; font-size: 11.5px; margin-top: 2px;">Download the pre-structured Excel template (.xlsx).</div>
                    </div>
                    <a href='<%= ResolveUrl("~/Templates/InternsTemplate.xlsx") %>' class="btn-import-toolbar" style="padding: 6px 14px; font-size: 12px;" download>
                        <i class="bi bi-download"></i> Template
                    </a>
                </div>

                <div class="form-group-custom mb-3">
                    <label class="form-label-custom">Upload Completed Excel File (.xlsx):</label>
                    <asp:FileUpload ID="fuExcel" runat="server" CssClass="custom-input" accept=".xlsx" />
                    <span style="color: #718096; font-size: 11.5px; margin-top: 4px; display: block;">
                        <i class="bi bi-check2-circle me-1"></i> Make sure university and major names match database records.
                    </span>
                </div>

                <asp:Label ID="lblUploadStatus" runat="server" Visible="false" CssClass="d-block p-2 mt-2 rounded fw-bold text-center" style="font-size: 13px;"></asp:Label>
            </div>

            <!-- ذيل النافذة المنبثقة -->
            <div class="modal-footer" style="border-top: 1.5px solid #f0f4f8; padding: 16px 24px; gap: 10px;">
                <button type="button" class="btn-import-toolbar" data-bs-dismiss="modal" style="border-color: #cbd5e1; color: #64748b;">
                    Cancel
                </button>
                <asp:Button ID="btnUploadExcel" runat="server" Text="Upload & Process" 
                    CssClass="btn-custom" style="padding: 7px 18px;" 
                    OnClick="btnUploadExcel_Click" 
                    CausesValidation="false" 
                    OnClientClick="return startDownloadLoading(this, 'modalSpinner');" />
            </div>

        </div>
    </div>
</div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script type="text/javascript">
        var DELAY_MS = 2500;   // how long the spinner is shown before the request is sent

        function startDownloadLoading(btn, spinnerId) {
            var spinner = document.getElementById(spinnerId);
            if (spinner) spinner.classList.add('active');   // show the spinner
            btn.disabled = true;                            // block double clicks

            setTimeout(function () {
                __doPostBack(btn.name, '');                 // send the request, like a real click

                setTimeout(function () {
                    if (spinner) spinner.classList.remove('active');   // hide the spinner
                    btn.disabled = false;                              // enable the button again
                }, 2000);
            }, DELAY_MS);

            return false;
        }

    </script>
</asp:Content>