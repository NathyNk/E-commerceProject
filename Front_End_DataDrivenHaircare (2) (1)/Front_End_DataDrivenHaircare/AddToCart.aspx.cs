using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class AddToCart : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            int id = Int32.Parse(Request.QueryString["ID"]);
            //int userID = Int32.Parse(Session
            string user_email = Session["Email"] as string;
            //adding the product into the cart table
            client.addToCart(id, user_email);

            Response.Redirect(Request.UrlReferrer.ToString());
        }
    }
}