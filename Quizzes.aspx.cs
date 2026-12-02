using System;
using System.Data;
using System.Web.UI;

namespace QuizPortal
{
    public partial class Quizzes : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindQuizzes();
            }
        }

        private void BindQuizzes()
        {
            DataTable dt = DbHelper.GetQuizzes();
            rptQuizzes.DataSource = dt;
            rptQuizzes.DataBind();
        }
    }
}
