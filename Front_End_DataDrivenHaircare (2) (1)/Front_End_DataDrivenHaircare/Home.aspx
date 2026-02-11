<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Front_End_DataDrivenHaircare.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Home(Normal)</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Deal Start -->
    <div class="container-fluid py-5">
        <div class="container">
            <div class="mx-auto text-center wow fadeIn" data-wow-delay="0.1s" style="max-width: 600px;">
                <h1 class="text-primary mb-3"><span class="fw-light text-dark">Our Natural</span> Hair Products</h1>
                <p class="mb-5">
                    Strong, Healthy and beautiful hair for everyone 
                                empowered by technology through Data Driven Hair Care.
                </p>
            </div>
            <div class="row g-4">
                <div class="col-md-6 col-lg-3 wow fadeIn" data-wow-delay="0.1s">
                    <div class="product-item text-center border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://www.distacart.com/cdn/shop/products/Iz9DWTiH4c_1280x.jpg?v=1633055815" alt="" />
                        <div class="mb-2">
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small>(99)</small>
                        </div>
                        <a href="#" class="h6 d-inline-block mb-2">Dove Shampoo</a>
                        <h5 class="text-primary mb-3">R70.00</h5>
                        <a href="Login.aspx" class="btn btn-outline-primary px-3">Add To Cart</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3 wow fadeIn" data-wow-delay="0.3s">
                    <div class="product-item text-center border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://st4allthings4p4ci.blob.core.windows.net/allthingshair/allthingshair/wp-content/uploads/sites/12/2018/08/tresemme-extra-hold-hairspray-front-300x300.jpg" alt="" />
                        <div class="mb-2">
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small>(99)</small>
                        </div>
                        <a href="#" class="h6 d-inline-block mb-2">TRESemme Spray</a>
                        <h5 class="text-primary mb-3">R130.34</h5>
                        <a href="Login.aspx" class="btn btn-outline-primary px-3">Add To Cart</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3 wow fadeIn" data-wow-delay="0.5s">
                    <div class="product-item text-center border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://m.media-amazon.com/images/I/51iszoOKxuL.jpg" alt="" />
                        <div class="mb-2">
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small>(99)</small>
                        </div>
                        <a href="#" class="h6 d-inline-block mb-2">Shea Moisture Conditioner</a>
                        <h5 class="text-primary mb-3">R178.80</h5>
                        <a href="Login.aspx" class="btn btn-outline-primary px-3">Add To Cart</a>
                    </div>
                </div>
                <div class="col-md-6 col-lg-3 wow fadeIn" data-wow-delay="0.7s">
                    <div class="product-item text-center border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://cdn.sanity.io/images/4nopozul/tresemme-staging-us/401c4034dbc8599071c44f36353fe94330aee7f1-2880x2880.png?w=800&h=800&fit=fill&auto=format&q=80&bg=fff" alt="" />
                        <div class="mb-2">
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small class="fa fa-star text-primary"></small>
                            <small>(99)</small>
                        </div>
                        <a href="#" class="h6 d-inline-block mb-2">TRESemme hair-Oil</a>
                        <h5 class="text-primary mb-3">R245.50</h5>
                        <a href="Login.aspx" class="btn btn-outline-primary px-3">Add To Cart</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Deal End -->

    <!-- Blog Start -->
    <!-- Place wash day hacks , how to maintain hair ,ptotective hairstyles -->

    <div class="container-fluid deal bg-primary my-5 py-5">
        <div class="container">
            <div class="mx-auto text-center wow fadeIn" data-wow-delay="0.1s" style="max-width: 600px;">
                <h1 class="text-primary mb-3"><span class="fw-light text-dark">From Our</span> Blog Articles</h1>

            </div>
            <div class="row g-4">
                <div class="col-md-6 col-lg-4 wow fadeIn" data-wow-delay="0.1s">
                    <div class="blog-item border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://www.wikihow.com/images/thumb/e/e4/How-Often-Should-Black-Hair-Be-Washed-Step-1.jpg/v4-460px-How-Often-Should-Black-Hair-Be-Washed-Step-1.jpg.webp" alt="" />
                        <a href="#" class="h5 lh-base d-inline-block">Wash Day Tips</a>
                        <p style="color: black;">
                            The best way you can get healthy, well moisturized, shiny, and even longer hair is by having an effective wash day routine.
                            No matter how much we don't look forward to our hair wash days, the truth is that having a dirty and unhealthy hair can only lead to stunned hair growth and length.
                        </p>
                        <a href="https://www.benaturalgirl.com/blogs/beauty/a-step-by-step-wash-day-routine-for-your-natural-hair?srsltid=AfmBOork0jUlPD1sy3P5ejawCGKvgI0QnSpocp7JybUGfr-V1EdVjXNi" class="btn btn-outline-primary px-3">Read More</a>

                    </div>
                </div>

                <div class="col-md-6 col-lg-4 wow fadeIn" data-wow-delay="0.3s">
                    <div class="blog-item border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://i0.wp.com/mykoilyhair.com/wp-content/uploads/2023/02/WhatsApp-Image-2023-02-13-at-19.14.03-2-2.jpeg?fit=474%2C539&ssl=1" alt="" />
                        <a href="#" class="h5 lh-base d-inline-block">Protective Hair Styles Ideas</a>
                        <p style="color: black;">
                            Clean hair and scalp is the first step to achieving quality results with your protective style.
                                                Now as low maintenance as the concept of protective styling sounds, it does not exactly mean you can just leave your hair in a style and abandon it.
                        </p>
                        <a href="https://sofnfreenaturals.com/blogs/news/10-best-natural-hair-protective-hairstyles-for-men?srsltid=AfmBOooCLhnwJSL4iksnvGwAW4QLR6_RdzN-uNjEN4MmJ1PJpoBZzFoi" class="btn btn-outline-primary px-3">Read More</a>

                    </div>
                </div>

                <div class="col-md-6 col-lg-4 wow fadeIn" data-wow-delay="0.5s">
                    <div class="blog-item border h-100 p-4">
                        <img class="img-fluid mb-4" src="https://images.squarespace-cdn.com/content/v1/5b1197950dbda3b277deeee2/762d4f77-384b-42ec-8803-59b4f9e0836a/naturallykrista_lengthretention_tips.jpg" alt="" />
                        <a href="#" class="h5 lh-base d-inline-block">Length Retantion Tips</a>
                        <p style="color: black;">You are more likely to see great growth results if you retain length, not speed up hair growth. If you were able to accelerate the growth of your hair, but you’re not taking care of the ends, you’ll get nowhere fast.</p>
                        <a href="https://www.styledomination.com/beauty/how-to-retain-hair-length/" class="btn btn-outline-primary px-3">Read More</a>
                    </div>
                </div>

            </div>
        </div>
    </div>
    <!-- Blog End -->
</asp:Content>
