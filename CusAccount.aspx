<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CusAccount.aspx.cs" Inherits="Deligo.CusAccount" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Account - Myeik-DeliGo</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
   <style>
        * {
            margin: 0 0 1px 0;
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
            --success: #2ecc71;
            --warning: #f39c12;
            --error: #e74c3c;
        }
        
        body {
            background-color: var(--light-sand);
            color: var(--dark);
            line-height: 1.6;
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
            padding: 40px 0 20px;
        }
        
        .page-title {
            font-size: 32px;
            color: var(--deep-blue);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .page-title i {
            color: var(--ocean-blue);
        }
        
        .breadcrumb {
            display: flex;
            gap: 10px;
            color: var(--dark);
            margin-bottom: 30px;
        }
        
        .breadcrumb a {
            color: var(--ocean-blue);
            text-decoration: none;
        }
        
        .breadcrumb span {
            color: var(--dark);
        }
        
        /* Account Layout */
        .account-layout {
            display: grid;
            grid-template-columns: 300px 1fr;
            gap: 30px;
            margin-bottom: 60px;
        }
        
        /* Account Sidebar */
        .account-sidebar {
            background: var(--white);
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            height: fit-content;
        }
        
        .user-profile {
            text-align: center;
            margin-bottom: 25px;
            padding-bottom: 25px;
            border-bottom: 1px solid var(--gray);
        }
        
        .user-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
            border: 3px solid var(--seafoam);
        }
        
        .user-name {
            font-size: 30px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .user-email {
            color: var(--dark);
            font-size: 14px;
        }
        
        .account-menu {
    list-style: none;
    padding: 0;
    margin: 0;
}

.account-menu li {
    margin-bottom: 10px;
}

.account-menu .menu-btn {
    width: 100%;
    padding: 12px 15px;
    background: var(--light);
    border: none;
    border-radius: 8px;
    font-size: 16px;
    color: var(--dark);
    text-align: left;
    cursor: pointer;
    transition: background 0.3s, transform 0.2s;
}

.account-menu .menu-btn i {
    margin-right: 8px;
}

.account-menu .menu-btn:hover {
    background: var(--primary);
    transform: translateX(5px);
}

.account-menu .menu-btn.active {
    background: var(--primary-dark);
    color: #2a9d8f;
}

.account-menu .logout-btn {
    background: #f44336;
    color: #fff;
}

.account-menu .logout-btn:hover {
    background: #d32f2f;
}

        
        /* Account Content */
        .account-content {
            background: var(--white);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        
        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--gray);
        }
        
        .content-title {
            font-size: 24px;
            color: var(--deep-blue);
        }
        
        /* Form Styles */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--dark);
        }
        
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--gray);
            border-radius: 10px;
            font-size: 16px;
            transition: border-color 0.3s;
        }
        
        .form-control:focus {
            border-color: var(--ocean-blue);
            outline: none;
        }
        
        .btn {
            display: inline-block;
            padding: 12px 25px;
            background: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn:hover {
            background: var(--deep-blue);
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
        
        /* Order History */
        .order-card {
            border: 1px solid var(--gray);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            transition: transform 0.3s;
        }
        
        .order-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }
        
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--gray);
        }
        
        .order-id {
            font-weight: 600;
            color: var(--deep-blue);
        }
        
        .order-date {
            color: var(--dark);
        }
        
        .order-status {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .status-pending {
            background: rgba(233, 196, 106, 0.2);
            color: var(--sand-tan);
        }

        .status-driverassigning {
            background: rgba(42, 157, 143, 0.2);
            color: var(--deep-blue);
        }

        .status-outofdelivery {
            background: rgba(244, 162, 97, 0.3);
            color: var(--coral);
        }

        .status-delivered {
            background: rgba(38, 70, 83, 0.2);
            color: var(--ocean-blue);
        }

        .status-drivercancel {
            background: rgba(231, 111, 81, 0.2);
            color: #e76f51;
        }

        
        .order-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        .order-restaurant {
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .order-items {
            color: var(--dark);
            margin-bottom: 10px;
        }
        
        .order-price {
            font-weight: 600;
            color: var(--deep-blue);
            font-size: 18px;
        }
        
        .order-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }
        
        .modal-overlay {
            display: flex;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }

        .order-details-modal {
            background: white;
            border-radius: 10px;
            width: 90%;
            max-width: 800px;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.2);
        }

        .modal-header {
            padding: 20px;
            border-bottom: 1px solid #eee;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: var(--deep-blue);
            color: white;
            border-radius: 10px 10px 0 0;
        }

        .modal-header h2 {
            font-size: 22px;
        }

        .close-modal {
            background: none;
            border: none;
            color: white;
            font-size: 24px;
            cursor: pointer;
        }

        .modal-body {
            padding: 20px;
        }

        .order-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .info-card {
            background: #f9f9f9;
            border-radius: 8px;
            padding: 15px;
        }

        .info-card h3 {
            margin-bottom: 10px;
            color: var(--deep-blue);
            border-bottom: 1px solid #ddd;
            padding-bottom: 8px;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }

        .info-label {
            font-weight: 500;
            color: var(--deep-blue);
        }

        .items-list {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }

        .items-list th {
            background: var(--ocean-blue);
            color: white;
            padding: 10px;
            text-align: left;
        }

        .items-list td {
            padding: 10px;
            border-bottom: 1px solid #eee;
        }

        .items-list tr:last-child td {
            border-bottom: none;
        }

        .total-section {
            display: flex;
            justify-content: flex-end;
            margin-top: 15px;
        }

        .total-table {
            width: 300px;
            border-collapse: collapse;
        }

        .total-table td {
            padding: 8px;
            border-bottom: 1px solid #eee;
        }

        .total-table tr:last-child td {
            border-bottom: none;
            font-weight: bold;
            font-size: 18px;
            color: var(--ocean-blue);
        }

        /* Favorite Restaurants */
        .favorites-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
        }
        
        .favorite-card {
            border: 1px solid var(--gray);
            border-radius: 10px;
            overflow: hidden;
            transition: transform 0.3s;
        }
        
        .favorite-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        
        .favorite-img {
            height: 160px;
            overflow: hidden;
        }
        
        .favorite-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .favorite-content {
            padding: 15px;
        }
        
        .favorite-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--deep-blue);
        }
        
        .favorite-cuisine {
            color: var(--dark);
            margin-bottom: 15px;
            font-size: 14px;
        }
        
        .favorite-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .favorite-rating {
            display: flex;
            align-items: center;
            color: var(--sand-tan);
            font-weight: 600;
        }
        
        .favorite-rating i {
            margin-right: 5px;
        }
        
        .remove-favorite {
            background: none;
            border: none;
            color: var(--error);
            cursor: pointer;
            font-size: 16px;
        }
        
        /* Address Book */
        .address-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        
        .address-card {
            border: 1px solid var(--gray);
            border-radius: 10px;
            padding: 20px;
            position: relative;
        }
        
        .address-card.default {
            border-color: var(--ocean-blue);
            background: #f0f9f8;
        }
        
        .address-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--gray);
        }
        
        .address-title {
            font-weight: 600;
            color: var(--deep-blue);
        }
        
        .default-badge {
            background: var(--ocean-blue);
            color: white;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .address-details {
            line-height: 1.8;
            color: var(--dark);
            margin-bottom: 15px;
        }
        
        .address-actions {
            display: flex;
            gap: 10px;
        }
        
        /* Password Strength */
        .password-strength {
            height: 5px;
            background: var(--gray);
            border-radius: 5px;
            margin-top: 8px;
            overflow: hidden;
        }
        
        .password-strength-bar {
            height: 100%;
            width: 0;
            transition: width 0.3s;
        }
        
        .strength-weak {
            background: var(--error);
            width: 33%;
        }
        
        .strength-medium {
            background: var(--warning);
            width: 66%;
        }
        
        .strength-strong {
            background: var(--success);
            width: 100%;
        }
        
        .password-feedback {
            font-size: 14px;
            margin-top: 5px;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: var(--dark);
        }
        
        .empty-state i {
            font-size: 60px;
            color: var(--seafoam);
            margin-bottom: 20px;
        }
        
        .empty-state h3 {
            font-size: 22px;
            margin-bottom: 10px;
            color: var(--deep-blue);
        }
        
        .empty-state p {
            margin-bottom: 20px;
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
        @media (max-width: 968px) {
            .account-layout {
                grid-template-columns: 1fr;
            }
            
            .form-grid, .address-grid {
                grid-template-columns: 1fr;
            }
            
            .order-details {
                grid-template-columns: 1fr;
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
            
            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .order-actions {
                justify-content: flex-start;
                margin-top: 15px;
            }
            
            .content-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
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
                    <i class="fas fa-fish"></i> Myeik-DeliGo
                </div>
                <div class="nav-links">
                    <a href="CustomerHomePage.aspx"><i class="fas fa-home"></i> Home</a>
                    <a href="CusViewRes.aspx"><i class="fas fa-utensils"></i> Restaurants</a>
                    <a href="AboutUs.aspx"><i class="fas fa-info-circle"></i> About Us</a>
                    <a href="CusAccount.aspx" class="active"><i class="fas fa-user"></i> Account</a>
                </div>
            </div>
        </header>

        <!-- Page Header -->
        <section class="container page-header">
            <h1 class="page-title"><i class="fas fa-user-circle"></i> My Account</h1>
            <div class="breadcrumb">
                <a href="CustomerHomePage.aspx">Home</a> / <span>Account</span>
            </div>
        </section>

        <!-- Account Layout -->
        <section class="container account-layout">
            <!-- Account Sidebar -->
            <div class="account-sidebar">
                <div class="user-profile">
                    <h1 class="user-name"><asp:Label ID="lblUserName" runat="server" Text="Customer Info"></asp:Label></h1>
                </div>

                <ul class="account-menu">
                    <li><asp:Button ID="btnProfile" runat="server" CssClass="menu-btn active" Text="Profile Information" OnClick="btnProfile_Click" /></li>
                    <li><asp:Button ID="btnOrders" runat="server" CssClass="menu-btn" Text="Order History" OnClick="btnOrders_Click" /></li>
                    <li><asp:Button ID="btnPassword" runat="server" CssClass="menu-btn" Text="Change Password" OnClick="btnPassword_Click" /></li>
                    <li><asp:Button ID="btnLogout" runat="server" CssClass="menu-btn logout-btn" Text="Logout" OnClick="btnLogout_Click" /></li>
                </ul>
            </div>

            <!-- Profile Section -->
            <asp:Panel ID="ProfilePanel" runat="server" CssClass="account-content">
                <div class="content-header">
                    <h2 class="content-title">Profile Information</h2>
                    <asp:Button ID="btnEditProfile" runat="server" CssClass="btn" Text="Edit Profile" OnClick="btnEditProfile_Click" />
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="txtFirstName">First Name</label>
                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" ReadOnly="true" Text="John"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label for="txtEmail">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true" Text="john.smith@example.com"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btnSaveProfile" runat="server" CssClass="btn" Text="Save Changes" Visible="false" OnClick="btnSaveProfile_Click" />
                <asp:Button ID="btnCancelEdit" runat="server" CssClass="btn btn-outline" Text="Cancel" Visible="false" OnClick="btnCancelEdit_Click" />
            </asp:Panel>

            <!-- Orders Section -->
            <asp:Panel ID="OrdersPanel" runat="server" CssClass="account-content" Visible="false">
                <div class="content-header">
                    <h2 class="content-title"><i class="fas fa-history"></i> Order History</h2>
                </div>
                <asp:Repeater ID="rptOrders" runat="server">
    <ItemTemplate>
        <div class="order-card">
            <div class="order-header">
                <div>
                    <div class="order-id">Order #<%# Eval("orderid") %></div>
                    <div class="order-date"><%# Eval("ordertime", "{0:MMMM dd, yyyy 'at' h:mm tt}") %></div>
                </div>
                <span class="order-status <%# GetStatusCss(Eval("status")) %>">
                    <%# Eval("status") %>
                </span>
            </div>
            
            <div class="order-details">
                <div>
                    <div class="order-restaurant"><%# Eval("res_name") %></div>
                    <div class="order-items"><%# Eval("ItemsList") %></div>
                </div>
                <div>
                    <div class="order-price"><%# Eval("totalamount") %> MMK</div>
                    <div class="order-actions">
                        <asp:Button ID="btnDetails" runat="server" CssClass="btn btn-outline" Text="View Details"
                                CommandName="ViewDetails"    CommandArgument='<%# Eval("orderid") %>' OnCommand="btnDetails_Command" />
                    </div>
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

            </asp:Panel>

            <!-- Order Details Panel (acts as modal) -->
<asp:Panel ID="pnlOrderDetails" runat="server" CssClass="modal-overlay" Visible="false">
    <div class="order-details-modal">
    <div class="modal-header">
        <h2>Order Details: <asp:Label ID="lblModalOrderId" runat="server"></asp:Label></h2>
        <asp:Button ID="btnCloseModal" runat="server" Text="×" CssClass="close-modal" OnClick="btnCloseModal_Click" />
    </div>
    <div class="modal-body">
        <div class="order-info-grid">
            <div class="info-card">
                <h3>Customer Information</h3>
                <p><strong>Name:</strong> <asp:Label ID="lblCustomerName" runat="server" /></p>
                <p><strong>Phone:</strong> <asp:Label ID="lblCustomerPhone" runat="server" /></p>
                <p><strong>Email:</strong> <asp:Label ID="lblCustomerEmail" runat="server" /></p>
                <p><strong>Address:</strong> <asp:Label ID="lblCustomerAddress" runat="server" /></p>
            </div>

            <div class="info-card">
                <h3>Order Information</h3>
                <p><strong>Order Date:</strong> <asp:Label ID="lblOrderDate" runat="server" /></p>
                <p><strong>Status:</strong> <asp:Label ID="lblOrderStatus" runat="server" /></p>
            </div>
        </div>

        <div class="info-card">
            <h3>Order Items</h3>
            <asp:GridView ID="gvOrderItems" runat="server" AutoGenerateColumns="False" CssClass="items-list" BorderColor="Transparent">
                <Columns>
                    <asp:BoundField DataField="ItemName" HeaderText="Item" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="itemprice" HeaderText="Price" DataFormatString="{0:N0} MMK" />
                    <asp:BoundField DataField="Total" HeaderText="Total" DataFormatString="{0:N0} MMK" />
                </Columns>
            </asp:GridView>

            <div class="total-section">
                <table class="total-table">
                    <tr><td>Subtotal:</td><td><asp:Label ID="lblSubtotal" runat="server" /></td></tr>
                    <tr><td>Delivery Fee:</td><td><asp:Label ID="lblDeliveryFee" runat="server" /></td></tr>
                    <tr><td>Total:</td><td><asp:Label ID="lblOrderTotal" runat="server" /></td></tr>
                </table>
            </div>
        </div>
    </div>
        </div>
</asp:Panel>

            <!-- Password Section -->
            <asp:Panel ID="PasswordPanel" runat="server" CssClass="account-content" Visible="false">
                <div class="content-header">
                    <h2 class="content-title"><i class="fas fa-lock"></i> Change Password</h2>
                </div>
                <div class="form-group">
                    <label for="txtCurrentPassword">Current Password</label>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="form-control" ></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtNewPassword">New Password</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" ></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtConfirmPassword">Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" ></asp:TextBox>
                </div>
                <asp:Button ID="btnUpdatePassword" runat="server" CssClass="btn" Text="Update Password" OnClick="btnUpdatePassword_Click" />
            </asp:Panel>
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
    <script src="JS/CusAccount.js"></script>
</body>
</html>



