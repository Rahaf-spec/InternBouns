using System;
using System.Collections.Generic;
using System.Data;
using rahaf14124App.App_Code;

namespace rahaf14124App.internPortal
{
    public partial class manageSurvey : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                populateSurveys();
            }
        }

        
        private void populateSurveys()
        {
            CRUD myCrud = new CRUD();
            string sql = "select internSurveyId, surveyTitleEn from internSurvey order by internSurveyId desc";
            DataTable dt = myCrud.getDT(sql);

            ddlSurveys.DataSource = dt;
            ddlSurveys.DataTextField = "surveyTitleEn";
            ddlSurveys.DataValueField = "internSurveyId";
            ddlSurveys.DataBind();
        }

        
        protected void btnCreateSurvey_Click(object sender, EventArgs e)
        {
            string titleAr = txtNewSurveyAr.Text.Trim();
            string titleEn = txtNewSurveyEn.Text.Trim();

            if (string.IsNullOrEmpty(titleAr) || string.IsNullOrEmpty(titleEn))
            {
                showMsg("please write survey name in AR and EN", false);
                return;
            }

            CRUD myCrud = new CRUD();
            string sql = "insert into internSurvey (surveyTitleAr, surveyTitleEn, isActive) values (N'"
             + titleAr.Replace("'", "''") + "', '"
             + titleEn.Replace("'", "''") + "', 1)";

            myCrud.InsertUpdateDelete(sql, new Dictionary<string, object>());

            showMsg("survey created succesfuly", true);
            txtNewSurveyAr.Text = "";
            txtNewSurveyEn.Text = "";
            populateSurveys();
        }

        
        protected void btnAddQuestion_Click(object sender, EventArgs e)
        {
            if (ddlSurveys.SelectedItem == null)
            {
                showMsg("please choose survey first", false);
                return;
            }

            int surveyId = Convert.ToInt32(ddlSurveys.SelectedValue);
            string qAr = txtQuestionAr.Text.Trim();
            string qEn = txtQuestionEn.Text.Trim();
            string qType = ddlType.SelectedValue;

            if (string.IsNullOrEmpty(qAr) || string.IsNullOrEmpty(qEn))
            {
                showMsg("please wrrite Q in AR and EN", false);
                return;
            }

            try
            {
                
                CRUD myCrud = new CRUD();
                string sqlQuestion = "insert into internQuestion (internSurveyId, questionTextAr, questionTextEn, questionType, isRequired) values ("
                     + surveyId + ", N'" + qAr.Replace("'", "''") + "', '" + qEn.Replace("'", "''") + "', '" + qType + "', 1); "
                     + "select SCOPE_IDENTITY();";

                DataTable dtId = myCrud.getDT(sqlQuestion);
                int questionId = Convert.ToInt32(dtId.Rows[0][0]);

                
                if (qType != "text")
                {
                    string[] optionsAr = txtOptionsAr.Text.Split(new char[] { ',', '،' }, StringSplitOptions.RemoveEmptyEntries);
                    string[] optionsEn = txtOptionsEn.Text.Split(new char[] { ',' }, StringSplitOptions.RemoveEmptyEntries);

                    for (int i = 0; i < optionsAr.Length; i++)
                    {
                        string optAr = optionsAr[i].Trim();
                        string optEn = (i < optionsEn.Length) ? optionsEn[i].Trim() : optAr;

                        // ننشئ نسخة CRUD جديدة لكل إدخال تفادياً لأي مشاكل اتصال
                        CRUD optCrud = new CRUD();
                        string sqlOpt = "insert into internQuestionOption (internQuestionId, optionTextAr, optionTextEn, optionValue) values ("
                                         + questionId + ", N'" + optAr.Replace("'", "''") + "', '" + optEn.Replace("'", "''") + "', " + (i + 1) + ")";
                        optCrud.InsertUpdateDelete(sqlOpt, new Dictionary<string, object>());
                    }
                }

                showMsg("Question added successfully", true);

               
                txtQuestionAr.Text = "";
                txtQuestionEn.Text = "";
                txtOptionsAr.Text = "";
                txtOptionsEn.Text = "";
            }
            catch (Exception ex)
            {
                showMsg("Error: " + ex.Message, false);
            }
        }

        private void showMsg(string text, bool success)
        {
            lblMsg.Visible = true;
            lblMsg.Text = text;
            lblMsg.CssClass = success ? "d-block mb-3 fw-bold text-center text-success"
                                      : "d-block mb-3 fw-bold text-center text-danger";
        }
    }
}