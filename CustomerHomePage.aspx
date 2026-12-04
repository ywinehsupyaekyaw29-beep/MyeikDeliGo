<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="CustomerHomePage.aspx.cs"
    Inherits="Deligo.CustomerHomePage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Customer Home Page - Myeik-DeliGo</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0" />

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>

        /* =========================================================
           RESET
        ========================================================= */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI',
                         Tahoma,
                         Geneva,
                         Verdana,
                         sans-serif;
        }


        /* =========================================================
           COLORS
        ========================================================= */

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


        /* =========================================================
           BODY
        ========================================================= */

        body {

            background: var(--light-sand);

            color: var(--dark);

            line-height: 1.6;

        }


        a {

            text-decoration: none;

        }


        /* =========================================================
           CONTAINER
        ========================================================= */

        .container {

            width: 100%;

            max-width: 1200px;

            margin: 0 auto;

            padding: 0 20px;

        }


        /* =========================================================
           HEADER
        ========================================================= */

        header {

            background: var(--white);

            box-shadow:
                0 2px 10px rgba(0,0,0,0.08);

            padding: 15px 0;

            position: sticky;

            top: 0;

            z-index: 1000;

        }


        .header-content {

            display: flex;

            justify-content: space-between;

            align-items: center;

        }


        /* =========================================================
           LOGO
        ========================================================= */

        .logo {

            display: flex;

            align-items: center;

            color: var(--ocean-blue);

            font-size: 24px;

            font-weight: bold;

        }


        .logo i {

            margin-right: 10px;

        }


        /* =========================================================
           NAVIGATION
        ========================================================= */

        .nav-links {

            display: flex;

            align-items: center;

            gap: 25px;

        }


        .nav-links a {

            color: var(--dark);

            font-size: 15px;

            font-weight: 500;

            display: flex;

            align-items: center;

            transition: 0.3s;

        }


        .nav-links a i {

            margin-right: 6px;

        }


        .nav-links a:hover,

        .nav-links a.active {

            color: var(--ocean-blue);

        }


        /* =========================================================
           HERO
        ========================================================= */

        .hero {

            background:
                linear-gradient(
                    to right,
                    var(--light-sand) 50%,
                    var(--seafoam) 50%
                );

            padding: 60px 0;

        }


        .hero-inner {

            display: flex;

            align-items: center;

            gap: 45px;

        }


        .hero-content {

            flex: 1;

        }


        .hero-content h1 {

            font-size: 48px;

            line-height: 1.2;

            color: var(--deep-blue);

            margin-bottom: 20px;

        }


        .hero-content h1 span {

            color: var(--ocean-blue);

        }


        .hero-content p {

            font-size: 17px;

            color: var(--deep-blue);

            margin-bottom: 30px;

            max-width: 580px;

        }


        /* =========================================================
           HERO BUTTONS
        ========================================================= */

        .hero-buttons {

            display: flex;

            gap: 12px;

        }


        .btn {

            display: inline-flex;

            align-items: center;

            justify-content: center;

            padding: 13px 28px;

            background: var(--ocean-blue);

            color: white;

            border-radius: 30px;

            font-size: 15px;

            font-weight: 600;

            transition: 0.3s;

        }


        .btn i {

            margin-right: 8px;

        }


        .btn:hover {

            background: var(--deep-blue);

            transform: translateY(-3px);

        }


        .btn-outline {

            background: transparent;

            border: 2px solid var(--ocean-blue);

            color: var(--ocean-blue);

        }


        .btn-outline:hover {

            background: var(--ocean-blue);

            color: white;

        }


        /* =========================================================
           HERO IMAGE
        ========================================================= */

        .hero-image {

            flex: 1;

            text-align: center;

        }


        .hero-image img {

            width: 100%;

            max-width: 530px;

            height: 350px;

            object-fit: cover;

            border-radius: 20px;

            box-shadow:
                0 18px 40px rgba(0,0,0,0.15);

        }


        /* =========================================================
           SECTION
        ========================================================= */

        .section {

            padding: 65px 0;

        }


        .section-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 30px;

        }


        .section-title {

            font-size: 32px;

            color: var(--deep-blue);

            padding-bottom: 8px;

        }


        .section-title::after {

            content: "";

            display: block;

            width: 55px;

            height: 4px;

            background: var(--ocean-blue);

            border-radius: 5px;

            margin-top: 8px;

        }


        .view-all {

            display: flex;

            align-items: center;

            gap: 7px;

            color: var(--ocean-blue);

            font-size: 15px;

            font-weight: 600;

        }


        .view-all i {

            transition: 0.3s;

        }


        .view-all:hover i {

            transform: translateX(5px);

        }


        /* =========================================================
           CARD CONTAINER
           
           IMPORTANT:
           ONLY 3 CARDS PER ROW
        ========================================================= */

        .card-container {

            display: grid;

            grid-template-columns:
                repeat(3, minmax(0, 1fr));

            gap: 25px;

        }


        /* =========================================================
           CARD LINK
        ========================================================= */

        .card-link {

            display: block;

            width: 100%;

            color: inherit;

            text-decoration: none;

            border: none;

            background: transparent;

            padding: 0;

            text-align: left;

        }


        /* =========================================================
           CARD
        ========================================================= */

        .card {

            background: white;

            border-radius: 15px;

            overflow: hidden;

            box-shadow:
                0 5px 15px rgba(0,0,0,0.08);

            transition: 0.3s ease;

            cursor: pointer;

            height: 100%;

        }


        .card:hover {

            transform: translateY(-6px);

            box-shadow:
                0 12px 28px rgba(0,0,0,0.15);

        }


        /* =========================================================
           CARD IMAGE
        ========================================================= */

        .card-img {

            width: 100%;

            height: 190px;

            overflow: hidden;

            background: #eeeeee;

        }


        .card-img img {

            width: 100%;

            height: 100%;

            object-fit: cover;

            transition:
                transform 0.5s ease;

        }


        .card:hover
        .card-img img {

            transform: scale(1.08);

        }


        /* =========================================================
           CARD CONTENT
        ========================================================= */

        .card-content {

            padding: 18px;

        }


        .card-content h3 {

            color: var(--deep-blue);

            font-size: 20px;

            margin-bottom: 10px;

            white-space: nowrap;

            overflow: hidden;

            text-overflow: ellipsis;

        }


        .card-content p {

            color: #637276;

            font-size: 14px;

            margin-bottom: 8px;

        }


        .card-content p i {

            width: 18px;

            color: var(--ocean-blue);

        }


        /* =========================================================
           RESTAURANT STATUS
        ========================================================= */

        .status {

            font-size: 15px !important;

            font-weight: bold;

            margin-top: 10px;

        }


        .status-open {

            color: #28a745 !important;

        }


        .status-close {

            color: #dc3545 !important;

        }


        /* =========================================================
           FOOD RESTAURANT NAME
        ========================================================= */

        .restaurant-name {

            color: var(--ocean-blue) !important;

            font-weight: 600;

        }


        /* =========================================================
           FOOD PRICE
        ========================================================= */

        .price {

            color: var(--ocean-blue);

            font-size: 18px;

            font-weight: bold;

            margin-top: 12px;

        }


        /* =========================================================
           HOW IT WORKS
        ========================================================= */

        .how-it-works {

            background: white;

            padding: 70px 0;

        }


        .steps {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 28px;

        }


        .step {

            text-align: center;

            padding: 30px 20px;

            background: var(--light-sand);

            border-radius: 15px;

            transition: 0.3s;

        }


        .step:hover {

            transform: translateY(-7px);

        }


        .step-icon {

            width: 75px;

            height: 75px;

            margin:
                0 auto 18px;

            background:
                var(--ocean-blue);

            color: white;

            border-radius: 50%;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 28px;

        }


        .step h3 {

            color: var(--deep-blue);

            margin-bottom: 10px;

        }


        .step p {

            color: #637276;

            font-size: 14px;

        }


        /* =========================================================
           FOOTER
        ========================================================= */

        footer {

            background: var(--deep-blue);

            color: white;

            padding: 55px 0 20px;

        }


        .footer-content {

            display: grid;

            grid-template-columns:
                1.3fr 1fr 1.2fr;

            gap: 60px;

            margin-bottom: 35px;

        }


        .footer-section h3 {

            font-size: 18px;

            margin-bottom: 18px;

        }


        .footer-section h3::after {

            content: "";

            display: block;

            width: 40px;

            height: 3px;

            background:
                var(--ocean-blue);

            margin-top: 8px;

        }


        .footer-section p {

            color: #ddd;

            font-size: 14px;

            margin-bottom: 10px;

        }


        .footer-section ul {

            list-style: none;

        }


        .footer-section ul li {

            margin-bottom: 10px;

        }


        .footer-section ul li a {

            color: #ddd;

            font-size: 14px;

        }


        .footer-section ul li a:hover {

            color: var(--seafoam);

        }


        .footer-section i {

            margin-right: 7px;

        }


        .footer-bottom {

            border-top:
                1px solid rgba(255,255,255,0.1);

            padding-top: 18px;

            text-align: center;

            color: #ccc;

            font-size: 13px;

        }


        /* =========================================================
           RESPONSIVE - TABLET
        ========================================================= */

        @media (max-width: 1000px) {

            .card-container {

                grid-template-columns:
                    repeat(2, minmax(0, 1fr));

            }


            .hero-content h1 {

                font-size: 40px;

            }

        }


        /* =========================================================
           RESPONSIVE - MOBILE
        ========================================================= */

        @media (max-width: 768px) {

            .header-content {

                flex-direction: column;

                gap: 15px;

            }


            .nav-links {

                gap: 15px;

                flex-wrap: wrap;

                justify-content: center;

            }


            .hero {

                background:
                    var(--light-sand);

            }


            .hero-inner {

                flex-direction: column;

                text-align: center;

            }


            .hero-content p {

                margin-left: auto;

                margin-right: auto;

            }


            .hero-buttons {

                justify-content: center;

                flex-wrap: wrap;

            }


            .card-container {

                grid-template-columns: 1fr;

            }


            .steps {

                grid-template-columns: 1fr;

            }


            .footer-content {

                grid-template-columns: 1fr;

                gap: 30px;

            }

        }


        /* =========================================================
           SMALL MOBILE
        ========================================================= */

        @media (max-width: 500px) {

            .container {

                padding: 0 15px;

            }


            .hero-content h1 {

                font-size: 32px;

            }


            .section-title {

                font-size: 27px;

            }


            .card-img {

                height: 200px;

            }

        }

    </style>

