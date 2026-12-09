using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using ClosedXML.Excel;

namespace rahaf14124App.adminPortal
{
    public partial class manageInterns : System.Web.UI.Page
    {
        // أول ما تفتح الصفحة: يعبي قائمة الميجر ويخفي الجريد مايطلع الا بعد السيليكت
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                populateDdlMajor();
                populateDdlUni();
                gvInterns.Visible = false;
                pnlSelectPrompt.Visible = true;
            }
        }

        // تجيب الميجرات من الداتابيس وتعبيها في القائمة 
        private void populateDdlMajor()
        {
            CRUD crud = new CRUD();
            DataTable dt = crud.getDT("select majorId, majorName from major");

            ddlMajor.DataSource = dt;
            ddlMajor.DataTextField = "majorName";
            ddlMajor.DataValueField = "majorId";
            ddlMajor.DataBind();
            ddlMajor.Items.Insert(0, new ListItem("-- select major --", ""));
        }
        private void populateDdlUni()
        {
            CRUD crud = new CRUD();
            DataTable dt = crud.getDT("select universityId, university from university");

            ddlUni.DataSource = dt;
            ddlUni.DataTextField = "university";
            ddlUni.DataValueField = "universityId";
            ddlUni.DataBind();
            ddlUni.Items.Insert(0, new ListItem("-- select university --", ""));
        }

        //تجيب المتدربين من الفيو وتعرضهم في الجرد
        private void populateGvIntern()
        {
            CRUD crud = new CRUD();
            DataTable dt = crud.getDT("select * from v_intern");

            gvInterns.DataSource = dt;
            gvInterns.DataBind();
            gvInterns.Visible = true;
            pnlSelectPrompt.Visible = false;
        }

        // تطلع رسالة فوق الصفحة: حمراء لو فيه خطأ، وخضراء لو العملية نجحت
        private void showMessage(string text, bool isError)
        {
            lblOutPut.Text = text;
            lblOutPut.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;
        }

        // تفضي كل الحقول وترجع القائمة والراديو لأول حالة
        private void clearForm()
        {
            lblInternId.Text = "";
            pnlSelectedId.Visible = false;
            txtFName.Text = "";
            txtLName.Text = "";
            txtEmail.Text = "";
            ddlMajor.SelectedIndex = 0;
            ddlUni.SelectedIndex = 0;
            rblGender.ClearSelection();
        }

        // تتأكد إن كل الحقول معبّاة، ولو فيه شي ناقص تطلع رسالة بأسماء الحقول الناقصة
        private bool isFormValid()
        {
            List<string> missing = new List<string>();

            if (txtFName.Text.Trim() == "")
                missing.Add("first name");
            if (txtLName.Text.Trim() == "")
                missing.Add("last name");
            if (txtEmail.Text.Trim() == "")
                missing.Add("email");
            if (ddlMajor.SelectedValue == "")
                missing.Add("major");
            if (rblGender.SelectedValue == "")
                missing.Add("gender");
            if (ddlUni.SelectedValue == "")
                missing.Add("university");

            if (missing.Count > 0)
            {
                showMessage("please fill: " + string.Join(", ", missing) + ".", true);
                return false;
            }
            return true;
        }

        // تتأكد إنك ضغطت على رقم المتدرب من الجرد 
        private bool isInternIdSelected(out int internId)
        {
            if (!int.TryParse(lblInternId.Text, out internId))
            {
                showMessage("please click an intern id in the table first.", true);
                return false;
            }
            return true;
        }

        // تقرأ القيم المكتوبة في الحقول وتجمعها في قائمة، وتستخدمها عمليات الإضافة والتعديل
        private Dictionary<string, object> getInternPara()
        {
            Dictionary<string, object> para = new Dictionary<string, object>();
            para.Add("@fName", txtFName.Text.Trim());
            para.Add("@lName", txtLName.Text.Trim());
            para.Add("@email", txtEmail.Text.Trim());
            para.Add("@gender", rblGender.SelectedValue);
            para.Add("@majorId", int.Parse(ddlMajor.SelectedValue));
            para.Add("@universityId", int.Parse(ddlUni.SelectedValue));
            return para;
        }

        // تعرض رسالة الخطأ، وإذا كان السبب أن المتدرب له نقاط مسجلة تعرض رسالة واضحة تخبرك أنه لا يمكن حذفه
        private void showException(Exception ex)
        {
            SqlException sqlEx = ex as SqlException;
            if (sqlEx != null && sqlEx.Number == 547)
            {
                showMessage("this intern has bonus points records, so it can not be deleted.", true);
            }
            else
            {
                showMessage("error: " + ex.Message, true);
            }
        }

        // عند الضغط على رقم المتدرب في الجدول: تجلب بياناته من قاعدة البيانات وتعبّي بها كل الحقول
        protected void gvInterns_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "pickId")
            {
                try
                {
                    CRUD crud = new CRUD();
                    string sql = "select internId, fName, lName, email, gender, majorId, universityId " +
                                 "from intern where internId = @internId";
                    Dictionary<string, object> para = new Dictionary<string, object>();
                    para.Add("@internId", int.Parse(e.CommandArgument.ToString()));
                    DataTable dt = crud.getDTPassSqlDic(sql, para);

                    if (dt.Rows.Count > 0)
                    {
                        DataRow row = dt.Rows[0];
                        lblInternId.Text = row["internId"].ToString();
                        pnlSelectedId.Visible = true;

                        txtFName.Text = row["fName"].ToString();
                        txtLName.Text = row["lName"].ToString();
                        txtEmail.Text = row["email"].ToString();

                        ddlMajor.ClearSelection();
                        ListItem majorItem = ddlMajor.Items.FindByValue(row["majorId"].ToString());
                        if (majorItem != null)
                            majorItem.Selected = true;
                        ddlUni.ClearSelection();
                        ListItem uniItem = ddlUni.Items.FindByValue(row["universityId"].ToString());
                        if (uniItem != null)
                            uniItem.Selected = true;

                        rblGender.ClearSelection();
                        ListItem genderItem = rblGender.Items.FindByValue(row["gender"].ToString());
                        if (genderItem != null)
                            genderItem.Selected = true;

                        showMessage("intern " + lblInternId.Text + " is selected, you can update or delete it.", false);
                    }
                }
                catch (Exception ex)
                {
                    showException(ex);
                }
            }
        }

        //زر الاضافه
        protected void btnInsert_Click(object sender, EventArgs e)
        {
            if (!isFormValid())
                return;

            try
            {
                string email = txtEmail.Text.Trim();

                // 1. فحص هل الإيميل موجود مسبقاً بكائن CRUD مستقل
                CRUD crudCheck = new CRUD();
                string checkEmailSql = "select count(*) from dbo.intern where email = @email";
                Dictionary<string, object> checkPara = new Dictionary<string, object>
        {
            { "@email", email }
        };

                DataTable dtCheck = crudCheck.getDTPassSqlDic(checkEmailSql, checkPara);
                int count = (dtCheck != null && dtCheck.Rows.Count > 0) ? Convert.ToInt32(dtCheck.Rows[0][0]) : 0;

                if (count > 0)
                {
                    showMessage("المتدرب مسجل مسبقاً بهذا البريد الإلكتروني.", true);
                    return;
                }

                // 2. تنفيذ الإضافة بكائن CRUD مستقل تماماً
                CRUD crudInsert = new CRUD();
                string sql = "insert into dbo.intern (fName, lName, email, gender, majorId, universityId) " +
                             "values (@fName, @lName, @email, @gender, @majorId, @universityId)";

                int rows = crudInsert.InsertUpdateDelete(sql, getInternPara());

                if (rows > 0)
                {
                    clearForm();
                    populateGvIntern();
                    showMessage("Intern added successfully.", false);
                }
                else
                {
                    showMessage("Failed to add intern.", true);
                }
            }
            catch (Exception ex)
            {
                showException(ex);
            }
        }

        //زر التحديث
        protected void btnUpDate_Click(object sender, EventArgs e)
        {
            int internId;
      
            if (!isInternIdSelected(out internId) || !isFormValid())
                return;

            try
            {

                string newEmail = txtEmail.Text.Trim();


                string oldEmail = "";
                string getOldEmailSql = "select email from intern where internId = @internId";
                Dictionary<string, object> pOld = new Dictionary<string, object> { { "@internId", internId } };

                // إنشاء كائن CRUD جديد ومستقل لتجنب مشاكل فقدان الاتصال (Connection String)
                CRUD crudGetOld = new CRUD();
                DataTable dtOld = crudGetOld.getDTPassSqlDic(getOldEmailSql, pOld);
                if (dtOld != null && dtOld.Rows.Count > 0)
                {
                    oldEmail = dtOld.Rows[0]["email"].ToString().Trim();
                }


                if (!string.Equals(oldEmail, newEmail, StringComparison.OrdinalIgnoreCase))
                {

                    string checkDupSql = "select count(*) from intern where email = @email and internId <> @internId";
                    Dictionary<string, object> pDup = new Dictionary<string, object>
            {
                { "@email", newEmail },
                { "@internId", internId }
            };

                    CRUD crudCheck = new CRUD();
                    DataTable dtDup = crudCheck.getDTPassSqlDic(checkDupSql, pDup);


                    if (dtDup != null && Convert.ToInt32(dtDup.Rows[0][0]) > 0)
                    {
                        showMessage("The email is used by other intern", true);
                        return;
                    }
                }

                string mySql = @"update intern
                         set fName = @fName, lName = @lName, email = @email, 
                             gender = @gender, majorId = @majorId, universityId = @universityId
                         where internId = @internId";

                Dictionary<string, object> myPara = getInternPara();
                myPara.Add("@internId", internId);

                CRUD crudUpdate = new CRUD();
                int rtn = crudUpdate.InsertUpdateDelete(mySql, myPara);

 
                if (rtn >= 1)
                {

                    if (!string.Equals(oldEmail, newEmail, StringComparison.OrdinalIgnoreCase))
                    {
                        // التحقق مما إذا كان المتدرب قد قام بتفعيل حسابه مسبقاً في جدول aspnet_Users
                        string checkUserSql = "select UserId from dbo.aspnet_Users where LoweredUserName = @oldEmail";
                        Dictionary<string, object> pUser = new Dictionary<string, object>
                {
                    { "@oldEmail", oldEmail.ToLower() }
                };

                        CRUD crudCheckUser = new CRUD();
                        DataTable dtUser = crudCheckUser.getDTPassSqlDic(checkUserSql, pUser);

                        // إذا وُجد حساب للمتدرب في نظام تسجيل الدخول، نقوم بتحديث اسم المستخدم والبريد
                        if (dtUser != null && dtUser.Rows.Count > 0)
                        {
                            // تحديث اسم المستخدم في aspnet_Users والبريد في aspnet_Membership بالتزامن
                            string updateMembershipSql = @"
                        update dbo.aspnet_Users 
                        set UserName = @newEmail, 
                            LoweredUserName = @loweredNewEmail 
                        where LoweredUserName = @oldEmail;

                        update dbo.aspnet_Membership 
                        set Email = @newEmail, 
                            LoweredEmail = @loweredNewEmail 
                        where LoweredEmail = @oldEmail;";

                            Dictionary<string, object> pMemUpdate = new Dictionary<string, object>
                    {
                        { "@newEmail", newEmail },
                        { "@loweredNewEmail", newEmail.ToLower() },
                        { "@oldEmail", oldEmail.ToLower() }
                    };

                            CRUD crudUpdateUser = new CRUD();
                            crudUpdateUser.InsertUpdateDelete(updateMembershipSql, pMemUpdate);
                        }
                    }

                    showMessage("intern updated successfully.", false);
                }
                else
                {

                    showMessage("update failed.", true);
                }


                clearForm();

                if (gvInterns.Visible)
                    populateGvIntern();
            }
            catch (Exception ex)
            {

                showException(ex);
            }
        }

        //زر الحذف
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            int internId;
            if (!isInternIdSelected(out internId))
                return;

            try
            {
                CRUD myCrud = new CRUD();
                string mySql = "delete from intern where internId = @internId";
                Dictionary<string, object> myPara = new Dictionary<string, object>();
                myPara.Add("@internId", internId);
                int rtn = myCrud.InsertUpdateDelete(mySql, myPara);

                if (rtn >= 1)
                    showMessage("intern deleted.", false);
                else
                    showMessage("delete failed.", true);

                clearForm();
                if (gvInterns.Visible)
                    populateGvIntern();
            }
            catch (Exception ex)
            {
                showException(ex);
            }
        }

        //زر العرض
        protected void btnSelect_Click(object sender, EventArgs e)
        {
            clearForm();
            populateGvIntern();
            showMessage("all interns are shown.", false);
        }

        // زر البحث برقم المتدرب
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchId = txtSearchId.Text.Trim();
            if (string.IsNullOrEmpty(searchId))
                return;

            try
            {
                CRUD crud = new CRUD();
                string sql = "select * from v_intern where internId = @internId";
                Dictionary<string, object> para = new Dictionary<string, object>();
                para.Add("@internId", int.Parse(searchId));
                DataTable dt = crud.getDTPassSqlDic(sql, para);

                gvInterns.DataSource = dt;
                gvInterns.DataBind();
                gvInterns.Visible = true;
                pnlSelectPrompt.Visible = false;

                if (dt.Rows.Count == 0)
                {
                    showMessage("no intern found with ID: " + searchId, true);
                }
                else
                {
                    showMessage("intern found.", false);
                }
            }
            catch (Exception ex)
            {
                showException(ex);
            }
        }

        // زر إعادة ضبط البحث وعرض الجميع
        protected void btnResetSearch_Click(object sender, EventArgs e)
        {
            txtSearchId.Text = "";
            btnSelect_Click(sender, e);
        }
        protected void btnUploadExcel_Click(object sender, EventArgs e)
        {
            // 1. التحقق من وجود ملف مرفوع
            if (!fuExcel.HasFile)
            {
                showUploadStatus("Please choose an Excel file first.", false);
                return;
            }

            // 2. التحقق من امتداد الملف (.xlsx)
            string fileExtension = Path.GetExtension(fuExcel.FileName).ToLower();
            if (fileExtension != ".xlsx")
            {
                showUploadStatus("Only Excel files (.xlsx) are allowed.", false);
                return;
            }

            // مسار مجلد Uploads واسم ملف فريد مؤقت
            string uploadsFolder = Server.MapPath("~/Uploads");
            if (!Directory.Exists(uploadsFolder))
            {
                Directory.CreateDirectory(uploadsFolder);
            }

            string tempFileName = Guid.NewGuid().ToString() + "_" + fuExcel.FileName;
            string tempFilePath = Path.Combine(uploadsFolder, tempFileName);

            try
            {
                // حفظ الملف مؤقتاً
                fuExcel.SaveAs(tempFilePath);


                CRUD uniCrud = new CRUD();
                string uniSql = "select universityid, university from dbo.university";
                DataTable dtUni = uniCrud.getDT(uniSql);
                Dictionary<string, int> dictUniversities = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
                foreach (DataRow row in dtUni.Rows)
                {
                    string uniName = row["university"].ToString().Trim();
                    if (!dictUniversities.ContainsKey(uniName))
                    {
                        dictUniversities.Add(uniName, Convert.ToInt32(row["universityid"]));
                    }
                }

                // 4. جلب التخصصات وتخزينها في Dictionary
 
                CRUD majorCrud = new CRUD();
                string majorSql = "select majorid, majorname from dbo.major";
                DataTable dtMajor = majorCrud.getDT(majorSql);
                Dictionary<string, int> dictMajors = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);
                foreach (DataRow row in dtMajor.Rows)
                {
                    string majorName = row["majorname"].ToString().Trim();
                    if (!dictMajors.ContainsKey(majorName))
                    {
                        dictMajors.Add(majorName, Convert.ToInt32(row["majorid"]));
                    }
                }

                // 5. فتح ملف الإكسل وقراءة البيانات
                int successCount = 0;
                int skippedCount = 0;
                List<string> errorMessages = new List<string>();

                using (XLWorkbook workbook = new XLWorkbook(tempFilePath))
                {
                    IXLWorksheet worksheet = workbook.Worksheet(1); // الورقة الأولى
                    var rows = worksheet.RangeUsed().RowsUsed();

                    bool isFirstRow = true;

                    foreach (var row in rows)
                    {
                        // تخطي صف العناوين الرئيسي (Header)
                        if (isFirstRow)
                        {
                            isFirstRow = false;
                            continue;
                        }

                        int rowNumber = row.RowNumber();

                        // قراءة الحقول بحسب ترتيب الأعمدة (A إلى F)
                        string fName = row.Cell(1).GetString().Trim();
                        string lName = row.Cell(2).GetString().Trim();
                        string uniText = row.Cell(3).GetString().Trim();
                        string majorText = row.Cell(4).GetString().Trim();
                        string email = row.Cell(5).GetString().Trim();
                        string gender = row.Cell(6).GetString().Trim();

                        // التحقق من الحقول الأساسية
                        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(fName))
                        {
                            skippedCount++;
                            continue; // سطر فارغ أو غير مكتمل
                        }

                        // التحقق هل البريد مسجل مسبقاً في قاعدة البيانات
                        CRUD checkEmailCrud = new CRUD();
                        string checkEmailSql = "select 1 from dbo.intern where email = '" + email.Replace("'", "''") + "'";
                        DataTable dtEmail = checkEmailCrud.getDT(checkEmailSql);
                        int emailExists = (dtEmail != null && dtEmail.Rows.Count > 0) ? 1 : 0;

                        if (emailExists > 0)
                        {
                            errorMessages.Add($"Row {rowNumber}: Email ({email}) already exists.");
                            skippedCount++;
                            continue;
                        }

                        // استخراج معرف الجامعة
                        int universityId = 0;
                        if (!dictUniversities.TryGetValue(uniText, out universityId))
                        {
                            errorMessages.Add($"Row {rowNumber}: University '{uniText}' not found.");
                            skippedCount++;
                            continue;
                        }

                        // استخراج معرف التخصص
                        int majorId = 0;
                        if (!dictMajors.TryGetValue(majorText, out majorId))
                        {
                            errorMessages.Add($"Row {rowNumber}: Major '{majorText}' not found.");
                            skippedCount++;
                            continue;
                        }

                        // ضبط الجنس لقيمة صحيحة افتراضية
                        if (!gender.Equals("Male", StringComparison.OrdinalIgnoreCase) &&
                            !gender.Equals("Female", StringComparison.OrdinalIgnoreCase))
                        {
                            gender = "Female";
                        }

                        // 6. الإدخال في جدول intern 
                        CRUD insertCrud = new CRUD();
                        string insertSql = "insert into dbo.intern (universityid, majorid, fname, lname, email, gender) " +
                                          "values (@universityid, @majorid, @fname, @lname, @email, @gender)";

                        Dictionary<string, object> parameters = new Dictionary<string, object>
                {
                    { "@universityid", universityId },
                    { "@majorid", majorId },
                    { "@fname", fName },
                    { "@lname", lName },
                    { "@email", email },
                    { "@gender", gender }
                };

                        int rtn = insertCrud.InsertUpdateDelete(insertSql, parameters);
                        if (rtn > 0)
                        {
                            successCount++;
                        }
                    }
                }

                // 7. صياغة رسالة النتيجة النهائية
                string resultMsg = $"Processed successfully: {successCount} intern(s) added.";
                if (skippedCount > 0)
                {
                    resultMsg += $" | Skipped: {skippedCount}.";
                }
                if (errorMessages.Count > 0)
                {
                    resultMsg += "<br/>" + string.Join("<br/>", errorMessages.Take(4)); // عرض أول 4 أخطاء كحد أقصى لتفادي طول الرسالة
                }

                showUploadStatus(resultMsg, successCount > 0);

                // إعادة تنشيط جدول المتدربين لتظهر السجلات الجديدة مباشرة
                populateGvIntern();
            }
            catch (Exception ex)
            {
                showUploadStatus("Error processing Excel file: " + ex.Message, false);
            }
            finally
            {
                // 8. حذف الملف المؤقت بعد انتهاء المعالجة للحفاظ على مساحة التخزين
                if (File.Exists(tempFilePath))
                {
                    try { File.Delete(tempFilePath); } catch { }
                }
            }
        }

        // دالة مساعدة لتنسيق رسالة الحالة داخل النافذة المنبثقة
        private void showUploadStatus(string message, bool isSuccess)
        {
            // 1. عرض الرسالة داخل النافذة المنبثقة
            lblUploadStatus.Visible = true;
            lblUploadStatus.Text = message;
            if (isSuccess)
            {
                lblUploadStatus.CssClass = "d-block p-2 mt-2 rounded fw-bold text-center alert alert-success";
                lblUploadStatus.Style["color"] = "#0f5132";
                lblUploadStatus.Style["background-color"] = "#d1e7dd";
                lblUploadStatus.Style["border"] = "1px solid #badbcc";
            }
            else
            {
                lblUploadStatus.CssClass = "d-block p-2 mt-2 rounded fw-bold text-center alert alert-danger";
                lblUploadStatus.Style["color"] = "#842029";
                lblUploadStatus.Style["background-color"] = "#f8d7da";
                lblUploadStatus.Style["border"] = "1px solid #f5c2c7";
            }

            // 2. عرض نفس الرسالة في أعلى الصفحة الرئيسية لضمان رؤيتها
            showMessage(message, !isSuccess);

            // 3. إعادة فتح النافذة المنبثقة بعد الـ PostBack لترى النتيجة بداخلها
            ScriptManager.RegisterStartupScript(this, this.GetType(), "PopModal", "var m = new bootstrap.Modal(document.getElementById('importModal')); m.show();", true);
        }
    }
}