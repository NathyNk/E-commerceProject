<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Front_End_DataDrivenHaircare.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Register</title>
    <style type="text/css">
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", sans-serif;
        }

        body {
            min-height: 100vh;
            background: inherit;
            background-size: cover;
            background-position: center;
        }

        .center-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: -10vh;
            min-height: 20vh;
            padding: 30px 40px;
        }

        .wrapper {
            width: 420px;
            background: transparent;
            border: 2px solid #333;
            backdrop-filter: blur(9px);
            color: goldenrod;
            border-radius: 12px;
            padding: 30px 40px;
            align-items: center;
        }

        .image {
            width: 300px;
            height: 300px;
        }

        .wrapper h1 {
            font-size: 36px;
            text-align: center;
        }

        .wrapper .input-box {
            position: relative;
            width: 100%;
            height: 50px;
            margin: 30px 0;
        }

        .input-box input {
            width: 100%;
            height: 100%;
            background: transparent;
            border: none;
            outline: none;
            border: 2px solid teal;
            border-radius: 40px;
            font-size: 16px;
            color: black;
            padding: 20px 45px 20px 20px;
        }

            .input-box input::placeholder {
                color: teal;
            }

        .input-box i {
            position: absolute;
            right: 20px;
            top: 30%;
            transform: translate(-50%);
            font-size: 20px;
        }

        .wrapper .remember-forgot {
            display: flex;
            justify-content: space-between;
            font-size: 14.5px;
            margin: -15px 0 15px;
        }

        .remember-forgot label input {
            accent-color: gray;
            margin-right: 3px;
        }

        .remember-forgot a {
            color: #fff;
            text-decoration: none;
        }

            .remember-forgot a:hover {
                text-decoration: underline;
            }

        .wrapper .btn {
            width: 100%;
            height: 45px;
            background: silver;
            border: none;
            outline: none;
            border-radius: 40px;
            box-shadow: 0 0 10px rgba(0, 0, 0, .1);
            cursor: pointer;
            font-size: 16px;
            color: #333;
            font-weight: 600;
        }

        .wrapper .register-link {
            font-size: 14.5px;
            text-align: center;
            margin: 20px 0 15px;
        }

        .register-link p a {
            color: #fff;
            text-decoration: none;
            font-weight: 600;
        }

            .register-link p a:hover {
                text-decoration: underline;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="center-container">
            <div class="wrapper">
                <h1>Register</h1>

                <div class="input-box">
                    <input type="text" placeholder="Fullname(s)" runat="server" id="fullname" />
                </div>
                <div class="input-box">
                    <input type="text" placeholder="Surname" runat="server" id="surname" />

                </div>

                <div class="input-box">
                    <input type="Date" placeholder="Date of Birth" runat="server" id="Dob" />

                </div>

                <div class="input-box">
                    <input type="Email" placeholder="Email" runat="server" id="email" />

                </div>

                <div class="input-box">
                    <input type="Number" placeholder="Cellphone Number" runat="server" id="number" />
                </div>

                <div class="input-box">
                    <input type="text" placeholder="Username" runat="server" id="username" />
                </div>

                <div class="input-box">

                    <input type="password" placeholder="Password" id="Password" runat="server" />
                    <i class='bx bxs-lock-alt'></i>
                </div>
                <div class="remember-forgot">

                    <label>
                        <asp:CheckBox ID="checkBox" runat="server" />Remember Me </label>
                </div>
                <asp:Button ID="register" runat="server" Text="Register" class="btn" OnClick="register_Click" />
                <div runat="server" id="Registration_response">

                </div>
            </div>
        </div>
</asp:Content>
