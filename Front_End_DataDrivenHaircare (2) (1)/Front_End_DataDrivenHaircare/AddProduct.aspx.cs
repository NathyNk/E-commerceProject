using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Front_End_DataDrivenHaircare.ServiceReference1;

namespace Front_End_DataDrivenHaircare
{
    public partial class AddProduct : System.Web.UI.Page
    {
        Service1Client client = new Service1Client();
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Unnamed1_Click(object sender, EventArgs e)
        {
            string prod_Name = prodname.Value;
            string pro_Description = prodDescription.Value;
            decimal prod_Price = Decimal.Parse(prodPrice.Value);
            string imagelink = imageLink.Value;
            int Prod_quantity = Int32.Parse(quantity.Value);
            string Product_category = pCategory.Value;

            client.addProducts(prod_Name, pro_Description,imagelink,Prod_quantity,prod_Price,Product_category);
        }
    }
}