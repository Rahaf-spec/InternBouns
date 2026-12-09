using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using rahaf14124App.App_Code;

namespace rahaf14124App.internPortal
{
    public partial class survey : System.Web.UI.Page
    {
        protected override void InitializeCulture()
        {
            string lang = Session["internLang"] != null ? Session["internLang"].ToString() : "en";
            System.Threading.Thread.CurrentThread.CurrentUICulture = new System.Globalization.CultureInfo(lang);
            System.Threading.Thread.CurrentThread.CurrentCulture = new System.Globalization.CultureInfo(lang);
            base.InitializeCulture();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (Session["internLang"] == null)
                {
                    Session["internLang"] = "en";
                }

                string currentLang = Session["internLang"].ToString();
                btnSwichLang.Text = (currentLang == "en") ? "العربية" : "English";

                populateSurveyNumbers();
            }

            // إعادة بناء الأسئلة والتحقق من حالة العرض في كل دورة حياة للصفحة
            populateSurveyQuestions();
        }

        private void populateSurveyNumbers()
        {
            string currentLang = Session["internLang"] != null ? Session["internLang"].ToString() : "ar";
            string questionCol = (currentLang == "ar") ? "surveyTitleAr" : "surveyTitleEn";
            CRUD myCrud = new CRUD();
            string sql = "select internSurveyId, " + questionCol + " as surveyTitel from internSurvey where isActive = 1 order by internSurveyId asc";
            DataTable dt = myCrud.getDT(sql);

            ddlSurveyNumber.DataSource = dt;
            ddlSurveyNumber.DataTextField = "surveyTitel";
            ddlSurveyNumber.DataValueField = "internSurveyId";
            ddlSurveyNumber.DataBind();
            ddlSurveyNumber.Items.Insert(0, new ListItem("-- select survey --", "0"));

            if (Session["selectedSurveyId"] != null && ddlSurveyNumber.Items.FindByValue(Session["selectedSurveyId"].ToString()) != null)
            {
                ddlSurveyNumber.SelectedValue = Session["selectedSurveyId"].ToString();
            }
        }

        protected void ddlSurveyNumber_SelectedIndexChanged(object sender, EventArgs e)
        {
            Session["selectedSurveyId"] = ddlSurveyNumber.SelectedValue;
            lblMsg.Visible = false;
            populateSurveyQuestions();
        }


        protected bool checkSubmitted(int surveyId)
        {
            int internId = getId(User.Identity.Name);
            CRUD mycrud = new CRUD();

            string mysql = $"select 1 from internSurveyResponse where internId = '{internId}' and internSurveyId = {surveyId}";
            SqlDataReader dr = mycrud.getDrPassSql(mysql);

            if (dr != null && dr.HasRows)
            {
                dr.Close();
                return true;
            }

            if (dr != null)
            {
                dr.Close();
            }

            return false;
        }

