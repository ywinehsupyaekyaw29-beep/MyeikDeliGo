<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CusRes.aspx.cs" Inherits="Deligo.CusRes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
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
        
        /* Restaurant Header */
        .restaurant-header {
            padding: 40px 0;
            background: linear-gradient(rgba(38, 70, 83, 0.8), rgba(38, 70, 83, 0.8)), url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
        }
        
        .restaurant-header-content {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .restaurant-title {
            font-size: 42px;
            margin-bottom: 15px;
        }
        
        .restaurant-info {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        .info-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .rating-badge {
            background: var(--sand-tan);
            color: var(--dark);
            padding: 5px 12px;
            border-radius: 20px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        
        /* Menu Categories */
        .menu-categories {
            display: flex;
            gap: 15px;
            overflow-x: auto;
            padding: 20px 0;
            margin: 30px 0;
            scrollbar-width: thin;
        }
        
        .menu-categories::-webkit-scrollbar {
            height: 6px;
        }
        
        .menu-categories::-webkit-scrollbar-thumb {
            background: var(--ocean-blue);
            border-radius: 10px;
        }
        
        .category-btn {
            padding: 10px 20px;
            background: var(--white);
            border: 2px solid var(--ocean-blue);
            border-radius: 30px;
            cursor: pointer;
            white-space: nowrap;
            transition: all 0.3s;
        }
        
        .category-btn.active, .category-btn:hover {
            background: var(--ocean-blue);
            color: white;
        }
        
        /* Menu Items */
        .menu-items {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 60px;
        }
        
        .menu-item {
            background: var(--white);
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .menu-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        .menu-item-img {
            height: 200px;
            overflow: hidden;
        }
        
        .menu-item-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }
        
        .menu-item:hover .menu-item-img img {
            transform: scale(1.1);
        }
        
        .menu-item-content {
            padding: 20px;
        }
        
        .menu-item-title {
            font-size: 20px;
            margin-bottom: 10px;
            color: var(--deep-blue);
        }
        
        .menu-item-desc {
            color: var(--dark);
            margin-bottom: 15px;
            font-size: 15px;
        }
        
        .menu-item-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .menu-item-price {
            font-weight: 600;
            color: var(--deep-blue);
            font-size: 18px;
        }
        
        .add-to-cart-btn {
            background: var(--ocean-blue);
            color: white;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .add-to-cart-btn:hover {
            background: var(--deep-blue);
        }
        
        /* Cart Sidebar */
        .cart-sidebar {
            position: fixed;
            top: 0;
            right: -400px;
            width: 350px;
            height: 100vh;
            background: var(--white);
            box-shadow: -5px 0 15px rgba(0, 0, 0, 0.1);
            transition: right 0.3s ease;
            z-index: 1000;
            padding: 20px;
            overflow-y: auto;
        }
        
        .cart-sidebar.open {
            right: 0;
        }
        
        .cart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        
        .close-cart {
            background: none;
            border: none;
            font-size: 20px;
            cursor: pointer;
            color: var(--dark);
        }
        
        .cart-items {
            margin-bottom: 20px;
        }
        
        .cart-item {
            display: flex;
            gap: 15px;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }
        
        .cart-item-img {
            width: 80px;
            height: 80px;
            border-radius: 10px;
            overflow: hidden;
        }
        
        .cart-item-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .cart-item-details {
            flex: 1;
        }
        
        .cart-item-title {
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .cart-item-price {
            color: var(--ocean-blue);
            font-weight: 600;
        }
        
        .cart-item-controls {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-top: 5px;
        }
        
        .quantity-btn {
            background: var(--light-sand);
            border: none;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        
        .cart-total {
            padding: 15px 0;
            border-top: 2px solid var(--ocean-blue);
            font-size: 18px;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
        }
        
        .checkout-btn {
            width: 100%;
            padding: 15px;
            background: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .checkout-btn:hover {
            background: var(--deep-blue);
        }
        
        /* Overlay */
        .overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: none;
            z-index: 999;
        }
        
        .overlay.active {
            display: block;
        }
        
        /* Footer */
        footer {
            background: var(--deep-blue);
            color: var(--white);
            padding: 60px 0 20px;
            margin-top: 60px;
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
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .restaurant-title {
                font-size: 32px;
            }
            
            .restaurant-info {
                flex-direction: column;
                gap: 10px;
            }
            
            .menu-items {
                grid-template-columns: 1fr;
            }
            
            .cart-sidebar {
                width: 300px;
            }
        }
   </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <!-- Header -->
    <header>
        <div class="container header-content">
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <div class="nav-links">
                <a href="CustomerHomePage.aspx"><i class="fas fa-home"></i> Home</a>
                <a href="CusViewRes.aspx"><i class="fas fa-utensils"></i> Restaurants</a>
                <a href="AboutUs.aspx"><i class="fas fa-info-circle"></i> About Us</a>
                <a href="CusAccount.aspx"><i class="fas fa-user"></i> Account</a>
                <a href="#" class="cart-icon" id="cart-button">
                    <i class="fas fa-shopping-cart"></i>
                    <span class="cart-count">0</span>
                </a>
            </div>
        </div>
    </header>

    <!-- Restaurant Header -->
    <section class="restaurant-header">
        <div class="container restaurant-header-content">
            <asp:Label ID="lblresname" runat="server" class="restaurant-title" Text="Restaurant Name"></asp:Label>
            <div class="restaurant-info">
                <div class="info-item">
                    <asp:Label ID="lbladdress" runat="server" Text="Address"></asp:Label>
                </div>
            </div>
            <p>Fresh seafood delivered straight from the coast to your plate. Experience the taste of the ocean with our expertly prepared dishes.</p>
        </div>
    </section>

        <div class="container">

        <!-- Menu Items -->
        <div class="menu-items">
        <asp:Repeater ID="rptMenu" runat="server">
    <ItemTemplate>
        <div class="menu-item" data-category='<%# Eval("Category") %>'>
            <div class="menu-item-img">
                <img src='uploads/<%# Eval("Itemimg") %>' alt='<%# Eval("ItemName") %>' />
            </div>
            <div class="menu-item-content">
                <h3 class="menu-item-title"><%# Eval("ItemName") %></h3>
                <p class="menu-item-desc"><%# Eval("ItemDesc") %></p>
                <div class="menu-item-footer">
                    <span class="menu-item-price">MMK<%# Eval("Itemprice") %></span>
                    <button type="button" 
                            class="add-to-cart-btn" 
                            data-id='<%# Eval("Itemid") %>' 
                            data-name='<%# Eval("ItemName") %>' 
                            data-price='<%# Eval("Itemprice") %>'
                            data-img='<%# Eval("Itemimg") %>'>
                        <i class="fas fa-plus"></i>
                    </button>
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>
            </div>
            </div>

    <!-- Cart Sidebar -->
    <div class="cart-sidebar" id="cart-sidebar">
        <div class="cart-header">
            <h2>Your Order</h2>
            <button type="button" class="close-cart" id="close-cart">
                <i class="fas fa-times"></i>
            </button>
        </div>
        <div class="cart-items" id="cart-items">
            <!-- Cart items will be added here dynamically -->
        </div>
        <div class="cart-total">
            <span>Total:</span>
            <span id="cart-total">$0.00</span>
        </div>
        <button id="checkout-btn" type="button" class="checkout-btn">Proceed to Checkout</button>
    </div>

    <!-- Overlay -->
    <div class="overlay" id="overlay"></div>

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
        // Cart functionality
        const cart = [];
        const cartButton = document.getElementById('cart-button');
        const cartSidebar = document.getElementById('cart-sidebar');
        const closeCart = document.getElementById('close-cart');
        const overlay = document.getElementById('overlay');
        const cartItems = document.getElementById('cart-items');
        const cartTotal = document.getElementById('cart-total');
        const cartCount = document.querySelector('.cart-count');
        
        // Add to cart buttons
        const addToCartButtons = document.querySelectorAll('.add-to-cart-btn');
        
        // Category filter buttons
        const categoryButtons = document.querySelectorAll('.category-btn');
        
        // Toggle cart sidebar
        cartButton.addEventListener('click', (e) => {
            e.preventDefault();
        cartSidebar.classList.add('open');
        overlay.classList.add('active');
        });
        
        closeCart.addEventListener('click', () => {
            cartSidebar.classList.remove('open');
        overlay.classList.remove('active');
        });
        
        overlay.addEventListener('click', () => {
            cartSidebar.classList.remove('open');
        overlay.classList.remove('active');
        });
        
        // Add to cart functionality
        addToCartButtons.forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
        const img = button.getAttribute('data-img');
        const name = button.getAttribute('data-name');
        const price = parseFloat(button.getAttribute('data-price'));
                
        // Check if item already in cart
        const existingItem = cart.find(item => item.id === id);
                
        if (existingItem) {
            existingItem.quantity += 1;
        } else {
            cart.push({
                id,
                img,
                name,
                price,
                quantity: 1
            });
        }
                
        updateCart();
                
        // Show cart sidebar when adding an item
        cartSidebar.classList.add('open');
        overlay.classList.add('active');
        });
        });
        
        // Update cart display
        function updateCart() {
            // Clear cart items
            cartItems.innerHTML = '';

            let total = 0;
            let count = 0;

            // Add items to cart
            cart.forEach(item => {
                const itemTotal = parseInt(item.price) * item.quantity;
            total += itemTotal;
            count += item.quantity;

            const cartItem = document.createElement('div');
            cartItem.className = 'cart-item';
            cartItem.innerHTML = `
                <div class="cart-item-img">
                    <img src="uploads/${item.img}" alt="${item.name}">
                </div>
                <div class="cart-item-details">
                    <div class="cart-item-title">${item.name}</div>
                    <div class="cart-item-price">${item.price} MMK</div>
                    <div class="cart-item-controls">
                        <button class="quantity-btn decrease" data-id="${item.id}">-</button>
                        <span>${item.quantity}</span>
                        <button class="quantity-btn increase" data-id="${item.id}">+</button>
                    </div>
                </div>
                `;

            cartItems.appendChild(cartItem);
        });

        // Update total and count
        cartTotal.textContent = `${total} MMK`;
        cartCount.textContent = count;

        // Add event listeners to quantity buttons
        document.querySelectorAll('.decrease').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
        const item = cart.find(item => item.id === id);

        if (item.quantity > 1) {
            item.quantity -= 1;
        } else {
            const index = cart.findIndex(item => item.id === id);
            cart.splice(index, 1);
        }

        updateCart();
        });
        });

        document.querySelectorAll('.increase').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
        const item = cart.find(item => item.id === id);
        item.quantity += 1;
        updateCart();
        });
        });
        }

        
        // Category filter functionality
        categoryButtons.forEach(button => {
            button.addEventListener('click', () => {
                // Remove active class from all buttons
                categoryButtons.forEach(btn => btn.classList.remove('active'));
                
        // Add active class to clicked button
        button.classList.add('active');
                
        const category = button.getAttribute('data-category');
        const menuItems = document.querySelectorAll('.menu-item');
                
        menuItems.forEach(item => {
            if (category === 'all' || item.getAttribute('data-category') === category) {
                item.style.display = 'block';
        } else {
            item.style.display = 'none';
        }
        });
        });
        });

        // Checkout button click
        document.getElementById('checkout-btn').addEventListener('click', () => {
            // Save cart to localStorage
            localStorage.setItem("cart", JSON.stringify(cart));
        localStorage.setItem("cartTotal", cartTotal.textContent);

        // Redirect to order page
        window.location.href = "Order.aspx";
        });

        </script>
</body>
</html>
