using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace rahaf14124App.internPortal
{
    public partial class internDashboard : System.Web.UI.Page
    {
        public string criteriaChartLabels = "[]";
        public string criteriaChartData = "[]";

        // متغيرات لتخصيص كرت الرتبة (Top 3)
        public string rankCssClass = "rank-card-normal";
        public string rankBadgeIcon = "bi-award";
        public string rankSubtitle = "Keep push to top!";
        public string rankDisplay = "-";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!User.Identity.IsAuthenticated)
            {
                Response.Redirect("~/Account/login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                loadInternDashboardData();
            }
        }

        private void loadInternDashboardData()
        {
            string currentEmail = User.Identity.Name;
            CRUD myCRUD = new CRUD();

            // 1. جلب بيانات المتدرب ورتبته ونقاطه من v_internRankings
            string sqlRank = "select * from v_internRankings where email = '" + currentEmail.Replace("'", "''") + "'";
            DataTable dtIntern = myCRUD.getDT(sqlRank);

            if (dtIntern != null && dtIntern.Rows.Count > 0)
            {
                DataRow row = dtIntern.Rows[0];
                int internId = Convert.ToInt32(row["internId"]);
                int rank = Convert.ToInt32(row["rank"]);
                int totalPoints = Convert.ToInt32(row["totalPoints"]);
                int totalAwards = Convert.ToInt32(row["totalAwards"]);

                // تعبئة النصوص الترحيبية والمعلوماتية
                lblInternName.Text = row["fullName"].ToString();
                lblMajorUni.Text = row["majorName"].ToString() + " • " + row["university"].ToString();
                lblTotalPoints.Text = totalPoints.ToString() + " pts";
                lblTotalAwards.Text = totalAwards.ToString();
                rankDisplay = "#" + rank.ToString();

                // 2. منطق التمييز إذا كان من الـ Top 3
                if (rank == 1)
                {
                    rankCssClass = "rank-card-gold";
                    rankBadgeIcon = "bi-trophy-fill text-warning";
                    rankSubtitle = "🥇 Outstanding! 1st Place";
                }
                else if (rank == 2)
                {
                    rankCssClass = "rank-card-silver";
                    rankBadgeIcon = "bi-award-fill text-secondary";
                    rankSubtitle = "🥈 Great Job! 2nd Place";
                }
                else if (rank == 3)
                {
                    rankCssClass = "rank-card-bronze";
                    rankBadgeIcon = "bi-patch-check-fill text-danger";
                    rankSubtitle = "🥉 Fantastic! 3rd Place";
                }
                else
                {
                    rankCssClass = "rank-card-normal";
                    rankBadgeIcon = "bi-graph-up-arrow text-primary";
                    rankSubtitle = "Aim for the Top 3!";
                }

                // 3. جلب بيانات رسم الدونات من الفيو v_internBonusByCriteria
                populateCriteriaChart(internId);

                // 4. جلب سجل مكافآت المتدرب فقط
                populateMyBonusLog(internId);
            }
        }

        private void populateCriteriaChart(int internId)
        {
            CRUD myCRUD = new CRUD();
            string sql = "select criteriaName, totalPoints from v_internBonusByCriteria where internId = " + internId;
            DataTable dt = myCRUD.getDT(sql);

            List<string> labels = new List<string>();
            List<int> points = new List<int>();

            foreach (DataRow row in dt.Rows)
            {
                labels.Add("\"" + row["criteriaName"].ToString() + "\"");
                points.Add(Convert.ToInt32(row["totalPoints"]));
            }

            criteriaChartLabels = "[" + string.Join(",", labels) + "]";
            criteriaChartData = "[" + string.Join(",", points) + "]";
        }

        private void populateMyBonusLog(int internId)
        {
            CRUD myCRUD = new CRUD();
            string sql = @"select b.points, b.note, b.createdAt, c.criteriaName
                           from internBonus b
                           inner join bonusCriteria c on b.bonusCriteriaId = c.bonusCriteriaId
                           where b.internId = " + internId + @"
                           order by b.createdAt desc";

            DataTable dt = myCRUD.getDT(sql);
            gvMyBonusLog.DataSource = dt;
            gvMyBonusLog.DataBind();
        }
    }
}
