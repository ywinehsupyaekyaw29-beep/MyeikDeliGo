<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="Deligo.AboutUs" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us - Myeik-DeliGo</title>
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
            --light-gray: #f5f7f9;
            --gray: #dfe4ea;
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
        
        .nav-links a.active {
            color: var(--ocean-blue);
            font-weight: 600;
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
        
        /* Page Header */
        .page-header {
            padding: 60px 0 30px;
            text-align: center;
            background: linear-gradient(to right, var(--seafoam), var(--ocean-blue));
            color: white;
            margin-bottom: 40px;
            border-radius: 0 0 20px 20px;
        }
        
        .page-title {
            font-size: 42px;
            margin-bottom: 15px;
        }
        
        .page-subtitle {
            font-size: 18px;
            max-width: 700px;
            margin: 0 auto;
            opacity: 0.9;
        }
        
        .breadcrumb {
            display: flex;
            justify-content: center;
            gap: 10px;
            color: rgba(255, 255, 255, 0.8);
            margin-top: 20px;
        }
        
        .breadcrumb a {
            color: white;
            text-decoration: none;
        }
        
        .breadcrumb span {
            color: rgba(255, 255, 255, 0.8);
        }
        
        /* Mission Section - FIXED ALIGNMENT */
        .mission-section {
            display: flex;
            align-items: center;
            gap: 50px;
            margin-bottom: 60px;
        }
        
        .mission-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center; /* This centers content vertically */
        }
        
        .mission-image {
            flex: 1;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .mission-image img {
            width: 100%;
            height: auto;
            display: block;
        }
        
        .section-title {
            font-size: 32px;
            color: var(--deep-blue);
            margin-bottom: 20px;
            position: relative;
            padding-bottom: 15px;
        }
        
        .section-title:after {
            content: '';
            display: block;
            width: 60px;
            height: 4px;
            background: var(--ocean-blue);
            position: absolute;
            bottom: 0;
            left: 0;
        }
        
        .mission-text {
            font-size: 17px;
            text-align: justify;
            line-height: 1.8;
            margin-bottom: 25px;
            color: var(--dark);
        }
        
        /* Values Section */
        .values-section {
            background: var(--white);
            padding: 60px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            margin-bottom: 60px;
        }
        
        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }
        
        .value-card {
            text-align: center;
            padding: 30px 20px;
            border-radius: 10px;
            background: var(--light-sand);
            transition: transform 0.3s;
        }
        
        .value-card:hover {
            transform: translateY(-5px);
        }
        
        .value-icon {
            width: 70px;
            height: 70px;
            background: var(--ocean-blue);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            margin: 0 auto 20px;
        }
        
        .value-title {
            font-size: 20px;
            color: var(--deep-blue);
            margin-bottom: 15px;
        }
        
        .value-description {
            color: var(--dark);
        }
        
        /* Team Section */
        .team-section {
            margin-bottom: 60px;
        }
        
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-top: 40px;
        }
        
        .team-member {
            text-align: center;
            background: var(--white);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s;
        }
        
        .team-member:hover {
            transform: translateY(-5px);
        }
        
        .member-image {
            height: 250px;
            overflow: hidden;
        }
        
        .member-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }
        
        .team-member:hover .member-image img {
            transform: scale(1.1);
        }
        
        .member-info {
            padding: 20px;
        }
        
        .member-name {
            font-size: 20px;
            color: var(--deep-blue);
            margin-bottom: 5px;
        }
        
        .member-role {
            color: var(--ocean-blue);
            margin-bottom: 15px;
            font-weight: 500;
            font-size: 16px;
        }
        
        .member-description {
            color: var(--dark);
            margin-bottom: 15px;
            font-size: 15px;
        }
        
        .social-links {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        
        .social-links a {
            width: 36px;
            height: 36px;
            background: var(--light-gray);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--dark);
            transition: all 0.3s;
        }
        
        .social-links a:hover {
            background: var(--ocean-blue);
            color: white;
        }
        
        /* Stats Section */
        .stats-section {
            background: linear-gradient(to right, var(--ocean-blue), var(--deep-blue));
            color: white;
            padding: 80px 0;
            border-radius: 15px;
            margin-bottom: 60px;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            text-align: center;
        }
        
        .stat-item {
            padding: 20px;
        }
        
        .stat-number {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .stat-label {
            font-size: 18px;
            opacity: 0.9;
        }
        
        /* CTA Section */
        .cta-section {
            background: var(--white);
            padding: 60px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.05);
            text-align: center;
            margin-bottom: 60px;
        }
        
        .cta-title {
            font-size: 32px;
            color: var(--deep-blue);
            margin-bottom: 20px;
        }
        
        .cta-text {
            font-size: 18px;
            color: var(--dark);
            max-width: 700px;
            margin: 0 auto 30px;
        }
        
        .btn {
            display: inline-block;
            padding: 15px 30px;
            background: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
        }
        
        .btn:hover {
            background: var(--deep-blue);
            transform: translateY(-3px);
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
        
        /* Footer */
        footer {
            background: var(--deep-blue);
            color: var(--white);
            padding: 60px 0 20px;
        }
        
        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 100px;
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
        
        .footer-social-links {
            display: flex;
            gap: 15px;
        }
        
        .footer-social-links a {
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
        
        .footer-social-links a:hover {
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
        @media (max-width: 968px) {
            .mission-section {
                flex-direction: column;
            }
            
            .mission-image, .mission-content {
                flex: none;
                width: 100%;
            }
            
            .btn-outline {
                margin-left: 0;
                margin-top: 15px;
            }
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .page-title {
                font-size: 32px;
            }
            
            .section-title {
                font-size: 28px;
            }
            
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .stat-number {
                font-size: 36px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <!-- Header -->
    <header>
        <div class="container header-content">
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <div class="nav-links">
                <a href="CustomerHomePage.aspx" ><i class="fas fa-home"></i> Home</a>
                <a href="CusViewRes.aspx"><i class="fas fa-utensils"></i> Restaurants</a>
                <a href="AboutUs.aspx" class="active"><i class="fas fa-info-circle"></i> About Us</a>
                <a href="CusAccount.aspx"><i class="fas fa-user"></i> Account</a>
            </div>
        </div>
    </header>

  

    <div class="container-u">
        <!-- Mission Section - FIXED ALIGNMENT -->
        <section class="mission-section">
            <div class="mission-content">
                <h2 class="section-title">Our Mission</h2>
                <p class="mission-text">At Myeik-DeliGo, we believe that everyone deserves to experience the fresh, vibrant flavors of coastal cuisine, no matter where they are. Our mission is to connect food lovers with the best seaside restaurants, delivering an authentic taste of the coast directly to your door.</p>
                <p class="mission-text">Founded in 2018, Myeik-DeliGo began as a small startup in Myeik, Myanmar. Today, we partner with over 200 restaurants across coastal cities, serving thousands of customers who share our passion for quality seafood and beach-inspired dishes.</p>
                <div>
                    <a href="CusView Res" class="btn">Explore Restaurants</a>
                    <a href="https://mail.google.com/mail/?view=cm&fs=1&to=thetlwinoo7869@gmail.com&su=MingalarBar" class="btn btn-outline">Contact Us</a>
                </div>
            </div>
            <div class="mission-image">
                <img src="https://images.unsplash.com/photo-1467003909585-2f8a72700288?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80" alt="Myeik-DeliGo Team">
            </div>
        </section>

        <!-- Values Section -->
        <section class="values-section">
            <h2 class="section-title" style="text-align: center;">Our Values</h2>
            <div class="values-grid">
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-heart"></i>
                    </div>
                    <h3 class="value-title">Quality</h3>
                    <p class="value-description">We partner only with restaurants that meet our high standards for ingredient quality and preparation.</p>
                </div>
                
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-shipping-fast"></i>
                    </div>
                    <h3 class="value-title">Fast Delivery</h3>
                    <p class="value-description">Our efficient delivery system ensures your food arrives fresh and hot, exactly when you want it.</p>
                </div>
                
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <h3 class="value-title">Sustainability</h3>
                    <p class="value-description">We prioritize eco-friendly packaging and support restaurants that practice sustainable sourcing.</p>
                </div>
                
                <div class="value-card">
                    <div class="value-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3 class="value-title">Community</h3>
                    <p class="value-description">We're committed to supporting local coastal communities and the restaurants that define them.</p>
                </div>
            </div>
        </section>

        <!-- Team Section -->
       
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
    </form>
</body>
</html>