</head>


<body>

<form id="form1" runat="server">


    <!-- =========================================================
         HEADER
    ========================================================= -->

    <header>

        <div class="container header-content">

            <div class="logo">

                <i class="fas fa-fish"></i>

                Myeik-DeliGo

            </div>


            <div class="nav-links">

                <a href="CustomerHomePage.aspx"
                   class="active">

                    <i class="fas fa-home"></i>

                    Home

                </a>


                <a href="CusViewRes.aspx">

                    <i class="fas fa-utensils"></i>

                    Restaurants

                </a>


                <a href="AboutUs.aspx">

                    <i class="fas fa-info-circle"></i>

                    About Us

                </a>


                <a href="CusAccount.aspx">

                    <i class="fas fa-user"></i>

                    Account

                </a>

            </div>

        </div>

    </header>


    <!-- =========================================================
         HERO
    ========================================================= -->

    <section class="hero">

        <div class="container hero-inner">


            <div class="hero-content">

                <h1>

                    Fresh food

                    <span>delivered</span>

                    to your door

                </h1>


                <p>

                    Experience the taste of the coast
                    with our seafood and fresh cuisine
                    delivery service. Enjoy
                    restaurant-quality meals from the
                    comfort of your home.

                </p>


                <div class="hero-buttons">

                    <a href="CusViewRes.aspx"
                       class="btn">

                        <i class="fas fa-shopping-bag"></i>

                        Order Now

                    </a>


                    <a href="CusViewRes.aspx"
                       class="btn btn-outline">

                        See Restaurants

                    </a>

                </div>

            </div>


            <div class="hero-image">

                <img src="https://images.unsplash.com/photo-1559715745-e1b33a271c8f?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80"
                     alt="Food" />

            </div>


        </div>

    </section>


    <!-- =========================================================
         RESTAURANTS
         
         ONLY 3 CARDS
         NO PLUS CARD
    ========================================================= -->

    <section class="section">

        <div class="container">


            <div class="section-header">

                <h2 class="section-title">

                    Restaurants

                </h2>


                <a href="CusViewRes.aspx"
                   class="view-all">

                    View All

                    <i class="fas fa-chevron-right"></i>

                </a>

            </div>


            <div class="card-container">


                <asp:Repeater
                    ID="rptRestaurants"
                    runat="server">


                    <ItemTemplate>


                        <asp:LinkButton
                            ID="lnkRestaurant"
                            runat="server"

                            CssClass="card-link"

                            CommandArgument='<%# Eval("res_id") %>'

                            OnCommand="RestaurantCard_Command">


                            <div class="card">


                                <div class="card-img">

                                    <img
                                        src='<%# "uploads/" + Eval("res_image") %>'

                                        alt='<%# Eval("res_name") %>' />

                                </div>


                                <div class="card-content">


                                    <h3>

                                        <%# Eval("res_name") %>

                                    </h3>


                                    <p>

                                        <i class="fas fa-location-dot"></i>

                                        <%# Eval("res_address") %>

                                    </p>


                                    <p>

                                        <i class="fas fa-clock"></i>

                                        Open Time:
                                        <%# Eval("res_oc") %>

                                    </p>


                                    <p
                                        class='<%#
                                            Convert.ToBoolean(Eval("res_oc"))
                                            ? "status status-open"
                                            : "status status-close"
                                        %>'>


                                        <i
                                            class='<%#
                                                Convert.ToBoolean(Eval("res_oc"))
                                                ? "fas fa-circle-check"
                                                : "fas fa-circle-xmark"
                                            %>'>
                                        </i>


                                        <%#
                                            Convert.ToBoolean(Eval("res_oc"))
                                            ? "Open"
                                            : "Closed"
                                        %>


                                    </p>


                                </div>

                            </div>


                        </asp:LinkButton>


                    </ItemTemplate>


                </asp:Repeater>


            </div>

        </div>

    </section>


    <!-- =========================================================
         FOOD & DRINKS
         
         ONLY 3 CARDS
         NO PLUS CARD
    ========================================================= -->

    <section class="section">

        <div class="container">


            <div class="section-header">

                <h2 class="section-title">

                    Food & Drinks

                </h2>


                <a href="CusViewRes.aspx"
                   class="view-all">

                    View All

                    <i class="fas fa-chevron-right"></i>

                </a>

            </div>


            <div class="card-container">


                <asp:Repeater
                    ID="rptMenuItems"
                    runat="server">


                    <ItemTemplate>


                        <asp:LinkButton
                            ID="lnkMenu"
                            runat="server"

                            CssClass="card-link"

                            CommandArgument='<%# Eval("res_id") %>'

                            OnCommand="MenuCard_Command">


                            <div class="card">


                                <div class="card-img">

                                    <img
                                        src='<%#
                                            "uploads/" + Eval("Itemimg")
                                        %>'

                                        alt='<%#
                                            Eval("ItemName")
                                        %>' />

                                </div>


                                <div class="card-content">


                                    <h3>

                                        <%# Eval("ItemName") %>

                                    </h3>


                                    <p>

                                        <%# Eval("ItemDesc") %>

                                    </p>


                                    <p class="restaurant-name">

                                        <i class="fas fa-store"></i>

                                        <%# Eval("res_name") %>

                                    </p>


                                    <div class="price">

                                        <%# Eval("Itemprice") %>
                                        MMK

                                    </div>


                                </div>


                            </div>


                        </asp:LinkButton>


                    </ItemTemplate>


                </asp:Repeater>


            </div>

        </div>

    </section>


    <!-- =========================================================
         HOW IT WORKS
    ========================================================= -->

    <section class="how-it-works">

        <div class="container">


            <div class="section-header">

                <h2 class="section-title">

                    How It Works

                </h2>

            </div>


            <div class="steps">


                <div class="step">

                    <div class="step-icon">

                        <i class="fas fa-store"></i>

                    </div>


                    <h3>

                        Choose Restaurant

                    </h3>


                    <p>

                        Browse restaurants and choose
                        your favorite restaurant.

                    </p>

                </div>


                <div class="step">

                    <div class="step-icon">

                        <i class="fas fa-utensils"></i>

                    </div>


                    <h3>

                        Select Food

                    </h3>


                    <p>

                        Browse restaurant menus and
                        choose your favorite food.

                    </p>

                </div>


                <div class="step">

                    <div class="step-icon">

                        <i class="fas fa-truck"></i>

                    </div>


                    <h3>

                        Delivery

                    </h3>


                    <p>

                        Get your food delivered quickly
                        to your doorstep.

                    </p>

                </div>


            </div>

        </div>

    </section>


    <!-- =========================================================
         FOOTER
    ========================================================= -->

    <footer>

        <div class="container">


            <div class="footer-content">


                <div class="footer-section">

                    <h3>

                        About Myeik-DeliGo

                    </h3>


                    <p>

                        We deliver fresh food and drinks
                        from the best restaurants in Myeik
                        directly to your doorstep.

                    </p>

                </div>


                <div class="footer-section">

                    <h3>

                        Quick Links

                    </h3>


                    <ul>

                        <li>

                            <a href="CustomerHomePage.aspx">

                                Home

                            </a>

                        </li>


                        <li>

                            <a href="CusViewRes.aspx">

                                Restaurants

                            </a>

                        </li>


                        <li>

                            <a href="AboutUs.aspx">

                                About Us

                            </a>

                        </li>


                        <li>

                            <a href="CusAccount.aspx">

                                Account

                            </a>

                        </li>

                    </ul>

                </div>


                <div class="footer-section">

                    <h3>

                        Contact Us

                    </h3>


                    <p>

                        <i class="fas fa-map-marker-alt"></i>

                        Myeik, Myanmar

                    </p>


                    <p>

                        <i class="fas fa-phone"></i>

                        +95 9 123 456 789

                    </p>


                    <p>

                        <i class="fas fa-envelope"></i>

                        support@myeik-deligo.com

                    </p>

                </div>


            </div>


            <div class="footer-bottom">

                <p>

                    &copy; 2026 Myeik-DeliGo.
                    All rights reserved.

                </p>

            </div>


        </div>

    </footer>


</form>

</body>

</html>