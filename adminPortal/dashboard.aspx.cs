using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html.simpleparser;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace rahaf14124App.adminPortal
{
    public partial class dashboard : System.Web.UI.Page
    {
        public string chartLabels = "[]";
        public string chartData = "[]";
        public string uniChartLabels = "[]";
        public string uniChartData = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                populateLeaderBoard();
                populateDdlInternFilter();
                populateGvBonusLog();
                populateChartData();
                populateUniversityChart();
            }
        }
        public override void VerifyRenderingInServerForm(Control control)
        {

        }
        private void populateLeaderBoard()
        {
            CRUD myCRUD = new CRUD();
            string mysql = "select top 3 * from v_leaderboard";
            SqlDataReader dr = myCRUD.getDrPassSql(mysql);
            rptLeaderboard.DataSource = dr;
            rptLeaderboard.DataBind();
        }

        private void populateDdlInternFilter()
        {
            CRUD myCRUD = new CRUD();
            string mysql = "select internId, fName + ' ' + lName as fullName from intern order by fName";
            SqlDataReader dr = myCRUD.getDrPassSql(mysql);

            ddlInternFilter.DataSource = dr;
            ddlInternFilter.DataTextField = "fullName";
            ddlInternFilter.DataValueField = "internId";
            ddlInternFilter.DataBind();
            ddlInternFilter.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- All Interns --", "0"));
        }

        private void populateGvBonusLog()
        {
            CRUD myCRUD = new CRUD();

            string selectedValue = ddlInternFilter.SelectedValue;
            string mysql;

            if (string.IsNullOrEmpty(selectedValue) || selectedValue == "0")
            {
                mysql = "select * from v_bonusLog order by createdAt desc";
            }
            else
            {
                mysql = "select * from v_bonusLog where internName = (select fName + ' ' + lName from intern where internId = " + selectedValue + ") order by createdAt desc";
            }

            SqlDataReader dr = myCRUD.getDrPassSql(mysql);
            gvBonusLog.DataSource = dr;
            gvBonusLog.DataBind();
        }

        protected void ddlInternFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            populateGvBonusLog();
            populateChartData();
            populateUniversityChart();
            lblOutPut.Text = "";
        }
        

        private void populateChartData()
        {
            CRUD myCRUD = new CRUD();
            string sql = "select * from v_pointsByMajor";
            DataTable dt = myCRUD.getDT(sql);

            List<string> labels = new List<string>();
            List<int> points = new List<int>();

            foreach (DataRow row in dt.Rows)
            {
                labels.Add("\"" + row["majorName"].ToString() + "\"");
                points.Add(Convert.ToInt32(row["totalPoints"]));
            }

            chartLabels = "[" + string.Join(",", labels) + "]";
            chartData = "[" + string.Join(",", points) + "]";
        }
        private void populateUniversityChart()
        {
            CRUD myCRUD = new CRUD();
            string sql = "select university, totalPoints from v_pointsByUniversity order by totalPoints desc";
            DataTable dt = myCRUD.getDT(sql);

            List<string> labels = new List<string>();
            List<int> points = new List<int>();

            foreach (DataRow row in dt.Rows)
            {
                labels.Add("\"" + row["university"].ToString() + "\"");
                points.Add(Convert.ToInt32(row["totalPoints"]));
            }

            uniChartLabels = "[" + string.Join(",", labels) + "]";
            uniChartData = "[" + string.Join(",", points) + "]";
        }


        public static void ExportGridToExcel(GridView myGv, string prefixName)
        {
            HttpContext.Current.Response.Clear();
            HttpContext.Current.Response.Buffer = true;
            HttpContext.Current.Response.ClearContent();
            HttpContext.Current.Response.ClearHeaders();
            HttpContext.Current.Response.Charset = "UTF-8";

            // دمج اسم الطالب مع تاريخ ووقت التصدير
            string fileName = $"{prefixName}_BonusLog_{DateTime.Now:yyyyMMdd_HHmmss}.xls";

            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
            HttpContext.Current.Response.Cache.SetCacheability(HttpCacheability.NoCache);
            HttpContext.Current.Response.ContentType = "application/vnd.ms-excel";
            HttpContext.Current.Response.AddHeader("Content-Disposition", "attachment;filename=" + fileName);

            myGv.GridLines = GridLines.Both;
            myGv.HeaderStyle.Font.Bold = true;
            myGv.RenderControl(htmltextwrtter);

            HttpContext.Current.Response.Write(strwritter.ToString());
            HttpContext.Current.Response.Flush();
            HttpContext.Current.Response.End();
        }

        protected void btnExportToExcel_Click(object sender, EventArgs e)
        {
            string studentName = "All_Interns";

            // التحقق هل تم اختيار طالب محدد وليس الخيار الافتراضي
            if (ddlInternFilter.SelectedItem != null && ddlInternFilter.SelectedValue != "0" && !string.IsNullOrEmpty(ddlInternFilter.SelectedValue))
            {
                // جلب نص الخيار واستبدال المسافات بشرطة سفلية لسلامة اسم الملف
                studentName = ddlInternFilter.SelectedItem.Text.Trim().Replace(" ", "_");
            }

            ExportGridToExcel(gvBonusLog, studentName);
        }
        private void ExportGridToword(GridView myGv, string prefixName)
        {
            Response.Clear();
            Response.Buffer = true;
            Response.ClearContent();
            Response.ClearHeaders();
            Response.Charset = "";
            string fileName = $"{prefixName}_BonusLog_{DateTime.Now:yyyyMMdd_HHmmss}.doc";
            StringWriter strwritter = new StringWriter();
            HtmlTextWriter htmltextwrtter = new HtmlTextWriter(strwritter);
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.ContentType = "application/msword";
            Response.AddHeader("Content-Disposition", "attachment;filename=" + fileName);
            gvBonusLog.GridLines = GridLines.Both;
            gvBonusLog.HeaderStyle.Font.Bold = true;
            gvBonusLog.RenderControl(htmltextwrtter);
            Response.Write(strwritter.ToString());
            Response.End();
        }
        protected void btnExportToWord_Click(object sender, EventArgs e)
        {
            string studentName = "All_Interns";

            // التحقق هل تم اختيار طالب محدد وليس الخيار الافتراضي
            if (ddlInternFilter.SelectedItem != null && ddlInternFilter.SelectedValue != "0" && !string.IsNullOrEmpty(ddlInternFilter.SelectedValue))
            {
                // جلب نص الخيار واستبدال المسافات بشرطة سفلية لسلامة اسم الملف
                studentName = ddlInternFilter.SelectedItem.Text.Trim().Replace(" ", "_");
            }
            ExportGridToword(gvBonusLog, studentName);

        }
        private void ExportGridToPdf(GridView myGv, string prefixName)
        {
            Response.ContentType = "application/pdf";
            string fileName = $"{prefixName}_BonusLog_{DateTime.Now:yyyyMMdd_HHmmss}.pdf";
            Response.AddHeader("content-disposition", "attachment;filename=" + fileName);
            Response.Cache.SetCacheability(HttpCacheability.NoCache);

            using (StringWriter sw = new StringWriter())
            {
                using (HtmlTextWriter hw = new HtmlTextWriter(sw))
                {
                    // تجهيز تنسيق الـ GridView
                    myGv.GridLines = GridLines.Both;
                    myGv.HeaderStyle.Font.Bold = true;
                    myGv.RenderControl(hw);

                    using (StringReader sr = new StringReader(sw.ToString()))
                    {
                        // إنشاء مستند PDF بقياس A4 وهوامش مناسبة
                        Document pdfDoc = new Document(PageSize.A4, 10f, 10f, 10f, 0f);
                        HTMLWorker htmlparser = new HTMLWorker(pdfDoc);
                        PdfWriter.GetInstance(pdfDoc, Response.OutputStream);

                        pdfDoc.Open();
                        htmlparser.Parse(sr);
                        pdfDoc.Close();

                        Response.Write(pdfDoc);
                        Response.End();
                    }
                }
            }
        }
        protected void btnExportToPdf_Click(object sender, EventArgs e)
        {
            string studentName = "All_Interns";

            if (ddlInternFilter.SelectedItem != null && ddlInternFilter.SelectedValue != "0" && !string.IsNullOrEmpty(ddlInternFilter.SelectedValue))
            {
                studentName = ddlInternFilter.SelectedItem.Text.Trim().Replace(" ", "_");
            }

            ExportGridToPdf(gvBonusLog, studentName);
        }
        private void showMessage(string text, bool isError)
        {
            lblOutPut.Text = text;
            lblOutPut.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            populateDdlInternFilter();
            String internId = txtInternId.Text.Trim();
            System.Web.UI.WebControls.ListItem item = ddlInternFilter.Items.FindByValue(internId);
            if (item != null)
            {
                ddlInternFilter.ClearSelection();
                item.Selected = true;
                lblOutPut.Text = "";
            }
            else
            {
                showMessage("intern not found", true);
                return;
            }
            populateGvBonusLog();
            populateChartData();
            populateUniversityChart();
            
        }


    }
}