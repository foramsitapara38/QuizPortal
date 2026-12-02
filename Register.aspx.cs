using System;
using System.Web.UI;

namespace QuizPortal
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            DbHelper.AddUser(fullName, email, password, "+91 9876543210", "User");

            pnlRegMsg.Visible = true;
            lblSuccess.Text = "Account created successfully! Redirecting to login...";

            // Log in user
            Session["UserEmail"] = email;
            Session["UserName"] = fullName;
            Session["UserRole"] = "User";

            Response.Redirect("Quizzes.aspx");
        }
    }
}
