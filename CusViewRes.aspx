<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CusViewRes.aspx.cs" Inherits="Deligo.CusViewRes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Style/CusViewRestaurant.css" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <header>
        <div class="container header-content">
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <div class="nav-links">
                <a href="CustomerHomePage.aspx"><i class="fas fa-home"></i> Home</a>
                <a href="CusViewRes.aspx"  class="active"><i class="fas fa-utensils"></i> Restaurants</a>
                <a href="AboutUs.aspx"><i class="fas fa-info-circle"></i> About Us</a>
                 <a href="CusAccount.aspx"><i class="fas fa-user"></i> Account</a>
            </div>
        </div>
    </header>

    <!-- Page Header -->
    <section class="container page-header">
        <h1 class="page-title"><i class="fas fa-utensils"></i> Our Restaurant Partners</h1>
        <div class="breadcrumb">
            <a href="CustomerHomePage.aspx">Home</a> / <span>Restaurants</span>
        </div>
    </section>

    <div class="container">
        <!-- Search Section -->
        <div class="search-section">
            <div class="search-header">
                <h2 class="search-title">Find Your Favorite Restaurant</h2>
                <div class="restaurant-count">Showing <span id="restaurant-count"><%= rptRestaurants.Items.Count %></span> restaurants</div>
            </div>
            
            <div class="search-box">
                <asp:TextBox ID="txtsearch" runat="server" class="search-input"  placeholder="Search for restaurant names..." ></asp:TextBox>
                <asp:Button ID="btnsearch" runat="server" class="search-btn" Text="Search" OnClick="btnsearch_Click" />
            </div>
        </div>

        <!-- Restaurant Grid -->
        <div class="restaurant-grid">
            <asp:Repeater ID="rptRestaurants" runat="server" OnItemCommand="rptRestaurants_ItemCommand">
                <ItemTemplate>
                    <div class="restaurant-card">
                        <div class="restaurant-img">
                            <img src='uploads/<%# Eval("res_image") %>' alt='<%# Eval("res_name") %>' />
                        </div>
                        <div class="restaurant-content">
                            <h3 class="restaurant-name"><%# Eval("res_name") %></h3>
                            <p class="restaurant-cuisine">Address: <%# Eval("res_address") %></p>
                            <p class="restaurant-description"><%# Eval("res_description") %></p>
                            <div class="restaurant-actions">
                                <asp:LinkButton 
    ID="lnkMenu" 
    runat="server" 
    CommandArgument='<%# Eval("res_id") %>' 
    OnCommand="ViewMenu_Command" 
    CssClass="btn">View Menu</asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>About Myeik-DeliGo</h3>
                    <p>We deliver fresh food & drinks from the best restaurants in Myeik directly to your doorstep. Satisfaction guaranteed!</p>
                </div>
                
                <div class="footer-section">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="CustomerHomePage.aspx">Home</a></li>
                        <li><a href="CusViewRes.aspx">Restaurants</a></li>
                        <li><a href="AboutUs.aspx">About Us</a></li>
                        <li><a href="CusAccount.aspx">Account</a></li>
                    </ul>
                </div>
                
                <div class="footer-section">
                    <h3>Contact Us</h3>
                    <p><i class="fas fa-map-marker-alt"></i> Myeik, Myanmar</p>
                    <p><i class="fas fa-phone"></i> +95 9 123 456 789</p>
                    <p><i class="fas fa-envelope"></i> support@myeik-deligo.com</p>
                </div>
            </div>
            
            <div class="footer-bottom">
                <p>&copy; 2025 Myeik-DeliGo. All rights reserved. | Privacy Policy | Terms of Service</p>
            </div>
        </div>
    </footer>
    </div>
    </form>
</body>
</html>
