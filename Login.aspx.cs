using System;
using System.Data;
using System.Web.UI;

namespace QuizPortal
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlLoginMsg.Visible = false;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // ASP.NET Field Validator check in code-behind
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Check hardcoded credentials for Admin and User
            if (email.Equals("f@gmail.com", StringComparison.OrdinalIgnoreCase) && (password == "admin123" || password == "foram123" || password == "......"))
            {
                Session["UserEmail"] = "f@gmail.com";
                Session["UserName"] = "Foram";
                Session["UserRole"] = "Administrator";
                Session["UserId"] = 1;
                Response.Redirect("AdminCategories.aspx");
                return;
            }

            if (email.Equals("p@gmail.com", StringComparison.OrdinalIgnoreCase) && (password == "user123" || password == "priyanshi123" || password == "............"))
            {
                Session["UserEmail"] = "p@gmail.com";
                Session["UserName"] = "Priyanshi";
                Session["UserRole"] = "User";
                Session["UserId"] = 2;
                Response.Redirect("Quizzes.aspx");
                return;
            }

            // Database check
            DataRow userRow = DbHelper.GetUserByEmail(email);
            if (userRow != null && userRow["Password"].ToString() == password)
            {
                Session["UserEmail"] = userRow["Email"].ToString();
                Session["UserName"] = userRow["FullName"].ToString();
                Session["UserRole"] = userRow["Role"].ToString();
                Session["UserId"] = Convert.ToInt32(userRow["UserId"]);

                if (userRow["Role"].ToString() == "Administrator")
                {
                    Response.Redirect("AdminCategories.aspx");
                }
                else
                {
                    Response.Redirect("Quizzes.aspx");
                }
                return;
            }

            pnlLoginMsg.Visible = true;
            lblError.Text = "Invalid Email or Password. Please try again.";
        }
    }
}
