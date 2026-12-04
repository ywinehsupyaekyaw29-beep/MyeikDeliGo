<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="Deligo.Index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Myeik-DeliGo - Food Delivery</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
         * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        :root {
            --ocean-blue: #2a9d8f;
            --sand-tan: #e9c46a;
            --coral: #f4a261;
            --deep-blue: #264653;
            --seafoam: #8ecae6;
            --light-sand: #fefae0;
            --white: #ffffff;
            --dark: #264653;
        }
        
        body {
            background-color: var(--light-sand);
            color: var(--dark);
            line-height: 1.6;
        }
        
        .container-u{
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        /* Header Styles */
        header {
            background-color: var(--white);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            padding: 15px 0;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            font-size: 24px;
            font-weight: bold;
            color: var(--ocean-blue);
            display: flex;
            align-items: center;
        }
        
        .logo i {
            margin-right: 10px;
        }
        
        .nav-links {
            display: flex;
            gap: 25px;
        }
        
        .nav-links a {
            text-decoration: none;
            color: var(--dark);
            font-weight: 500;
            display: flex;
            align-items: center;
        }
        
        .nav-links a i {
            margin-right: 5px;
        }
        
        .nav-links a:hover {
            color: var(--ocean-blue);
        }
        
        .cart-icon {
            position: relative;
        }
        
        .cart-count {
            position: absolute;
            top: -8px;
            right: -8px;
            background: var(--coral);
            color: white;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        /* Hero Section */
        .hero {
            display: flex;
            align-items: center;
            padding: 60px 0;
            background: linear-gradient(to right, var(--light-sand) 50%, var(--seafoam) 50%);
        }
        
        .hero-content {
            flex: 1;
            padding-right: 50px;
        }
        
        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
            color: var(--deep-blue);
        }
        
        .hero h1 span {
            color: var(--ocean-blue);
        }
        
        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
            color: var(--deep-blue);
        }
        
        .hero-image {
            flex: 1;
            text-align: center;
        }
        
        .hero-image img {
            max-width: 100%;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }
        
        .btn {
            display: inline-block;
            padding: 14px 30px;
            background: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
        }
        
        .btn:hover {
            background: var(--deep-blue);
            transform: translateY(-3px);
            box-shadow: 0 10px 20px rgba(42, 157, 143, 0.3);
        }
        
        .btn-outline {
            background: transparent;
            border: 2px solid var(--ocean-blue);
            color: var(--ocean-blue);
            margin-left: 15px;
        }
        
        .btn-outline:hover {
            background: var(--ocean-blue);
            color: white;
        }
        
        /* Search Section */
        .search-section {
            background: var(--white);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            margin-top: -40px;
            position: relative;
            z-index: 10;
        }
        
        .search-bar {
            display: flex;
            gap: 15px;
        }
        
        .search-input {
            flex: 1;
            padding: 16px 20px;
            border: 2px solid #eee;
            border-radius: 10px;
            font-size: 16px;
            outline: none;
        }
        
        .search-input:focus {
            border-color: var(--ocean-blue);
        }
        
        .search-btn {
            padding: 0 30px;
            background: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
        }
        
        /* Section Styles */
        section {
            padding: 60px 0;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }
        
        .section-title {
            font-size: 32px;
            color: var(--deep-blue);
            position: relative;
            padding-bottom: 10px;
        }
        
        .section-title:after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: var(--ocean-blue);
            margin-top: 10px;
        }
        
        .view-all {
            color: var(--ocean-blue);
            text-decoration: none;
            font-weight: 600;
            display: flex;
            align-items: center;
        }
        
        .view-all i {
            margin-left: 5px;
            transition: transform 0.3s;
        }
        
        .view-all:hover i {
            transform: translateX(5px);
        }
        
        /* Restaurant and Dish Cards */
        .card-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }
        
        .card {
            background: var(--white);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            cursor: pointer;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .card-img {
            height: 180px;
            overflow: hidden;
            position: relative;
        }
        
        .card-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .card:hover .card-img img {
            transform: scale(1.1);
        }
        
        .card-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: var(--coral);
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .delivery-time {
            position: absolute;
            bottom: 15px;
            left: 15px;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .card-content {
            padding: 20px;
        }
        
        .card h3 {
            margin-bottom: 10px;
            font-size: 20px;
            color: var(--deep-blue);
        }
        
        .card p {
            color: var(--deep-blue);
            margin-bottom: 15px;
            font-size: 15px;
        }
        
        .rating {
            display: flex;
            align-items: center;
            color: var(--sand-tan);
            margin-bottom: 10px;
        }
        
        .rating span {
            color: var(--dark);
            margin-left: 5px;
            font-weight: 500;
        }
        
        .price {
            font-weight: 600;
            color: var(--deep-blue);
            font-size: 18px;
        }
        
        /* How it Works Section */
        .how-it-works {
            background: var(--white);
        }
        
        .steps {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            text-align: center;
        }
        
        .step {
            padding: 30px 20px;
            border-radius: 15px;
            background: var(--light-sand);
            transition: transform 0.3s;
        }
        
        .step:hover {
            transform: translateY(-10px);
        }
        
        .step-icon {
            width: 80px;
            height: 80px;
            background: var(--ocean-blue);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            margin: 0 auto 20px;
        }
        
        .step h3 {
            margin-bottom: 15px;
            font-size: 20px;
            color: var(--deep-blue);
        }
        
        .step p {
            color: var(--deep-blue);
        }
        
        /* App Download Section */
        .app-download {
            background: linear-gradient(to right, var(--ocean-blue), var(--deep-blue));
            color: white;
            text-align: center;
            padding: 80px 0;
        }
        
        .app-download h2 {
            font-size: 36px;
            margin-bottom: 20px;
        }
        
        .app-download p {
            font-size: 18px;
            max-width: 600px;
            margin: 0 auto 40px;
        }
        
        .app-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
        }
        
        .app-btn {
            display: flex;
            align-items: center;
            background: rgba(255, 255, 255, 0.2);
            padding: 15px 30px;
            border-radius: 10px;
            color: white;
            text-decoration: none;
            transition: background 0.3s;
        }
        
        .app-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        
        .app-btn i {
            font-size: 30px;
            margin-right: 15px;
        }
        
        .app-btn span {
            display: block;
            text-align: left;
        }
        
        .app-btn span:first-child {
            font-size: 12px;
        }
        
        .app-btn span:last-child {
            font-size: 18px;
            font-weight: 600;
        }
        
        /* Footer */
        footer {
            background: var(--deep-blue);
            color: var(--white);
            padding: 60px 0 20px;
        }
        
        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
            margin-bottom: 40px;
        }
        
        .footer-section h3 {
            margin-bottom: 20px;
            font-size: 18px;
            position: relative;
            padding-bottom: 10px;
        }
        
        .footer-section h3:after {
            content: '';
            display: block;
            width: 40px;
            height: 3px;
            background: var(--ocean-blue);
            margin-top: 10px;
        }
        
        .footer-section ul {
            list-style: none;
        }
        
        .footer-section ul li {
            margin-bottom: 12px;
        }
        
        .footer-section ul li a {
            color: #ddd;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-section ul li a:hover {
            color: var(--seafoam);
        }
        
        .footer-section p {
            color: #ddd;
            margin-bottom: 15px;
        }
        
        .social-links {
            display: flex;
            gap: 15px;
        }
        
        .social-links a {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            color: var(--white);
            transition: background 0.3s;
        }
        
        .social-links a:hover {
            background: var(--ocean-blue);
        }
        
        .footer-bottom {
            text-align: center;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #ddd;
            font-size: 14px;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .hero {
                flex-direction: column;
                text-align: center;
                padding: 40px 0;
            }
            
            .hero-content {
                padding-right: 0;
                margin-bottom: 30px;
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .search-bar {
                flex-direction: column;
            }
            
            .section-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .app-buttons {
                flex-direction: column;
                align-items: center;
            }
        }
        /* Login Modal Styles */
        .login-modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.7);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }
        
        .modal-content {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            width: 350px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
        }
        
        .modal-content h2 {
            margin-top: 0;
            color: #2c3e50;
        }
        
        .modal-content p {
            margin: 20px 0;
            color: #7f8c8d;
        }
        
        .modal-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .modal-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        
        .modal-btn.login {
            background-color: #e74c3c;
            color: white;
        }
        
        .modal-btn.cancel {
            background-color: #ecf0f1;
            color: #7f8c8d;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <header>
        <div class="container header-content">
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <div class="nav-links">
                <a href="CustomerHomePage.aspx"  class="active"><i class="fas fa-home"></i> Home</a>
                <a href="CusViewRes.aspx"><i class="fas fa-utensils"></i> Restaurants</a>
                <a href="AboutUs.aspx"><i class="fas fa-info-circle"></i> About Us</a>
                 <a href="CusAccount.aspx"><i class="fas fa-user"></i> Login</a>
            </div>
        </div>
    </header>

    <!-- Login Modal -->
    <div class="login-modal" id="loginModal">
        <div class="modal-content">
            <h2>Login Required</h2>
            <p>Please log in to access this feature.</p>
            <div class="modal-buttons">
                <button class="modal-btn login" onclick="redirectToLogin()">Login Now</button>
            </div>
        </div>
    </div>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container" style="display: flex; align-items: center;">
            <div class="hero-content">
                <h1>Fresh food <span>delivered</span> to your door</h1>
                <p>Experience the taste of the coast with our seafood and fresh cuisine delivery service. Enjoy restaurant-quality meals from the comfort of your home.</p>
                <div>
                    <a href="#" class="btn">Order Now</a>
                    <a href="#" class="btn btn-outline">See Restaurants</a>
                </div>
            </div>
            <div class="hero-image">
                <img src="https://images.unsplash.com/photo-1559715745-e1b33a271c8f?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="Seafood Dish">
            </div>
        </div>
    </section>


    <!-- Featured Restaurants -->
    <section class="container-u">
        <div class="section-header">
            <h2 class="section-title">Restaurants</h2>
            <a href="CusViewRes.aspx" class="view-all">View All <i class="fas fa-chevron-right"></i></a>
        </div>
        <div class="card-container">
            <asp:Repeater ID="rptRestaurants" runat="server">
    <ItemTemplate>
        <div class="card">
            <div class="card-img">
                <img src='uploads/<%# Eval("res_image") %>' alt="Restaurant" />
            </div>
            <div class="card-content">
                <h3><%# Eval("res_name") %></h3>
                <p>Address: <%# Eval("res_address") %></p>
                <p>Open Time: <%# Eval("res_oc") %></p>
                <p style='<%# Eval("res_oc").ToString() == "True" ? "color:green; font-family:Poppins, sans-serif; font-weight: bold; font-size: 20px;" : "color:red; font-family:Poppins, sans-serif; font-weight: bold; font-size: 20px;" %>'>
                    <%# Eval("res_oc").ToString() == "True" ? "Open" : "Close" %>
                </p>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>
        </div>
    </section>

    <!-- Popular Dishes -->
    <section class="container-u">
        <div class="section-header">
            <h2 class="section-title">Food & Drinks</h2>
        </div>
        <div class="card-container">
            <!-- Dish Cards -->
                <asp:Repeater ID="rptMenuItems" runat="server">
    <ItemTemplate>
        <div class="card">
            <div class="card-img">
                <img src='uploads/<%# Eval("Itemimg") %>' alt='<%# Eval("ItemName") %>' />
            </div>
            <div class="card-content">
                <h3><%# Eval("ItemName") %></h3>
                <p><%# Eval("ItemDesc") %></p>
                <p><%# Eval("res_name") %></p>
                <div class="price"><%# Eval("Itemprice") %> MMK</div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

            </div>
</section>

    <!-- How it Works -->
    <section class="how-it-works">
        <div class="container">
            <div class="section-header">
                <h2 class="section-title">How It Works</h2>
            </div>
            <div class="steps">
                <div class="step">
                    <div class="step-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <h3>Choose Restaurant</h3>
                    <p>Enter your restaurant to order Food & Drinks.</p>
                </div>
                <div class="step">
                    <div class="step-icon">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <h3>Select Food</h3>
                    <p>Browse hundreds of menus from restaurant and choose your favorite dishes.</p>
                </div>
                <div class="step">
                    <div class="step-icon">
                        <i class="fas fa-truck"></i>
                    </div>
                    <h3>Delivery</h3>
                    <p>Get your food delivered quickly to your doorstep by our reliable delivery partners.</p>
                </div>
            </div>
        </div>
    </section>

   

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
    </form>
    <script>
        // Get modal elements
        const loginModal = document.getElementById('loginModal');
        const loginLink = document.getElementById('login-link');
        const loginBtn = loginModal.querySelector('.modal-btn.login');


        // Function to show login modal
        function showLoginModal() {
            loginModal.style.display = 'flex';
        }

        // Function to close login modal
        function closeModal() {
            loginModal.style.display = 'none';
        }

        // Function to redirect to login page
        function redirectToLogin() {
            window.location.href = 'Login.aspx';
        }

        // Event listeners for modal buttons
        loginBtn.addEventListener('click', redirectToLogin);

        // Close modal if user clicks outside the modal content
        window.addEventListener('click', function(event) {
            if (event.target === loginModal) {
                closeModal();
            }
        });

        // Show modal when any interactive element is clicked (except the login link)
        document.addEventListener('DOMContentLoaded', function() {
            const interactiveElements = document.querySelectorAll(
                'a, button, .card, .btn, .search-btn, .cart-icon'
            );

            interactiveElements.forEach(element => {
                // Skip login link itself to avoid recursion
                if (element !== loginLink) {
                    element.addEventListener('click', function(e) {
                        e.preventDefault(); // Prevent default behavior
                        showLoginModal();
                    });
        }
        });
        });

            
    </script>
</body>
</html>
