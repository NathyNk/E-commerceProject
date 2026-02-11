using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class AboutProduct : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            GroupProject groupProject = (GroupProject)this.Master;
            groupProject.showUser();

            int id = Int32.Parse(Request.QueryString["ID"]);

            var product = client.getSingleProduct(id);

            string display = "<img src='" + product.P_Image + "'>";
            string prod = "<h3>" + product.P_Name +"</h5>";
            prod += "<p>"+ product.P_Description +"</p>";
            prod += "<h5>" + product.P_Price + "</h5>";
            aboutImage.InnerHtml = display;
            aboutProd.InnerHtml = prod;

            

        }

        protected void Unnamed1_Click(object sender, EventArgs e)
        {
            int id = Int32.Parse(Request.QueryString["ID"]);
            //int userID = Int32.Parse(Session
            string user_email = Session["Email"] as string;
            //adding the product into the cart table
            client.addToCart(id,user_email);
            Response.Write("Added to cart");

        }
    }
}