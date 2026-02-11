using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class deleteProduct : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            //calls the delete product then goes back to cart
            int id = Int32.Parse(Request.QueryString["ID"]);
            client.deleteProductFromCart(id);
            Response.Redirect(Request.UrlReferrer.ToString());
        }
    }
}