        protected void populateSurveyQuestions()
        {
            phSurveyQuestions.Controls.Clear();

            // 1. إذا لم يختر استبياناً بعد (القيمة 0 أو لم يتم التحديد)
            if (ddlSurveyNumber.SelectedValue == "0" || string.IsNullOrEmpty(ddlSurveyNumber.SelectedValue))
            {
                lblOutput.Visible = false;
                btnSubmitSurvey.Visible = false;
                return;
            }

            int selectedSurveyId = Convert.ToInt32(ddlSurveyNumber.SelectedValue);

            // 2. إذا تم تسليم الاستبيان مسبقاً
            if (checkSubmitted(selectedSurveyId))
            {
                lblOutput.Visible = true;
                btnSubmitSurvey.Visible = false;
                return;
            }

            // 3. إذا لم يسلّم الاستبيان بعد
            lblOutput.Visible = false;
            btnSubmitSurvey.Visible = true;
            btnSubmitSurvey.Enabled = true;

            CRUD myCrud = new CRUD();
            string currentLang = Session["internLang"] != null ? Session["internLang"].ToString() : "ar";
            string questionCol = (currentLang == "ar") ? "questionTextAr" : "questionTextEn";
            string optionCol = (currentLang == "ar") ? "optionTextAr" : "optionTextEn";

            string questionsSql = "select internQuestionId, " + questionCol + " as questionText, questionType " +
                                  "from internQuestion " +
                                  "where internSurveyId = " + selectedSurveyId + " order by displayOrder asc";

            DataTable questionsTable = myCrud.getDT(questionsSql);

            if (questionsTable == null || questionsTable.Rows.Count == 0)
            {
                btnSubmitSurvey.Visible = false;
                return;
            }

            int questionCounter = 1;

            foreach (DataRow questionRow in questionsTable.Rows)
            {
                int questionId = Convert.ToInt32(questionRow["internQuestionId"]);
                string questionText = questionRow["questionText"].ToString();
                string questionType = questionRow["questionType"].ToString().ToLower();

                Panel pnlCard = new Panel();
                pnlCard.CssClass = "card p-3 mb-3 shadow-sm border-0";

                Literal litTitle = new Literal();
                litTitle.Text = "<h6 class='fw-bold mb-3'>" + questionCounter + ". " + HttpUtility.HtmlEncode(questionText) + "</h6>";
                pnlCard.Controls.Add(litTitle);

                switch (questionType)
                {
                    case "singlechoice":
                        RadioButtonList optionsList = new RadioButtonList();
                        optionsList.ID = "rbl_" + questionId;
                        optionsList.CssClass = "mb-2";

                        string optionsSql = "select internQuestionOptionId, " + optionCol + " as optionText " +
                                            "from internQuestionOption " +
                                            "where internQuestionId = " + questionId + " " +
                                            "order by optionValue desc";

                        CRUD optionsCrud = new CRUD();
                        DataTable dtOptions = optionsCrud.getDT(optionsSql);

                        optionsList.DataValueField = "internQuestionOptionId";
                        optionsList.DataTextField = "optionText";
                        optionsList.DataSource = dtOptions;
                        optionsList.DataBind();

                        pnlCard.Controls.Add(optionsList);
                        break;

                    case "multiplechoice":
                        CheckBoxList multiOptionsList = new CheckBoxList();
                        multiOptionsList.ID = "cbl_" + questionId;
                        multiOptionsList.CssClass = "mb-2";

                        string multiOptionsSql = "select internQuestionOptionId, " + optionCol + " as optionText " +
                                                 "from internQuestionOption " +
                                                 "where internQuestionId = " + questionId + " " +
                                                 "order by optionValue desc";

                        CRUD multiOptionsCrud = new CRUD();
                        DataTable dtMultiOptions = multiOptionsCrud.getDT(multiOptionsSql);

                        multiOptionsList.DataValueField = "internQuestionOptionId";
                        multiOptionsList.DataTextField = "optionText";
                        multiOptionsList.DataSource = dtMultiOptions;
                        multiOptionsList.DataBind();

                        pnlCard.Controls.Add(multiOptionsList);
                        break;

                    case "text":
                        TextBox answerTextBox = new TextBox();
                        answerTextBox.ID = "txt_" + questionId;
                        answerTextBox.TextMode = TextBoxMode.MultiLine;
                        answerTextBox.Rows = 3;
                        answerTextBox.CssClass = "form-control";
                        pnlCard.Controls.Add(answerTextBox);
                        break;
                }

                phSurveyQuestions.Controls.Add(pnlCard);
                questionCounter++;
            }
        }
        protected int getId(string email)
        {
            CRUD myCRUD = new CRUD();
            string mysql = "select internId from intern where email = @email";

            Dictionary<string, object> para = new Dictionary<string, object>();
            para.Add("@email", email.Trim());

            DataTable dt = myCRUD.getDTPassSqlDic(mysql, para);

            if (dt != null && dt.Rows.Count > 0)
            {
                return Convert.ToInt32(dt.Rows[0]["internId"]);
            }

            return 0; // في حال لم يتم العثور على المتدرب
        }

