<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="AboutProduct.aspx.cs" Inherits="Front_End_DataDrivenHaircare.AboutProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    .container {
        display: grid;
        grid-template-columns: auto auto;
        gap: 0px;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid py-5">
    <div class="container" runat="server">
        <div class="row g-5 align-items-center">
        <div id="aboutImage" runat="server"> 
        </div>
        <div id="aboutProd" runat="server">

        </div>
        <div runat="server"><p></p></div>
        <div runat="server">
        <asp:Button runat="server" Text="Button" OnClick="Unnamed1_Click" />

       </div>

        </div>
        </div>
        </div>
</asp:Content>
