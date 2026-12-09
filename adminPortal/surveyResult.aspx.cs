using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using rahaf14124App.App_Code;

namespace rahaf14124App.adminPortal
{
    public partial class surveyResults : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                populateSurveys();
            }
        }

        // 1. جلب قائمة الاستبيانات
        private void populateSurveys()
        {
            CRUD myCrud = new CRUD();
            string sql = "select internSurveyId, surveyTitleEn from internSurvey where isActive = 1 order by internSurveyId desc";
            DataTable dt = myCrud.getDT(sql);

            ddlSurveys.DataSource = dt;
            ddlSurveys.DataTextField = "surveyTitleEn";
            ddlSurveys.DataValueField = "internSurveyId";
            ddlSurveys.DataBind();

            if (ddlSurveys.Items.Count > 0)
            {
                int surveyId = Convert.ToInt32(ddlSurveys.SelectedValue);
                populateQuestions(surveyId);
            }
        }

        protected void ddlSurveys_SelectedIndexChanged(object sender, EventArgs e)
        {
            int surveyId = Convert.ToInt32(ddlSurveys.SelectedValue);
            populateQuestions(surveyId);
        }

        // 2. جلب أسئلة الاستبيان
        private void populateQuestions(int surveyId)
        {
            CRUD myCRUD = new CRUD();
            string query = $"select internQuestionId, questionTextEn from dbo.internQuestion where internSurveyId = {surveyId} order by displayOrder";
            myCRUD.populateCombo(ddlQuestions, query, "internQuestionId", "questionTextEn");

            if (ddlQuestions.Items.Count > 0)
            {
                int questionId = Convert.ToInt32(ddlQuestions.SelectedValue);
                populateQuestionData(questionId);
            }
            else
            {
                pnlChoiceDistribution.Visible = false;
                pnlTextResults.Visible = false;
                gvDetailedAnswers.DataSource = null;
                gvDetailedAnswers.DataBind();
                lblTotalResponses.Text = "0";
                lblLatestSubmission.Text = "N/A";
                lblParticipationRate.Text = "0%";
            }
        }

        protected void ddlQuestions_SelectedIndexChanged(object sender, EventArgs e)
        {
            int questionId = Convert.ToInt32(ddlQuestions.SelectedValue);
            populateQuestionData(questionId);
        }

        // 3. قراءة البيانات الإحصائية وإجابات السؤال المختار
        private void populateQuestionData(int questionId)
        {
            int totalResponses = 0;
            string latestSubmissionText = "N/A";
            int totalInterns = 0;
            string questionType = "singlechoice";

            CRUD myCrud = new CRUD();

            // معرفة نوع السؤال
            string typeSql = "select questionType from dbo.internQuestion where internQuestionId = " + questionId;
            DataTable dtType = myCrud.getDT(typeSql);
            if (dtType.Rows.Count > 0)
            {
                questionType = dtType.Rows[0]["questionType"].ToString().ToLower();
            }

            // إحصائيات الاستجابات لهذا السؤال
            CRUD summaryCrud = new CRUD();
            string summarySql = @"
                select 
                    count(distinct internId) as TotalResponses,
                    max(submissionDate) as LatestSubmission
                from dbo.internSurveyResponse 
                where internQuestionId = " + questionId;

            DataTable dtSummary = summaryCrud.getDT(summarySql);
            if (dtSummary.Rows.Count > 0)
            {
                DataRow dr = dtSummary.Rows[0];
                totalResponses = dr["TotalResponses"] != DBNull.Value ? Convert.ToInt32(dr["TotalResponses"]) : 0;
                if (dr["LatestSubmission"] != DBNull.Value)
                {
                    DateTime dt = Convert.ToDateTime(dr["LatestSubmission"]);
                    latestSubmissionText = dt.ToString("dd/MM/yyyy HH:mm");
                }
            }

            // إجمالي عدد المتدربين المسجلين في النظام لحساب النسبة
            CRUD countCrud = new CRUD();
            DataTable dtCount = countCrud.getDT("select count(*) as internCount from dbo.intern");
            if (dtCount.Rows.Count > 0)
            {
                totalInterns = Convert.ToInt32(dtCount.Rows[0]["internCount"]);
            }

            lblTotalResponses.Text = totalResponses.ToString();
            lblLatestSubmission.Text = latestSubmissionText;

            double participationRate = totalInterns > 0 ? ((double)totalResponses / totalInterns) * 100 : 0;
            lblParticipationRate.Text = Math.Round(participationRate, 0) + "%";

            // جلب الإجابات التفصيلية لكل طالب من الـ View الجديد
            CRUD answersCrud = new CRUD();
            string detailedSql = @"
                select internFullName, internEmail, responseAnswer, submissionDate 
                from dbo.v_internSurveyDetailedAnswers 
                where internQuestionId = " + questionId + @" 
                  and responseAnswer is not null 
                order by submissionDate desc";

            DataTable dtDetailed = answersCrud.getDT(detailedSql);
            gvDetailedAnswers.DataSource = dtDetailed;
            gvDetailedAnswers.DataBind();

            // عرض لوحة النسب أو لوحة الآراء بناءً على نوع السؤال
            if (questionType == "text")
            {
                pnlChoiceDistribution.Visible = false;
                pnlTextResults.Visible = true;

                rptFeedback.DataSource = dtDetailed;
                rptFeedback.DataBind();
                lblNoFeedback.Visible = (dtDetailed.Rows.Count == 0);
            }
            else
            {
                pnlChoiceDistribution.Visible = true;
                pnlTextResults.Visible = false;

                // حساب توزيع النسب للخيارات
                CRUD distCrud = new CRUD();
                string distSql = @"
                    select 
                        opt.optionTextEn as AnswerText,
                        count(r.internSurveyResponseId) as VoteCount
                    from dbo.internQuestionOption opt
                    left join dbo.internSurveyResponse r 
                        on opt.internQuestionOptionId = r.internQuestionOptionId 
                       and r.internQuestionId = " + questionId + @"
                    where opt.internQuestionId = " + questionId + @"
                    group by opt.internQuestionOptionId, opt.optionTextEn
                    order by VoteCount desc";

                DataTable dtDist = distCrud.getDT(distSql);
                dtDist.Columns.Add("Percentage", typeof(double));

                foreach (DataRow row in dtDist.Rows)
                {
                    int votes = Convert.ToInt32(row["VoteCount"]);
                    double pct = totalResponses > 0 ? Math.Round(((double)votes / totalResponses) * 100, 0) : 0;
                    row["Percentage"] = pct;
                }

                rptDistribution.DataSource = dtDist;
                rptDistribution.DataBind();
            }
        }
    }
}