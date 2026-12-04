<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminUser.aspx.cs" Inherits="Deligo.AdminDeliveryList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Myeik DeliGo - User Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --ocean-blue: #2a9d8f;
            --sand-tan: #e9c46a;
            --coral: #f4a261;
            --deep-blue: #264653;
            --seafoam: #8ecae6;
            --light-sand: #fefae0;
            --white: #ffffff;
            --dark: #264653;
            --restaurant-color: #2a9d8f;
            --driver-color: #f4a261;
            --customer-color: #8ecae6;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f7fa;
            color: var(--dark);
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background: var(--deep-blue);
            color: var(--white);
            padding: 20px 0;
            transition: all 0.3s ease;
        }

        .logo {
            text-align: center;
            padding: 20px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 20px;
        }

        .logo h2 {
            color: var(--sand-tan);
            font-size: 24px;
        }

        .logo span {
            color: var(--ocean-blue);
        }

        .menu {
            list-style: none;
            padding: 0 15px;
        }

        .menu-item {
            margin-bottom: 5px;
        }

        .menu-link {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            text-decoration: none;
            color: var(--white);
            border-radius: 5px;
            transition: all 0.3s ease;
        }

        .menu-link:hover, .menu-link.active {
            background-color: var(--ocean-blue);
        }

        .menu-link i {
            margin-right: 10px;
            font-size: 18px;
        }

        .logout-btn:hover {
    background: #d32f2f;
}

        /* Main Content Styles */
        .main-content {
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        /* Header Styles */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            background-color: var(--white);
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        .search-bar {
            display: flex;
            align-items: center;
            background: #f5f7fa;
            border-radius: 20px;
            padding: 5px 15px;
            width: 300px;
        }

        .search-bar input {
            border: none;
            background: transparent;
            padding: 8px;
            width: 100%;
            outline: none;
        }

        .user-area {
            display: flex;
            align-items: center;
        }

        .notification {
            position: relative;
            margin-right: 20px;
            cursor: pointer;
        }

        .notification i {
            font-size: 20px;
            color: var(--deep-blue);
        }

        .notification-badge {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--coral);
            color: white;
            font-size: 12px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .user-profile {
            display: flex;
            align-items: center;
            cursor: pointer;
        }

        .user-profile img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 10px;
            border: 2px solid var(--ocean-blue);
        }

        /* User Management Content Styles */
        .user-management {
            padding: 30px;
            flex: 1;
        }

        .page-title {
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .page-title h1 {
            color: var(--deep-blue);
            font-size: 28px;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .btn {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-primary {
            background-color: var(--ocean-blue);
            color: white;
        }

        .btn-primary:hover {
            background-color: #23867b;
        }

        .btn-secondary {
            background-color: var(--sand-tan);
            color: var(--dark);
        }

        .btn-secondary:hover {
            background-color: #e0b456;
        }

        /* User Type Tabs */
        .user-tabs {
            display: flex;
            border-bottom: 2px solid #ddd;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .tab {
            padding: 12px 24px;
            cursor: pointer;
            font-weight: 500;
            border-bottom: 3px solid transparent;
            transition: all 0.3s ease;
            text-decoration: none;
            color: var(--deep-blue);
        }

        .tab.active {
            color: var(--deep-blue);
            border-bottom: 3px solid;
        }

        .tab-restaurant.active {
            border-bottom-color: var(--restaurant-color);
            color: var(--restaurant-color);
        }

        .tab-driver.active {
            border-bottom-color: var(--driver-color);
            color: var(--driver-color);
        }

        .tab-customer.active {
            border-bottom-color: var(--customer-color);
            color: var(--customer-color);
        }

        .tab-count {
            background: #f0f0f0;
            padding: 2px 8px;
            border-radius: 10px;
            font-size: 12px;
            margin-left: 5px;
        }

        /* Forms Section */
        .forms-container {
    flex-direction: column; /* instead of flex-row */
    width: 100%;
    background: var(--white);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
}

        .form-active {
            display: block;
        }

        .form-title {
            margin-bottom: 20px;
            color: var(--deep-blue);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-title i {
            font-size: 24px;
        }

        .form-title.restaurant {
            color: var(--restaurant-color);
        }

        .form-title.driver {
            color: var(--driver-color);
        }

        .form-row {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 15px;
        }

        .form-group {
            flex: 1;
            min-width: 250px;
        }

        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: var(--deep-blue);
        }

        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            background: #fff;
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 10px;
    font-size: 15px;
        }

        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            border-color: var(--ocean-blue);
            outline: none;
        }

        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 20px;
        }

        /* Users Table */
        .users-container {
            background: var(--white);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            overflow-x: auto;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }

        .users-table th, .users-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        .users-table th {
            background: #f5f7fa;
            font-weight: 600;
            color: var(--deep-blue);
            position: sticky;
            top: 0;
        }

        .users-table tr:hover {
            background-color: #f9f9f9;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 10px;
            border: 2px solid #eee;
        }

        .user-info {
            display: flex;
            align-items: center;
        }

        .user-name {
            font-weight: 500;
        }

        .user-email {
            font-size: 12px;
            color: #777;
        }

        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
            text-align: center;
            min-width: 80px;
        }

        .status-active {
            background: rgba(42, 157, 143, 0.2);
            color: var(--ocean-blue);
        }

        .status-inactive {
            background: rgba(231, 111, 81, 0.2);
            color: #e76f51;
        }

        .status-pending {
            background: rgba(233, 196, 106, 0.2);
            color: var(--sand-tan);
        }

        .user-type {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
            text-align: center;
        }

        .type-customer {
            background: rgba(142, 202, 230, 0.2);
            color: var(--customer-color);
        }

        .action-dropdown {
            position: relative;
            display: inline-block;
        }

        .action-btn {
            padding: 5px 10px;
            background: var(--light-sand);
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .action-menu {
            display: none;
            position: absolute;
            right: 0;
            background: white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            border-radius: 5px;
            z-index: 1;
            min-width: 150px;
        }

        .action-menu a {
            display: block;
            padding: 10px 15px;
            text-decoration: none;
            color: var(--dark);
            transition: background 0.3s;
        }

        .action-menu a:hover {
            background: #f5f5f5;
        }

        .action-dropdown:hover .action-menu {
            display: block;
        }

        .pagination {
            display: flex;
            justify-content: center;
            margin-top: 20px;
            gap: 5px;
        }

        .pagination button {
            padding: 8px 12px;
            border: 1px solid #ddd;
            background: white;
            border-radius: 5px;
            cursor: pointer;
        }

        .pagination button.active {
            background: var(--ocean-blue);
            color: white;
            border-color: var(--ocean-blue);
        }

        /* Stats Cards */
        .stats-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: var(--white);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 10px;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-right: 15px;
            font-size: 24px;
        }

        .restaurant-icon {
            background: rgba(42, 157, 143, 0.2);
            color: var(--restaurant-color);
        }

        .driver-icon {
            background: rgba(244, 162, 97, 0.2);
            color: var(--driver-color);
        }

        .customer-icon {
            background: rgba(142, 202, 230, 0.2);
            color: var(--customer-color);
        }

        .user-icon {
            background: rgba(38, 70, 83, 0.2);
            color: var(--deep-blue);
        }

        .stat-info h3 {
            font-size: 24px;
            margin-bottom: 5px;
        }

        .stat-info p {
            color: #777;
            font-size: 14px;
        }

        /* Add New Button */
        .add-new-btn {
            margin-bottom: 20px;
            display: flex;
            justify-content: flex-end;
        }

        
        .orders-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }

        .orders-table th, .orders-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        .orders-table th {
            background: #f5f7fa;
            font-weight: 600;
            color: var(--deep-blue);
            position: sticky;
            top: 0;
        }

        .orders-table tr:hover {
            background-color: #f9f9f9;
        }

        /* Detail Panel Styles */
        .detail-panel {
            display: none;
            position: fixed;
            top: 0;
            right: 0;
            width: 400px;
            height: 100vh;
            background: var(--white);
            box-shadow: -5px 0 15px rgba(0, 0, 0, 0.1);
            z-index: 1000;
            overflow-y: auto;
            transition: transform 0.3s ease;
        }

        .detail-panel.active {
            display: block;
            transform: translateX(0);
        }

        .panel-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            border-bottom: 1px solid #eee;
            background: var(--deep-blue);
            color: var(--white);
        }

        .panel-header h2 {
            font-size: 20px;
        }

        .close-panel {
            background: none;
            border: none;
            color: var(--white);
            font-size: 20px;
            cursor: pointer;
        }

        .panel-content {
            padding: 20px;
        }

        .detail-section {
            margin-bottom: 25px;
        }

        .detail-section h3 {
            color: var(--deep-blue);
            margin-bottom: 15px;
            padding-bottom: 8px;
            border-bottom: 1px solid #eee;
        }

        .detail-item {
            display: flex;
            margin-bottom: 12px;
        }

        .detail-label {
            flex: 0 0 120px;
            font-weight: 500;
            color: var(--deep-blue);
        }

        .detail-value {
            flex: 1;
        }

        .overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 999;
        }

        .overlay.active {
            display: block;
        }

        /* Edit Form Styles */
        .edit-form-container {
            display: none;
            background: var(--white);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .edit-form-container.active {
            display: block;
        }

        @media (max-width: 992px) {
            .sidebar {
                width: 70px;
            }
            
            .menu-link span {
                display: none;
            }
            
            .logo h2 {
                font-size: 18px;
            }
            
            .detail-panel {
                width: 350px;
            }
        }

        @media (max-width: 768px) {
            .form-group {
                min-width: 100%;
            }
            
            .search-bar {
                width: 200px;
            }
            
            .action-buttons {
                flex-direction: column;
                width: 100%;
            }
            
            .stats-cards {
                grid-template-columns: 1fr 1fr;
            }
            
            .form-row {
                flex-direction: column;
                gap: 15px;
            }
            
            .detail-panel {
                width: 300px;
            }
        }

        @media (max-width: 576px) {
            .header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .search-bar {
                width: 100%;
                margin-bottom: 15px;
            }
            
            .user-area {
                width: 100%;
                justify-content: space-between;
            }
            
            .page-title {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .stats-cards {
                grid-template-columns: 1fr;
            }
            
            .user-tabs {
                flex-wrap: wrap;
            }
            
            .tab {
                flex: 1;
                text-align: center;
                min-width: 120px;
            }
            
            .detail-panel {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">
                <h2><i class="fas fa-fish"></i><span>Myeik-DeliGo</span></h2>
            </div>
            <ul class="menu">
                <li class="menu-item">
                    <asp:LinkButton ID="btnadmindashboard" runat="server" class="menu-link" OnClick="btnadmindashboard_Click">
                        <i class="fas fa-home"></i>
                        <span>Dashboard</span>
                    </asp:LinkButton>
                </li>
                <li class="menu-item">
                    <asp:LinkButton ID="btnadminvieworder" runat="server" class="menu-link" OnClick="btnadminvieworder_Click">
                        <i class="fas fa-shopping-bag"></i>
                        <span>Orders</span>
                    </asp:LinkButton>
                </li>
               
                <li class="menu-item">
                    <asp:LinkButton ID="btnadminuser" runat="server" class="menu-link active" OnClick="btnadminuser_Click">
                        <i class="fas fa-users"></i>
                        <span>Users</span>
                    </asp:LinkButton>
                </li>
              
                <li class="menu-item">
                    <asp:LinkButton ID="btnlogout" runat="server" class="menu-link logout-btn" OnClick="btnlogout_Click">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Log Out</span>
                    </asp:LinkButton>
                </li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Header -->
            <div class="header">
                <div>
                </div>
                <div class="user-area">
                    <div class="user-profile">
                        <img src="https://randomuser.me/api/portraits/men/41.jpg" alt="Admin User">
                        <div>
                            <h4>Admin</h4>
                        </div>
                    </div>
                </div>
            </div>

            <!-- User Management Content -->
            <div class="user-management">
                <div class="page-title">
                    <h1>User Management</h1>
                </div>

                <!-- Stats Cards -->
                <div class="stats-cards">
                    <div class="stat-card">
                        <div class="stat-icon user-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-info">
                            <h3><asp:Label ID="lbltotaluser" runat="server" Text="total"></asp:Label></h3>
                            <p>Total Users</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon restaurant-icon">
                            <i class="fas fa-store"></i>
                        </div>
                        <div class="stat-info">
                            <h3><asp:Label ID="lblresacctotal" runat="server" Text="res"></asp:Label></h3>
                            <p>Restaurant Accounts</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon driver-icon">
                            <i class="fas fa-motorcycle"></i>
                        </div>
                        <div class="stat-info">
                            <h3><asp:Label ID="lbldeliper" runat="server" Text="deliper"></asp:Label></h3>
                            <p>Delivery Drivers</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon customer-icon">
                            <i class="fas fa-user-friends"></i>
                        </div>
                        <div class="stat-info">
                            <h3><asp:Label ID="lblcus" runat="server" Text="csu"></asp:Label></h3>
                            <p>Customers</p>
                        </div>
                    </div>
                </div>

                <!-- User Type Tabs -->
                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

<!-- Tabs -->
<div class="user-tabs">
    <asp:LinkButton ID="btnRestaurantTab" runat="server" OnClick="btnRestaurantTab_Click" CssClass="tab tab-restaurant active">
        <i class="fas fa-store"></i> Restaurants
        <span class="tab-count"><asp:Label ID="lblresacc" runat="server" Text=""></asp:Label></span>
    </asp:LinkButton>
    <asp:LinkButton ID="btnDriverTab" runat="server" OnClick="btnDriverTab_Click" CssClass="tab tab-driver">
        <i class="fas fa-motorcycle"></i> Drivers
        <span class="tab-count"><asp:Label ID="lbldelip" runat="server" Text=""></asp:Label></span>
    </asp:LinkButton>
    <asp:LinkButton ID="btnCustomerTab" runat="server" OnClick="btnCustomerTab_Click"  CssClass="tab tab-customer">
        <i class="fas fa-user-friends"></i> Customers
        <span class="tab-count"><asp:Label ID="lblcust" runat="server" Text=""></asp:Label></span>
    </asp:LinkButton>
</div>
                <asp:MultiView ID="mvTabs" runat="server" ActiveViewIndex="0">
    <!-- Restaurant Section -->
    <asp:View ID="viewRestaurant" runat="server">
        <asp:Panel ID="pnlRestaurantTable" runat="server">
            <div class="add-new-btn">
            <asp:LinkButton ID="btnAddRestaurant" runat="server" OnClick="btnAddRestaurant_Click" CssClass="btn btn-primary"><i class="fas fa-store"></i> Add New Restaurant</asp:LinkButton>
            </div>
                <div class="users-container">
            
            <asp:GridView ID="gvRestaurants" runat="server" AutoGenerateColumns="false" 
               CssClass="users-table" OnRowCommand="gvRestaurants_RowCommand" BorderColor="Transparent">
                <Columns>
                    <asp:BoundField DataField="res_name" HeaderText="Name" />
                    <asp:BoundField DataField="Owner" HeaderText="Owner" />
                    <asp:BoundField DataField="res_email" HeaderText="Email" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Convert.ToBoolean(Eval("res_oc")) ? "Open" : "Close" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnDeleteRestaurant" runat="server" 
                                Text="<i class='fas fa-trash'></i>" CommandName="DeleteRestaurant" 
                                CommandArgument='<%# Eval("res_id") %>' 
                                CssClass="action-btn" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlRestaurantForm" runat="server" Visible="false">
            <div class="forms-container">
            <h2 class="form-title restaurant"><i class="fas fa-store"></i> Add New Restaurant</h2>
            <div class="form-row">
                <div class="form-group">
                    <label for="restaurant-name">Restaurant Name</label>
                    <asp:TextBox ID="txtRestaurantName" runat="server" Placeholder="Name"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="restaurant-owner">Owner Name</label>
                    <asp:TextBox ID="txtRestaurantOwner" runat="server" Placeholder="Owner"></asp:TextBox>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="restaurant-email">Restaurant Email</label>
                    <asp:TextBox ID="txtRestaurantEmail" runat="server" Placeholder="Email"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="restaurant-password">Password</label>
                    <asp:TextBox ID="txtRestaurantpw" runat="server" Placeholder="Password"></asp:TextBox>
                </div>
            </div>
            <div class="form-row">
    <div class="form-group">
        <label for="restaurant-image">Restaurant Image</label>
        <asp:FileUpload ID="fuRestaurantImage" runat="server" />
    </div>
</div>

            <div class="form-row">
                <div class="form-group">
                    <label for="restaurant-address">Address</label>
                    <asp:TextBox ID="txtResAddress" runat="server" Placeholder="Address"></asp:TextBox>
                </div>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnSaveRestaurant" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSaveRestaurant_Click" />
                <asp:Button ID="btnCancelRestaurant" runat="server" CssClass="btn btn-secondary" Text="Cancel" OnClick="btnCancelRestaurant_Click" />
            </div>
            </div>
        </asp:Panel>
    </asp:View>

    <!-- Driver Section -->
    <asp:View ID="viewDriver" runat="server">
        <asp:Panel ID="pnlDriverTable" runat="server">
            <div class="add-new-btn">
            <asp:LinkButton ID="btnAddDriver" runat="server" OnClick="btnAddDriver_Click" CssClass="btn btn-primary"><i class="fas fa-motorcycle"></i>Add Driver</asp:LinkButton>
            </div>
            <div class="users-container">
            <asp:GridView ID="gvDrivers" runat="server" AutoGenerateColumns="false"
              CssClass="users-table"  OnRowCommand="gvDrivers_RowCommand" BorderColor="Transparent">
                <Columns>
                    <asp:BoundField DataField="dpname" HeaderText="Name" />
                    <asp:BoundField DataField="dpemail" HeaderText="Email" />
                    <asp:BoundField DataField="dpphone" HeaderText="Phone" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Convert.ToBoolean(Eval("dpavail")) ? "Free" : "Not Free" %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnDeleteDriver" runat="server" 
                                Text="<i class='fas fa-trash'></i>" CommandName="DeleteDriver" 
                                CommandArgument='<%# Eval("dpid") %>' 
                                CssClass="action-btn" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
                </div>
        </asp:Panel>

        <asp:Panel ID="pnlDriverForm" runat="server" Visible="false">
            <div class="forms-container">
            <div class="form-row">
                <div class="form-group">
                    <label for="driver-name">Driver Name</label>
                    <asp:TextBox ID="txtDriverName" runat="server" Placeholder="Name"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="driver-email">Driver Email</label>
                    <asp:TextBox ID="txtDriverEmail" runat="server" Placeholder="Email"></asp:TextBox>
                </div>
            </div><br />
            <div class="form-row">
                <div class="form-group">
                    <label for="driver-name">Driver Password</label>
                    <asp:TextBox ID="txtDriverPassword" runat="server" Placeholder="Password"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="driver-email">Driver Phone Number</label>
                    <asp:TextBox ID="txtDriverPhone" runat="server" Placeholder="Phone"></asp:TextBox>
                </div>
            </div><br />
                <div class="form-actions">
            <asp:Button ID="btnSaveDriver" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSaveDriver_Click" />
            <asp:Button ID="btnCancelDriver" runat="server" CssClass="btn btn-secondary" Text="Cancel" OnClick="btnCancelDriver_Click" />

                </div>
            </div>
        </asp:Panel>
    </asp:View>

    <!-- Customer Section (View Only) -->
    <asp:View ID="viewCustomer" runat="server">
        <div class="users-container">
        <asp:GridView CssClass="users-table" ID="gvCustomers" AutoGenerateColumns="false" runat="server" OnRowCommand="gvDrivers_RowCommand" BorderColor="Transparent">
            <Columns>
                <asp:BoundField DataField="uname" HeaderText="Name" />
                <asp:BoundField DataField="uemail" HeaderText="Email" />
                <asp:BoundField DataField="createdat" HeaderText="Registration Date" />
            </Columns>
        </asp:GridView>
            </div>
    </asp:View>
</asp:MultiView>

    </form>
</body>
</html>
