<%@ Page Title="" Language="C#" MasterPageFile="~/GroupProject.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Front_End_DataDrivenHaircare.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Login</title>

  <style type="text/css">
  
  *{
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}
body{
 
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
.wrapper{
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
            width:300px;
            height:300px;
        }
.wrapper h1{
  font-size: 36px;
  text-align: center;
}
.wrapper .input-box{
  position: relative;
  width: 100%;
  height: 50px;
  
  margin: 30px 0;
}
.input-box input{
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
.input-box input::placeholder{
  color: teal;
}
.input-box i{
  position: absolute;
  right: 20px;
  top: 30%;
  transform: translate(-50%);
  font-size: 20px;

}
.wrapper .remember-forgot{
  display: flex;
  justify-content: space-between;
  font-size: 14.5px;
  margin: -15px 0 15px;
}
.remember-forgot label input{
  accent-color: gray;
  margin-right: 3px;

}
.remember-forgot a{
  color: red;
  text-decoration: none;

}
.remember-forgot a:hover{
  text-decoration: underline;
}
.wrapper .btn{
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
.wrapper .register-link{
  font-size: 14.5px;
  text-align: center;
  margin: 20px 0 15px;

}
.register-link p a{
  color: red;
  text-decoration: none;
  font-weight: 600;
}
.register-link p a:hover{
  text-decoration: underline;
}
  </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
            <!-- Login starts -->
        <div class="center-container" >
            <div class="wrapper" runat="server" style="align-content: center;">
                <div class="input-box">
                    <input type="text" placeholder="Email address" id="userName" runat="server" />
                    <i class='bx bxs-user'></i>
                </div>
                <div class="input-box">
                    <input type="password" placeholder="Password" id="passWord" runat="server" />
                    <i class='bx bxs-lock-alt'></i>
                </div>

                <div class="remember-forgot">

                    <label>
                        <asp:CheckBox ID="rememberMe" runat="server" />Remember Me</label>
                    <!-- Subjected to change  -->
                    <a href="Register.aspx">Forgot Password</a>
                </div>
                    
                <asp:Button ID="submit" runat="server" Text="Login" class="btn" OnClick="submit_Click"/>
                <div class="register-link">
                    <p>Dont have an account? <a href="Register.aspx">Register</a></p>
                </div>

                <div runat="server" id="login_Response">

                </div>

            </div>
        </div>
        
        <!-- Login Ends -->
</asp:Content>
