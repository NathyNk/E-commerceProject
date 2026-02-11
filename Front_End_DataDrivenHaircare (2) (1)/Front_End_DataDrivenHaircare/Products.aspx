<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="Front_End_DataDrivenHaircare.Products" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /*.image {
            width:300px;
            height:300px;
        }
        img{width:150px;
            height:150px;}
        table{width:100%;
              height:100%;
              background-color:white;
        }*/
        .table-container {
    margin: 20px auto;
    width: 100%;
}

.product-table {
    width: 100%;
    border-collapse: collapse;
    text-align: center;
}

.product-cell {
    padding: 15px;
    border: 1px solid #ddd;
    vertical-align: top;
}

.product-link {
    text-decoration: none;
    color: #333;
}

.product-image {
    width: 150px;
    height: auto;
    margin: 10px 0;
}

.product-name {
    font-size: 18px;
    font-weight: bold;
    margin: 10px 0;
}

.product-price {
    font-size: 16px;
    color: #e74c3c;
    margin: 10px 0;
}

.add-to-cart-button a {
    background-color: #3498db;
    color: white;
    padding: 10px 15px;
    border-radius: 5px;
    text-decoration: none;
}

.add-to-cart-button a:hover {
    background-color: #2980b9;
}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div  id="productID" runat="server">

    </div>
</asp:Content>
