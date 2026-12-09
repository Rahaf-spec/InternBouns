using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.IO;
using System.Web.Security;

namespace rahaf14124App
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            string rawUrl = Request.RawUrl.ToLower();
            string path = Request.Url.AbsolutePath.ToLower();

            
            bool isAuthPage = path.Contains("login.aspx") ||
                              path.Contains("register.aspx") ||
                              rawUrl.Contains("login.aspx") ||
                              rawUrl.Contains("register.aspx");

            
            if (isAuthPage)
            {
                mainSidebar.Visible = false;
                pnlAdminMenu.Visible = false;
                pnlInternMenu.Visible = false;
                pnlLogout.Visible = false;
                return;
            }

            if (HttpContext.Current.User != null && HttpContext.Current.User.Identity.IsAuthenticated)
            {
                mainSidebar.Visible = true;
                pnlLogout.Visible = true;

                if (Roles.IsUserInRole("admin"))
                {
                    pnlAdminMenu.Visible = true;
                    pnlInternMenu.Visible = false;
                }
                else if (Roles.IsUserInRole("intern"))
                {
                    pnlAdminMenu.Visible = false;
                    pnlInternMenu.Visible = true;
                }
                else
                {
                    pnlAdminMenu.Visible = false;
                    pnlInternMenu.Visible = false;
                }
            }
            else
            {
        
                mainSidebar.Visible = false;
                pnlAdminMenu.Visible = false;
                pnlInternMenu.Visible = false;
                pnlLogout.Visible = false;
            }
        }


        public string SetActiveClass(string pageName)
        {
            return Request.Url.AbsolutePath.ToLower().EndsWith(pageName.ToLower()) ? "active" : "";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Account/login.aspx");
        }
    }
}