using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class Conditioner : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
            GroupProject groupProject = (GroupProject)this.Master;
            groupProject.showUser();

            dynamic products = client.GetProducts();
            string display = "<div class='table-container'>";
            display += "<table class='product-table'>";

            // Add table rows
            if (products != null)
            {
                foreach (Product p in products)
                {
                    if (p.P_Category.Equals("Conditioner"))
                    {
                        display += "<tr>";
                        display += "<td class='product-cell'>";

                        // Link to product details page
                        display += "<a href='AboutProduct.aspx?ID=" + p.P_Id + "' class='product-link'>";
                        display += "<h6 class='product-name'>" + p.P_Name + "</h6>";

                        // Product image
                        display += "<img src='" + p.P_Image + "' alt='" + p.P_Name + "' class='product-image'>";

                        // Product price
                        display += "<h5 class='product-price'>$" + p.P_Price + "</h5>";

                        display += "</a>";

                        // Add to cart button
                        display += "<button class='add-to-cart-button'><a href='AddToCart.aspx?ID=" + p.P_Id + "'>Add to cart</a></button>";
                        display += "</td>";
                        display += "</tr>";
                    }
                }
            }

            display += "</table>";
            display += "</div>";


            CondID.InnerHtml = display;


        }
    }
}