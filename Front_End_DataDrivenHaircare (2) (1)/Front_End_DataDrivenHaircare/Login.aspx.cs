using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class Login : System.Web.UI.Page
    {
        Service1Client gp = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            //create an instance of the navigation bar
            GroupProject groupProject = (GroupProject)this.Master;
            groupProject.showLoginNav();
            groupProject.hero();
            groupProject.showfooter();
        }

        protected void submit_Click(object sender, EventArgs e)
        {
            string emailAddress = userName.Value;
            string password = passWord.Value;

            Customer customer = gp.Login(emailAddress, password);
            Emp admin = gp.getEmp(emailAddress, password);

            if (customer != null)
            {

                //customer product page
                Session["ID"] = customer.C_Id;
                Session["Email"] = customer.C_Email;
                Session["User"] = customer.C_Name;
                Session["Browser"] = Request.UserAgent;
                string sessionInfo = Session["ID"] + "<br />" + Session["User"] + "<br />" + Session["Browser"];
                Response.Redirect("Products.aspx");
            }
            else if (admin != null)
            {
                //admin product page
                Session["ID"] = admin.Emp_Id;
                Session["User"] = admin.Emp_Title + " " + admin.Emp_Surname;
                Session["Browser"] = Request.UserAgent;
                string sessionInfo = Session["ID"] + "<br />" + Session["User"] + "<br />" + Session["Browser"];
                Response.Redirect("Products.aspx");
            }
            else
            {
                String display = "<p style='color:red' > Incorrect email address or password <p>";
                login_Response.InnerHtml = display;
            }
        }
    }
}