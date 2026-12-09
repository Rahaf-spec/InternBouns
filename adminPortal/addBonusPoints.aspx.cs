
using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Web;
using System.Web.UI.WebControls;

namespace rahaf14124App.adminPortal
{
    public partial class addBonusPoints : System.Web.UI.Page
    {
        // أول ما تفتح الصفحة: يعبي قائمة المتدربين وقائمة الأسباب ويقفل زر الايميل
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                populateDdlIntern();
                populateCblCriteria();
                btnSendEmail.Enabled = false;
            }
        }

        // تجيب المتدربين من الداتابيس وتعبيهم في القائمة
        private void populateDdlIntern()
        {
            CRUD crud = new CRUD();
            DataTable dt = crud.getDT("select internId, fName + ' ' + lName as fullName from intern order by fName");

            ddlIntern.DataSource = dt;
            ddlIntern.DataTextField = "fullName";
            ddlIntern.DataValueField = "internId";
            ddlIntern.DataBind();
            ddlIntern.Items.Insert(0, new ListItem("-- select intern --", "0"));

        }

        // تجيب الأسباب مع نقاطها وتعبيها في الشيك بوكس، مثل: Answering a Question (+1)
        private void populateCblCriteria()
        {
            CRUD crud = new CRUD();
            string sql = "select bonusCriteriaId, criteriaName + ' (+' + cast(points as varchar(10)) + ')' as criteriaText " +
                         "from bonusCriteria order by points";
            DataTable dt = crud.getDT(sql);

            cblCriteria.DataSource = dt;
            cblCriteria.DataTextField = "criteriaText";
            cblCriteria.DataValueField = "bonusCriteriaId";
            cblCriteria.DataBind();
        }

        // تطلع رسالة فوق الصفحة: حمراء لو فيه خطأ، وخضراء لو العملية نجحت
        private void showMessage(string text, bool isError)
        {
            lblOutPut.Text = text;
            lblOutPut.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;
        }

        // تفضي الحقول وترجع القائمة لأول حالة
        private void clearForm()
        {
            ddlIntern.SelectedIndex = 0;
            txtOtherReason.Text = "";
            txtOtherPoints.Text = "";
            txtNote.Text = "";
            cblCriteria.ClearSelection();
            lblOutPut.Text = "";
        }

        // تتأكد إنك اخترتي متدرب، وسبب واحد على الأقل (من القائمة أو سبب آخر مع نقاطه)
        private bool isFormValid(out int otherPoints)
        {
            otherPoints = 0;
            List<string> missing = new List<string>();

            if (ddlIntern.SelectedValue == "0")
                missing.Add("intern");

            bool hasChecked = false;
            foreach (ListItem item in cblCriteria.Items)
            {
                if (item.Selected) { hasChecked = true; break; }
            }

            bool hasOther = (txtOtherReason.Text.Trim() != "" || txtOtherPoints.Text.Trim() != "");

            if (!hasChecked && !hasOther)
                missing.Add("a reason");

            if (missing.Count > 0)
            {
                showMessage("please choose: " + string.Join(", ", missing) + ".", true);
                return false;
            }

            if (hasOther)
            {
                if (txtOtherReason.Text.Trim() == "" || !int.TryParse(txtOtherPoints.Text.Trim(), out otherPoints) || otherPoints < 1 || otherPoints > 100)
                {
                    showMessage("please enter the other reason with its points (1 - 100).", true);
                    return false;
                }
            }
            return true;
        }
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            populateDdlIntern();
            String internId = txtInternId.Text.Trim();
            ListItem item = ddlIntern.Items.FindByValue(internId);
            if (item != null)
            {
                ddlIntern.ClearSelection();
                item.Selected = true;
                lblOutPut.Text = "";
            }
            else
            {
                showMessage("intern not found", true);
                return;
            }


        }
        // تضيف صف واحد في internBonus 
        private void insertBonusRow(int internId, object bonusCriteriaId, int points, string note)
        {
            CRUD crud = new CRUD();
            string sql = "insert into internBonus (internId, bonusCriteriaId, points, note) " +
                         "values (@internId, @bonusCriteriaId, @points, @note)";
            Dictionary<string, object> para = new Dictionary<string, object>();
            para.Add("@internId", internId);
            para.Add("@bonusCriteriaId", bonusCriteriaId);
            para.Add("@points", points);
            para.Add("@note", note == "" ? (object)DBNull.Value : note);
            crud.InsertUpdateDelete(sql, para);
        }

        // تجيب مجموع نقاط المتدرب من جدول internBonus
        private int getTotalPoints(int internId)
        {
            CRUD crud = new CRUD();
            Dictionary<string, object> para = new Dictionary<string, object>();
            para.Add("@internId", internId);
            DataTable dt = crud.getDTPassSqlDic(
                "select isnull(sum(points), 0) as total from internBonus where internId = @internId", para);
            return Convert.ToInt32(dt.Rows[0]["total"]);
        }

        // تعرض رسالة الخطأ
        private void showException(Exception ex)
        {
            showMessage("error: " + ex.Message, true);
        }

        // زر الاضافه
        protected void btnInsert_Click(object sender, EventArgs e)
        {
            int otherPoints;
            if (!isFormValid(out otherPoints))
                return;

            try
            {
                int internId = int.Parse(ddlIntern.SelectedValue);
                string note = txtNote.Text.Trim();
                string otherReason = txtOtherReason.Text.Trim();
                string reasonsText = "";
                int addedPoints = 0;

                // بيانات المتدرب (للايميل)
                CRUD crud = new CRUD();
                Dictionary<string, object> paraIntern = new Dictionary<string, object>();
                paraIntern.Add("@internId", internId);
                DataTable dtIntern = crud.getDTPassSqlDic(
                    "select fName, lName, email from intern where internId = @internId", paraIntern);

                if (dtIntern.Rows.Count == 0)
                {
                    showMessage("intern not found.", true);
                    return;
                }
                string internName = dtIntern.Rows[0]["fName"] + " " + dtIntern.Rows[0]["lName"];
                string internEmail = dtIntern.Rows[0]["email"].ToString();

                // 1) الأسباب اللي اخترتها من القائمة
                foreach (ListItem item in cblCriteria.Items)
                {
                    if (!item.Selected) continue;

                    int criteriaId = int.Parse(item.Value);
                    CRUD crudCriteria = new CRUD();
                    Dictionary<string, object> paraCriteria = new Dictionary<string, object>();
                    paraCriteria.Add("@bonusCriteriaId", criteriaId);
                    DataTable dtCriteria = crudCriteria.getDTPassSqlDic(
                        "select criteriaName, points from bonusCriteria where bonusCriteriaId = @bonusCriteriaId", paraCriteria);

                    if (dtCriteria.Rows.Count == 0) continue;

                    string criteriaName = dtCriteria.Rows[0]["criteriaName"].ToString();
                    int criteriaPoints = Convert.ToInt32(dtCriteria.Rows[0]["points"]);

                    insertBonusRow(internId, criteriaId, criteriaPoints, note);
                    reasonsText += "- " + criteriaName + " (+" + criteriaPoints + ")\n";
                    addedPoints += criteriaPoints;
                }

                // 2) السبب الآخر (تم تعديله ليحفظ المعيار دائماً في الجدول بدون ظهور كلمة Custom)
                if (otherReason != "")
                {
                    CRUD crudCheck = new CRUD();
                    Dictionary<string, object> paraCheck = new Dictionary<string, object>();
                    paraCheck.Add("@criteriaName", otherReason);
                    DataTable dtCheck = crudCheck.getDTPassSqlDic(
                        "select bonusCriteriaId from bonusCriteria where criteriaName = @criteriaName", paraCheck);

                    int newCriteriaId;
                    if (dtCheck.Rows.Count > 0)
                    {
                        newCriteriaId = Convert.ToInt32(dtCheck.Rows[0]["bonusCriteriaId"]);
                    }
                    else
                    {
                        CRUD crudNew = new CRUD();
                        Dictionary<string, object> paraNew = new Dictionary<string, object>();
                        paraNew.Add("@criteriaName", otherReason);
                        paraNew.Add("@points", otherPoints);
                        newCriteriaId = crudNew.InsertUpdateDeleteViaSqlDicRtnIdentity(
                            "insert into bonusCriteria (criteriaName, points) values (@criteriaName, @points); select scope_identity()", paraNew);
                    }

                    insertBonusRow(internId, newCriteriaId, otherPoints, note);
                    reasonsText += "- " + otherReason + " (+" + otherPoints + ")\n";
                    addedPoints += otherPoints;
                }

                int total = getTotalPoints(internId);

                // نخزن بيانات الايميل لين يضغط زر الارسال
                ViewState["internEmail"] = internEmail;

                // 1. تجهيز قسم الملاحظة إن وجدت
                string noteSection = "";
                if (!string.IsNullOrEmpty(note))
                {
                    noteSection = $@"
        <div style='background-color: #f0f4f8; border-right: 4px solid #0A4174; padding: 12px 16px; margin: 15px 0; border-radius: 6px; text-align: left;'>
            <span style='font-size: 13px; font-weight: bold; color: #49769F; display: block;'>Supervisor Note:</span>
            <span style='font-size: 14px; color: #333;'>{HttpUtility.HtmlEncode(note)}</span>
        </div>";
                }

                // 2. قراءة القالب من الملف الخارجي واستبدال الكلمات المحجوزة
                string templatePath = Server.MapPath("~/Templates/EmailTemplate.html");
                string html = File.ReadAllText(templatePath);

                html = html.Replace("{NAME}", HttpUtility.HtmlEncode(internName))
                           .Replace("{ADDED_POINTS}", addedPoints.ToString())
                           .Replace("{REASONS}", HttpUtility.HtmlEncode(reasonsText))
                           .Replace("{NOTE_SECTION}", noteSection)
                           .Replace("{TOTAL_POINTS}", total.ToString());

                // 3. تخزين الـ HTML المجهز في ViewState
                ViewState["emailBody"] = html;

                clearForm();
                populateCblCriteria();
                btnSendEmail.Enabled = true;
                showMessage("bonus added to " + internName + " (+" + addedPoints + " points, total " + total + ").", false);
            }
            catch (Exception ex)
            {
                showException(ex);
            }
        }

        // زر ارسال الايميل للمتدرب (يستخدم كلاس mailMgr حق الأستاذ)
        protected void btnSendEmail_Click(object sender, EventArgs e)
        {
            if (ViewState["internEmail"] == null)
            {
                showMessage("insert the bonus first.", true);
                return;
            }

            try
            {
                mailMgr mail = new mailMgr();
                mail.mySubject = "🎉 Congratulations! You have received bonus points!";
                mail.myIsBodyHtml = true; // تفعيل استقبال تصميم HTML

                string toEmail = ViewState["internEmail"].ToString();
                string emailBody = ViewState["emailBody"] != null ? ViewState["emailBody"].ToString() : "";

                string result = mail.sendEmailViaGmail2(toEmail, mail.myFrom, emailBody);

                if (result == "Email Send successfully")
                {
                    btnSendEmail.Enabled = false;
                    showMessage("email sent to " + toEmail + ".", false);
                }
                else
                {
                    string firstLine = result.Split(new[] { '\r', '\n' })[0];
                    showMessage("the bonus was saved, but the email could not be sent: " + firstLine, true);
                }
            }
            catch (Exception ex)
            {
                showMessage("the bonus was saved, but the email could not be sent: " + ex.Message, true);
            }
        }

    }//dont touch
}//dont touch