using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace rahaf14124App.adminPortal
{
    public partial class survey : System.Web.UI.Page
    {
        Dictionary<string, object> questionAnswer = new Dictionary<string, object>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                populateQuestions();
                populateRblEaseOfUse();
                populateCblPages();
                populateRblExperience();
            }
        }

        // جلب الأسئلة الأربعة مرتبة
        protected void populateQuestions()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select question from surveyQuestion order by surveyQuestionId";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);

            if (dr.Read()) lblQ1.Text = dr["question"].ToString();
            if (dr.Read()) lblQ2.Text = dr["question"].ToString();
            if (dr.Read()) lblQ3.Text = dr["question"].ToString();
            if (dr.Read()) lblQ4.Text = dr["question"].ToString();
        }

        // Q1: How easy was it to use the website? (surveyQuestionId = 1) -> RadioButton
        protected void populateRblEaseOfUse()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select surveyAnswerId, answer from surveyAnswer where surveyQuestionId = 1";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            rblEaseOfUse.DataValueField = "surveyAnswerId";
            rblEaseOfUse.DataTextField = "answer";
            rblEaseOfUse.DataSource = dr;
            rblEaseOfUse.DataBind();
        }

        // Q2: Which pages did you find easy to use? (surveyQuestionId = 2) -> CheckBoxList
        protected void populateCblPages()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select surveyAnswerId, answer from surveyAnswer where surveyQuestionId = 2";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            cblPages.DataValueField = "surveyAnswerId";
            cblPages.DataTextField = "answer";
            cblPages.DataSource = dr;
            cblPages.DataBind();
        }

        // Q3: How would you rate your overall experience with the website? (surveyQuestionId = 3) -> RadioButton
        protected void populateRblExperience()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select surveyAnswerId, answer from surveyAnswer where surveyQuestionId = 3";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            rblExperience.DataValueField = "surveyAnswerId";
            rblExperience.DataTextField = "answer";
            rblExperience.DataSource = dr;
            rblExperience.DataBind();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int userId = 1; // قيمة افتراضية للتخزين في الداتابيس

            // Q1: RadioButton
            string selectedEase = "";
            if (rblEaseOfUse.SelectedItem != null)
            {
                selectedEase = rblEaseOfUse.SelectedItem.Text;
            }
            lblOutputQ1.Text = "selected : " + selectedEase;
            saveQuestionAnswer("1", selectedEase);

            // Q2: CheckBoxList
            string selectedPages = "";
            for (int i = 0; i < cblPages.Items.Count; i++)
            {
                if (cblPages.Items[i].Selected)
                    selectedPages += cblPages.Items[i].Text + ",";
            }
            string formattedPages = selectedPages.TrimEnd(',');
            lblOutputQ2.Text = "selected : " + formattedPages;
            saveQuestionAnswer("2", formattedPages);

            // Q3: RadioButton
            string selectedExperience = "";
            if (rblExperience.SelectedItem != null)
            {
                selectedExperience = rblExperience.SelectedItem.Text;
            }
            lblOutputQ3.Text = "selected : " + selectedExperience;
            saveQuestionAnswer("3", selectedExperience);

            // Q4: Feedback (TextBox) - يظهر User Answer: مخصصة له فقط
            string feedbackText = txtFeedback.Text.Trim();
            lblOutputQ4.Text = "User Answer: " + feedbackText;
            saveQuestionAnswer("4", feedbackText);

            // بناء جملة الإدخال في قاعدة البيانات
            string insertedValue = "";
            foreach (KeyValuePair<string, object> p in questionAnswer)
            {
                string myKey = p.Key;
                string myValue = p.Value.ToString().Replace("'", "''");
                insertedValue += "(" + userId + ", " + myKey + ", '" + myValue + "'),";
            }

            string mySql = "insert into surveyUserAnswer (userId, surveyQuestionId, userAnswer) values " + insertedValue.TrimEnd(',');

            CRUD myCrud = new CRUD();
            int rtn = myCrud.InsertUpdateDelete(mySql);

            if (rtn >= 1)
            {
                lblOutput.Text = "Successfully saved to the DB";
                lblOutput.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                lblOutput.Text = "Failed to save Survey";
                lblOutput.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void saveQuestionAnswer(string question, string answer)
        {
            questionAnswer.Add(question, answer);
        }
    }
}