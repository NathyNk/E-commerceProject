using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class Cart : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            GroupProject groupProject = (GroupProject)this.Master;
            //groupProject.showUserCart();
            string emailAddress = Session["Email"] as string;

            dynamic List_prods = client.getCustomerCartProduct(emailAddress);

            string display = "";
            decimal totalAmaout = 0;
            //decimal price = 0;

            if (List_prods != null)
            {
                display += "<table class='table'>";
                display += "<thead>";
                display += "<tr>";
                display += "<th scope='col'>Product</th>";
                display += "<th scope='col'>Price</th>";
                display += "<th scope='col'>Quantity</th>";
                display += "<th scope='col'>Remove Item</th>";
                display += "</tr>";
                display += "</thead>";
                display += "<tbody>";

                foreach (Product prod in List_prods)
                {
                    //first get the quantity
                    int quantity = client.getQuantityInCart(prod.P_Id, emailAddress);
                    display += "<tr>";
                    display += "<td>";
                    display += "<div class='media'>";
                    display += "<img src ='" + prod.P_Image + "' alt='' style='width:150px;height:150px'/>";
                    display += "</div>";
                    display += "<div class='media-body' id='name' runat='server'>";
                    display += "<p>" + prod.P_Name + "</p>";
                    display += "</div>";
                    display += "<td id='price' runat='server'>";
                    display += "<h5>R " + prod.P_Price * quantity + " </h5>";
                    display += "</td>";
                    display += "<td>";
                    display += "<h5>" + quantity + "</h5>";
                    display += "</td>";
                    display += "<td>";
                    display += "<a href='deleteProduct.aspx?ID=" + prod.P_Id + "'><b>Delete</b></a>";
                    display += "</td>";
                    display += "</tr>";

                    //calculate the total amount before tax
                    // = prod.P_Price * prod.P_Quantity;
                    totalAmaout += prod.P_Price * quantity;

                }
                display += "<tr>";
                display += "<td></td>";
                display += "<td></td>";
                display += "<td>";
                display += "<h5>Subtotal: R" + totalAmaout + "</h5>";
                display += "</td >";
                display += "</tr>";
                display += "<tr class='shipping_area'>";
                display += "<td></td>";
                display += "<td></td>";
                display += "</tr>";
                display += "</tbody>";
                display += "</table>";

            }

            displayCart.InnerHtml = display;
        }
    }
}