using System;
using System.Data;
using System.IO;
using System.Web.UI;

namespace QuizPortal
{
    public partial class Profile : Page
    {
        protected void Page_PreInit(object sender, EventArgs e)
        {
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString() : "User";
            if (role.Equals("Administrator", StringComparison.OrdinalIgnoreCase))
            {
                this.MasterPageFile = "~/Admin.Master";
            }
            else
            {
                this.MasterPageFile = "~/Site.Master";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            string email = Session["UserEmail"] != null ? Session["UserEmail"].ToString() : "p@gmail.com";
            string name = Session["UserName"] != null ? Session["UserName"].ToString() : "Priyanshi";
            string role = Session["UserRole"] != null ? Session["UserRole"].ToString() : "User";
            string phone = "+91 9876543210";
            string profilePic = Session["UserProfilePic"] != null ? Session["UserProfilePic"].ToString() : "";

            DataRow u = DbHelper.GetUserByEmail(email);
            if (u != null)
            {
                name = u["FullName"].ToString();
                email = u["Email"].ToString();
                role = u["Role"].ToString();
                if (u.Table.Columns.Contains("Phone") && u["Phone"] != DBNull.Value && !string.IsNullOrEmpty(u["Phone"].ToString()))
                {
                    phone = u["Phone"].ToString();
                }
                if (u.Table.Columns.Contains("ProfilePic") && u["ProfilePic"] != DBNull.Value && !string.IsNullOrEmpty(u["ProfilePic"].ToString()))
                {
                    profilePic = u["ProfilePic"].ToString();
                }
            }

            bool isAdmin = role.Equals("Administrator", StringComparison.OrdinalIgnoreCase);

            if (Master is AdminMaster adminMaster)
            {
                adminMaster.PageTitle = "Admin Profile";
            }

            lblPageHeaderTitle.Text = isAdmin ? "Admin Profile" : "My Profile";
            lblBreadcrumb.Text = isAdmin
                ? "<a href='AdminDashboard.aspx'>Dashboard</a> &gt; Profile"
                : "<a href='Default.aspx'>Home</a> &gt; Profile";

            lblAvatarName.Text = name;
            lblAvatarRole.Text = role;

            lblFullName.Text = name;
            lblEmail.Text = email;
            lblRole.Text = role;
            lblPhone.Text = phone;

            if (!string.IsNullOrEmpty(profilePic) && File.Exists(Server.MapPath("~/" + profilePic)))
            {
                imgAvatar.ImageUrl = profilePic + "?v=" + DateTime.Now.Ticks;
                imgAvatar.Visible = true;
                pnlDefaultSvgAvatar.Visible = false;
            }
            else
            {
                imgAvatar.Visible = false;
                pnlDefaultSvgAvatar.Visible = true;
            }
        }
    }
}