        protected void btnSubmitSurvey_Click(object sender, EventArgs e)
        {
            int internId = getId(User.Identity.Name);
            int currentSurveyId = Convert.ToInt32(ddlSurveyNumber.SelectedValue);

            if (checkSubmitted(currentSurveyId))
            {
                lblOutput.Visible = true;
                btnSubmitSurvey.Visible = false;
                phSurveyQuestions.Controls.Clear();
                return;
            }

            CRUD myCrud = new CRUD();
            string sqlQuestions = "select internQuestionId, questionType, isRequired from internQuestion where internSurveyId = " + currentSurveyId;
            DataTable dtQuestions = myCrud.getDT(sqlQuestions);

            if (dtQuestions == null || dtQuestions.Rows.Count == 0)
            {
                lblMsg.Visible = true;
                lblMsg.Text = "No questions found for this survey.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                int savedCount = 0;
                foreach (DataRow row in dtQuestions.Rows)
                {
                    int questionId = Convert.ToInt32(row["internQuestionId"]);
                    string qType = row["questionType"].ToString().ToLower();

                    if (qType == "singlechoice")
                    {
                        RadioButtonList rbl = (RadioButtonList)phSurveyQuestions.FindControl("rbl_" + questionId);
                        if (rbl != null && !string.IsNullOrEmpty(rbl.SelectedValue))
                        {
                            int selectedOptionId = Convert.ToInt32(rbl.SelectedValue);
                            insertResponse(currentSurveyId, internId, questionId, selectedOptionId, null);
                            savedCount++;
                        }
                    }
                    else if (qType == "text")
                    {
                        TextBox txt = (TextBox)phSurveyQuestions.FindControl("txt_" + questionId);
                        if (txt != null && !string.IsNullOrWhiteSpace(txt.Text))
                        {
                            string answerText = txt.Text.Trim();
                            insertResponse(currentSurveyId, internId, questionId, null, answerText);
                            savedCount++;
                        }
                    }
                    else if (qType == "multiplechoice")
                    {
                        CheckBoxList cbl = (CheckBoxList)phSurveyQuestions.FindControl("cbl_" + questionId);
                        if (cbl != null)
                        {
                            foreach (ListItem item in cbl.Items)
                            {
                                if (item.Selected)
                                {
                                    int selectedOptionId = Convert.ToInt32(item.Value);
                                    insertResponse(currentSurveyId, internId, questionId, selectedOptionId, null);
                                    savedCount++;
                                }
                            }
                        }
                    }
                }

                if (savedCount > 0)
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Survey submitted successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;

                    // إخفاء الزر والأسئلة وإظهار رسالة التقديم
                    btnSubmitSurvey.Visible = false;
                    lblOutput.Visible = true;
                    phSurveyQuestions.Controls.Clear();
                }
                else
                {
                    lblMsg.Visible = true;
                    lblMsg.Text = "Please answer the questions before submitting.";
                    lblMsg.ForeColor = System.Drawing.Color.OrangeRed;
                }
            }
            catch (Exception ex)
            {
                lblMsg.Visible = true;
                lblMsg.Text = "Error saving responses: " + ex.Message;
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void insertResponse(int surveyId, int internId, int questionId, int? selectedOptionId, string answerText)
        {
            CRUD myCrud = new CRUD();
            Dictionary<string, object> myPara = new Dictionary<string, object>();

            string optionValueStr = selectedOptionId.HasValue ? selectedOptionId.Value.ToString() : "NULL";
            string textValueParam = "NULL";

            if (!string.IsNullOrEmpty(answerText))
            {
                textValueParam = "@answerText";
                myPara.Add("@answerText", answerText);
            }

            string sqlInsert = "insert into internSurveyResponse (internSurveyId, internId, internQuestionId, internQuestionOptionId, answerText, submissionDate) " +
                               "values (" + surveyId + ", " + internId + ", " + questionId + ", " + optionValueStr + ", " + textValueParam + ", GETDATE())";

            myCrud.InsertUpdateDelete(sqlInsert, myPara);
        }

        protected void btnSwichLang_Click(object sender, EventArgs e)
        {
            if (ddlSurveyNumber.SelectedItem != null)
            {
                Session["selectedSurveyId"] = ddlSurveyNumber.SelectedValue;
            }

            string currentLang = Session["internLang"] != null ? Session["internLang"].ToString() : "en";
            Session["internLang"] = (currentLang == "en") ? "ar" : "en";

            Response.Redirect(Request.RawUrl);
        }
    }
}