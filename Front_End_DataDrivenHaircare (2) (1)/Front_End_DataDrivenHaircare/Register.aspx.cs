using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class Register : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();

        protected void Page_Load(object sender, EventArgs e)
        {
            //create an instance of the navigation bar
            GroupProject groupProject = (GroupProject)this.Master;

            groupProject.showLoginNav();
            groupProject.showRegHero();
            groupProject.showfooter();
        }

        protected void register_Click(object sender, EventArgs e)
        {
            string name = fullname.Value;
            string Surname = surname.Value;
            string emailAddress = email.Value;

            // Extract the date from the input and parse it to DateTime
            DateTime dob;
            if (DateTime.TryParse(Dob.Value, out dob))
            {
                // Date was successfully parsed
                string password = Password.Value;

                // Call your service with the extracted values
                if (client.Register(name, Surname, dob, emailAddress, password))
                {
                    Response.Redirect("Questioner.aspx");
                }
            }
            else
            {
                string display = "<p style='color:red'> Registration was not successuful </p>";
                Registration_response.InnerHtml = display;
            }
        }
    }
}