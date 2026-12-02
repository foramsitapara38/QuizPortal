using System;
using System.Data;
using System.Web.UI;

namespace QuizPortal
{
    public partial class Categories : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }
        }

        private void BindCategories()
        {
            DataTable dt = DbHelper.GetCategories();
            rptCategories.DataSource = dt;
            rptCategories.DataBind();
        }
    }
}
