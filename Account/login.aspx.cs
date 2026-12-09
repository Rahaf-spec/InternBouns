using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using System.Configuration;
using rahaf14124App.App_Code;

namespace rahaf14124App.Account
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session["Username"] = txtUserName.Text;
           //createAdminAndUserByDefault();
        }

         private void createAdminAndUserByDefault()
        {
            //....  emailManger myEmailMgr = new emailManger();
            try
            {
                string strExistingAdmin = "";
                string strAppName = "/rahaf14124App";
                string strAdminUserName = "rahaf";  //txtUserName.Text;
                string strAdminPassword = "123"; //txtPassword.Text;
                string strRoleName = "admin";
                string strEmail = "rahaf.m.binmadhi@gmail.com";
                strAppName = Membership.ApplicationName.ToString();
                CRUD myCrud = new CRUD();
                Dictionary<string, object> myPara = new Dictionary<string, object>();
                myPara.Add("@userName", strAdminUserName);
                myPara.Add("@appName", strAppName);
                strExistingAdmin = myCrud.checkUserExist("p_doesUserExist", myPara);
                if (strExistingAdmin.Length == 0)
                {
                    if (!Roles.RoleExists(strRoleName))
                        Roles.CreateRole(strRoleName);
                    if (!Membership.ValidateUser(strAdminUserName, strAdminPassword))
                    {
                        Membership.CreateUser(strAdminUserName, strAdminPassword, strEmail);
                        if (!Roles.IsUserInRole(strAdminUserName, strRoleName))
                            Roles.AddUserToRole(strAdminUserName, strRoleName);
                    }
                }
                if (strExistingAdmin.Length >= 0)
                {
                    if (!Roles.RoleExists(strRoleName))
                        Roles.CreateRole(strRoleName);
                    if (!Membership.ValidateUser(strAdminUserName, strAdminPassword))
                    {
                        Membership.DeleteUser(strAdminUserName);
                        Membership.CreateUser(strAdminUserName, strAdminPassword, strEmail);
                        if (!Roles.IsUserInRole(strAdminUserName, strRoleName))
                            Roles.AddUserToRole(strAdminUserName, strRoleName);
                    }
                }
            }
            catch (Exception ex)
            {
                lblOutput.Text = ex.Message.ToString();
                //.. restore  myEmailMgr.sendEmailWdbcs("aalhussein@yahoo.com", "mySubject:Track User Login  " + Session["Username"].ToString(), ex.Message.ToString());
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string user = txtUserName.Text.Trim();
            Session["Username"] = user;

            bool blnAuthenticate = AuthenticateUser();

            if (blnAuthenticate)
            {

                FormsAuthentication.SetAuthCookie(user, false);

             
                if (Roles.IsUserInRole(user, "admin"))
                {
                    Response.Redirect("~/adminPortal/aboutUs.aspx");
                }
                else if (Roles.IsUserInRole(user, "intern"))
                {
                    Response.Redirect("~/internPortal/internDashboard.aspx");
                }
                else
                {
    
                    FormsAuthentication.RedirectFromLoginPage(user, false);
                }
            }
            else
            {
                lblOutput.Text = "Your login was invalid, Please try again.";
                lblOutput.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected bool AuthenticateUser()
        {
            string userName = txtUserName.Text;
            string password = txtPassword.Text;
            bool userFound = false;
            try
            {
                userFound = Membership.ValidateUser(userName, password);
                lblOutput.Text = Session["Username"].ToString();
            }
            catch (Exception ex)
            {
                lblOutput.Text = "Your login was invalid, Please try again." + ex.Message.ToString();
            }
            return userFound;
        }

        protected void txtPassword_TextChanged(object sender, EventArgs e)
        {

        }
    }
}