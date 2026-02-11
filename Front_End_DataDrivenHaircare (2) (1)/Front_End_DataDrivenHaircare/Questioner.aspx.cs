using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class Questioner : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            GroupProject groupProject = (GroupProject)this.Master;
            groupProject.showfooter();
            groupProject.showQuestioner();

        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            // Retrieve session data
            int sessionId = int.Parse(Session["ID"] as string);
            string username = Session["Username"] as string;

            // Check if the session exists (user is logged in)
            if (sessionId == 0 || username == null)
            {
                // If session data doesn't exist, redirect to login page
                Response.Redirect("Login.aspx");
            }
            else
            {
                //collect customer data
                if (boxCoily.Checked && boxHighV.Checked && boxHP.Checked)
                {

                    client.getHairData("High", "High", "Coily", sessionId);
                }
                else if (boxCoily.Checked && boxHighV.Checked && boxMP.Checked)
                {

                    client.getHairData("High", "Medium", "Coily", sessionId);

                }
                else if (boxCoily.Checked && boxHighV.Checked && boxLP.Checked)
                {
                    client.getHairData("High", "Low", "Coily", sessionId);

                }
                else if (boxCoily.Checked && boxLV.Checked && boxHP.Checked)
                {
                    client.getHairData("Low", "High", "Coily", sessionId);

                }
                else if (boxCoily.Checked && boxMV.Checked && boxHP.Checked)
                {
                    client.getHairData("Medium", "High", "Coily", sessionId);
                }
                else if (boxCoily.Checked && boxMV.Checked && boxMP.Checked)
                {
                    client.getHairData("Medium", "Medium", "Coily", sessionId);
                }
                else if (boxCoily.Checked && boxLV.Checked && boxLP.Checked)
                {
                    client.getHairData("Low", "Low", "Coily", sessionId);

                }
                else if (boxCurly.Checked && boxHighV.Checked && boxHP.Checked)
                {

                    client.getHairData("High", "High", "Curly", sessionId);
                }
                else if (boxCurly.Checked && boxHighV.Checked && boxMP.Checked)
                {

                    client.getHairData("High", "Medium", "Curly", sessionId);

                }
                else if (boxCurly.Checked && boxHighV.Checked && boxLP.Checked)
                {
                    client.getHairData("High", "Low", "Curly", sessionId);

                }
                else if (boxCurly.Checked && boxLV.Checked && boxHP.Checked)
                {
                    client.getHairData("Low", "High", "Curly", sessionId);

                }
                else if (boxCurly.Checked && boxMV.Checked && boxHP.Checked)
                {
                    client.getHairData("Medium", "High", "Curly", sessionId);
                }
                else if (boxCurly.Checked && boxMV.Checked && boxMP.Checked)
                {
                    client.getHairData("Medium", "Medium", "Curly", sessionId);
                }
                else if (boxCurly.Checked && boxLV.Checked && boxLP.Checked)
                {
                    client.getHairData("Low", "Low", "Curly", sessionId);
                }
                else if (boxStraight.Checked && boxHighV.Checked && boxHP.Checked)
                {

                    client.getHairData("High", "High", "Straight", sessionId);
                }
                else if (boxStraight.Checked && boxHighV.Checked && boxMP.Checked)
                {

                    client.getHairData("High", "Medium", "Straight", sessionId);

                }
                else if (boxStraight.Checked && boxHighV.Checked && boxLP.Checked)
                {
                    client.getHairData("High", "Low", "Straight", sessionId);

                }
                else if (boxStraight.Checked && boxLV.Checked && boxHP.Checked)
                {
                    client.getHairData("Low", "High", "Straight", sessionId);

                }
                else if (boxStraight.Checked && boxMV.Checked && boxHP.Checked)
                {
                    client.getHairData("Medium", "High", "Straight", sessionId);
                }
                else if (boxStraight.Checked && boxMV.Checked && boxMP.Checked)
                {
                    client.getHairData("Medium", "Medium", "Straight", sessionId);
                }
                else if (boxStraight.Checked && boxLV.Checked && boxLP.Checked)
                {
                    client.getHairData("Low", "Low", "Straight", sessionId);
                }
                else if (boxWavy.Checked && boxHighV.Checked && boxHP.Checked)
                {

                    client.getHairData("High", "High", "Wavy", sessionId);
                }
                else if (boxWavy.Checked && boxHighV.Checked && boxMP.Checked)
                {

                    client.getHairData("High", "Medium", "Wavy", sessionId);

                }
                else if (boxWavy.Checked && boxHighV.Checked && boxLP.Checked)
                {
                    client.getHairData("High", "Low", "Wavy", sessionId);

                }
                else if (boxWavy.Checked && boxLV.Checked && boxHP.Checked)
                {
                    client.getHairData("Low", "High", "Wavy", sessionId);

                }
                else if (boxWavy.Checked && boxMV.Checked && boxHP.Checked)
                {
                    client.getHairData("Medium", "High", "Wavy", sessionId);
                }
                else if (boxWavy.Checked && boxMV.Checked && boxMP.Checked)
                {
                    client.getHairData("Medium", "Medium", "Wavy", sessionId);
                }
                else if (boxWavy.Checked && boxLV.Checked && boxLP.Checked)
                {
                    client.getHairData("Low", "Low", "Wavy", sessionId);
                }
            }
        }

        protected void btnSkip_Click(object sender, EventArgs e)
        {
            // Retrieve session data
            Response.Redirect("Login.aspx");

        }
    }
}