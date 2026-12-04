<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Deligo.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Style/Login.css" />
</head>
    <body>
        <form id="form1" runat="server">
    <div class="container">
        
        
        <div class="login-card">
            <div class="login-form">
                <div class="welcome-text">
                    <h2>Welcome Back!</h2>
                    <p>Sign in to access your account and manage your deliveries</p>
                </div>
                
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <div class="input-with-icon">
                            <i class="fas fa-envelope"></i>
                            <asp:TextBox runat="server" id="txtemail" class="form-control" placeholder="Enter your email" required></asp:TextBox>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="password">Password</label>
                        <div class="input-with-icon">
                            <i class="fas fa-lock"></i>
                            <asp:TextBox runat="server" id="txtpw" class="form-control" placeholder="Enter your password" required TextMode="password"></asp:TextBox>
                        </div>
                    </div>
                    
                  
                    <asp:Button ID="btnlogin" runat="server" CssClass="login-button" Text="Login" OnClick="btnlogin_Click" />
                    
                    
                    <div class="signup-link">
                        Don't have an account? <a href="Signup.aspx">Sign up now</a>
                    </div>
            </div>
            
            <div class="login-image">
                <div class="logo">
                    <i class="fas fa-fish bigfish"></i>
                    <h1>Myeik-DeliGo</h1>
                </div>
                <p>We deliver your packages with care and precision, anywhere in the world.</p>
                
                <div class="feature-list">
                    <div>
                        <i class="fas fa-truck"></i>
                        <span>Fast & Reliable Delivery</span>
                    </div>
                    <div>
                        <i class="fas fa-map-pin"></i>
                        <span>Real-time Package Tracking</span>
                    </div>
                    <div>
                        <i class="fas fa-tag"></i>
                        <span>Exclusive Member Discounts</span>
                    </div>
                    <div>
                        <i class="fas fa-history"></i>
                        <span>Shipping History & Records</span>
                    </div>
                    <div>
                        <i class="fas fa-shield-alt"></i>
                        <span>Secure Payment Options</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </form>

        
</body>
</html>
