using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Front_End_DataDrivenHaircare
{
    public partial class GroupProject : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {}

        //this nav will be for the login page
        public void showLoginNav()
        {
            
            homeNav.Visible = false;
            login.Visible = true;
        }

        public void hero() {
            home.Visible = false;
            loginHero.Visible = true;
        }

        public void showRegHero() {
            home.Visible = false;
            regHero.Visible = true;
        }


        public void showfooter() {
            loginReg.Visible = true;
        }

        public void showQuestioner() {
            home.Visible = false;
            Questioner.Visible = true;
        }
        //this nav will be for the product page
        //logged in user nav
        public void showUser() {
            homeNav.Visible = false;
            home.Visible = false;
            user.Visible = true;
            regUser.Visible = true;
            string userSession = Session["User"] as string;
            //string userType = Session["TypeUser"] as string;

            loggedInUser.InnerHtml = " <h4 class='display - 4 text - white animated slideInRight' href='Profile.aspx'> Welcome " + userSession + "<h4>";
        }
        //this nav will be for the register page




    }
}