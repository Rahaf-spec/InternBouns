using rahaf14124App.App_Code;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace rahaf14124App.Account
{
    public partial class register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string internIdStr = txtInternId.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // 1. التحقق من ملء جميع الحقول
            if (string.IsNullOrEmpty(internIdStr) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(password))
            {
                showMessage("Please fill all required fields.", true);
                return;
            }

            // 2. مطابقة كلمتي المرور
            if (password != confirmPassword)
            {
                showMessage("Passwords do not match.", true);
                return;
            }

            int internId;
            if (!int.TryParse(internIdStr, out internId))
            {
                showMessage("Intern ID must be a valid number.", true);
                return;
            }

            try
            {
                // 3. التحقق من وجود المتدرب في قاعدة البيانات
                CRUD crud = new CRUD();
                string sqlCheck = "select internId, fName from intern where internId = @id and email = @email";
                Dictionary<string, object> para = new Dictionary<string, object>();
                para.Add("@id", internId);
                para.Add("@email", email);

                DataTable dt = crud.getDTPassSqlDic(sqlCheck, para);

                if (dt == null || dt.Rows.Count == 0)
                {
                    showMessage("No matching intern found with this ID and Email.", true);
                    return;
                }

                // 4. إنشاء الحساب في Membershipر
                string username = email;
                MembershipCreateStatus status;
                MembershipUser newUser = Membership.CreateUser(username, password, email, null, null, true, out status);

                if (status == MembershipCreateStatus.Success)
                {
                    // 5. إعطاء الحساب رول intern
                    if (!Roles.RoleExists("intern"))
                    {
                        Roles.CreateRole("intern");
                    }

                    Roles.AddUserToRole(username, "intern");

                    showMessage("Account created successfully! Redirecting to login...", false);

                    // توجيه تلقائي بعد التسجيل
                    Response.AddHeader("REFRESH", "2;URL=login.aspx");
                }
                else
                {
                    // معالجة أخطاء الـ Membership الشائعة
                    switch (status)
                    {
                        case MembershipCreateStatus.DuplicateUserName:
                            showMessage("Account already exists. Please choose another one.", true);
                            break;
                        case MembershipCreateStatus.DuplicateEmail:
                            showMessage("An account with this email already exists.", true);
                            break;
                        case MembershipCreateStatus.InvalidPassword:
                            showMessage("Password does not meet the requirements.", true);
                            break;
                        default:
                            showMessage("Registration failed: " + status.ToString(), true);
                            break;
                    }
                }
            }
            catch (Exception ex)
            {
                showMessage("Error: " + ex.Message, true);
            }
        }

        private void showMessage(string text, bool isError)
        {
            lblMsg.Text = text;
            lblMsg.ForeColor = isError ? System.Drawing.Color.Red : System.Drawing.Color.Green;
        }
    }
}