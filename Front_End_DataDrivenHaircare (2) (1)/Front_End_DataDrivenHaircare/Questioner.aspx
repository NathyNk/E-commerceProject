<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="Questioner.aspx.cs" Inherits="Front_End_DataDrivenHaircare.Questioner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Hair Questioner</title>
    <style>
        .containerCheckbox {
            margin: 30px;
        }

        .image {
            width: 300px;
            height: 300px;
        }

        .textColour {
            color: #366d78;
        }

        .containerButton {
            display: grid;
            padding: 0;
            grid-template-columns: repeat(2, 1fr);
            text-align: start;
            grid-column: auto;
            gap: 150px;
            margin: 50px;
        }

        .center-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: -10vh;
            min-height: 20vh;
            padding: 30px 30px;
        }

        .wrapper {
            width: 650px;
            background: transparent;
            border: 2px solid #333;
            backdrop-filter: blur(9px);
            color: black;
            border-radius: 12px;
            padding: 30px 30px;
            align-items: center;
        }

        .button {
            width: 80px;
            height: 40px;
            border-radius: 2px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!--Questioner starts-->
    <p style="text-align: center;">The questions below will help us identify the perfect products for your hair, ensuring you receive the best possible customer experience.</p>
    <div class="center-container">
        <div class="wrapper">
            <ol>
                <li>
                    <div>
                        <h6>What is your hair type?</h6>
                        <p>
                            Learn more on how you can determine your hair type. <span><a href="https://www.healthline.com/health/beauty-skin-care/types-of-hair ">READ MORE</a></span><br />
                            <span>
                                <asp:CheckBox ID="boxCoily" runat="server" />
                                Coily</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxCurly" runat="server" />
                                Curly</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxWavy" runat="server" />
                                Wavy</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxStraight" runat="server" />
                                Straight</span>
                        </p>

                    </div>
                </li>
                <li>
                    <div>
                        <h6>What is your volume?</h6>
                        <p>
                            Learn more on how you can determine your hair volume. <span><a href="https://www.livingproof.com/hair-101/what-is-hair-volume.html">READ MORE</a></span><br />
                            <span>
                                <asp:CheckBox ID="boxHighV" runat="server" />
                                High</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxMV" runat="server" />
                                Medium</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxLV" runat="server" />
                                Low</span>
                        </p>
                    </div>
                </li>
                <li>
                    <div>
                        <h6>What is your porosity?</h6>
                        <p>
                            Learn more on how you can determine your hair porosity.<span><a href=" https://theorganibrands.com/pages/hair-porosity-test?srsltid=AfmBOoqdac9A2h1mcjEWF-anPtGoRP79S5F1G-U2w0ot6b5y95bBOmEr"> READ MORE</a></span><br />
                            <span>
                                <asp:CheckBox ID="boxHP" runat="server" />
                                High</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxMP" runat="server" />
                                Medium</span>
                            <span class="containerCheckbox">
                                <asp:CheckBox ID="boxLP" runat="server" />
                                Low</span>
                        </p>

                    </div>
                </li>
            </ol>
            <div class="containerButton">
                <span style="text-align: start; margin-right: 50px; color: black; margin: auto">
                    <asp:Button ID="btnBefore" runat="server" Text="Prev" class="button" /></span>
                <span style="text-align: end; margin-right: 50px; color: black; margin: auto">
                    <asp:Button ID="btnNext" runat="server" Text="Next" class="button" OnClick="btnNext_Click" /></span>
            </div>

        <div style="text-align: end; margin-right: 50px; color: black; margin: auto">
            <asp:Button ID="btnSkip" runat="server" Text="Skip" class="button" OnClick="btnSkip_Click" />
        </div>
    </div>
    <!--Questioner Ends-->
</asp:Content>
