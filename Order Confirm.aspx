<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Order Confirm.aspx.cs" Inherits="Deligo.Order_Confirm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Confirm</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #2a9d8f;
            --secondary-color: #f4a261;
            --bg-color: #fefae0;
            --card-bg: #ffffff;
            --text-dark: #264653;
            --text-muted: #555;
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
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-dark);
        }

        /* HEADER */
        .header-container {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            background-color: var(--card-bg);
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 100;
        }

        .menu-toggle {
            font-size: 28px;
            color: var(--text-dark);
            cursor: pointer;
            margin-right: 50px;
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

        .profile-container {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            background-color: #e0e0e0;
            display: flex;
            justify-content: center;
            align-items: center;
            cursor: pointer;
            margin-left: auto;
            margin-right: 30px;
            text-decoration: none;
        }

        .profile-container i {
            font-size: 22px;
            color: var(--text-dark);
        }

        /* SIDEBAR */
        .sidebar {
            position: fixed;
            top: 70px;
            left: 0;
            width: 220px;
            height: 100%;
            background-color: var(--secondary-color);
            padding-top: 20px;
            transition: transform 0.3s ease;
            z-index: 90;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 20px;
            text-decoration: none;
            color: var(--text-dark);
            font-weight: 600;
            border-radius: 0 20px 20px 0;
            margin: 5px 0;
            transition: all 0.3s ease;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background-color: var(--primary-color);
            color: #fff;
        }

        .sidebar-closed .sidebar { 
            transform: translateX(-220px); 
        }

        /* Main Content */
        .main-content {
            padding: 110px 20px 40px 20px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            transition: margin-left 0.3s ease;
            margin-left: 220px; /* Sidebar open offset */
        }

        .sidebar-closed .main-content {
            margin-left: 0;
        }

        /* Dashboard Cards Area */
        .dashboard-container {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            width: 100%;
            max-width: 1100px;
            justify-content: center;
        }

        /* Order Card Styling */
        .order-card {
            background-color: var(--card-bg);
            border-radius: 14px;
            padding: 24px;
            width: 320px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .order-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .order-header {
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 12px;
            margin-bottom: 15px;
            text-align: center;
        }

        .order-header .order-id {
            margin: 0;
            color: var(--text-dark);
            font-size: 20px;
            font-weight: 700;
        }

        /* Alignment Fixes for Details */
        .order-details {
            display: flex;
            flex-direction: column;
            gap: 12px;
            margin-bottom: 20px;
        }

        .order-details p {
            margin: 0;
            font-size: 13.5px;
            display: grid;
            grid-template-columns: 125px 1fr;
            align-items: start;
            border-bottom: 1px dotted #e0e0e0;
            padding-bottom: 8px;
            line-height: 1.4;
        }

        .order-details p:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .order-details p strong {
            color: var(--text-dark);
            font-weight: 600;
        }

        .order-details p span {
            text-align: right;
            color: var(--text-muted);
            word-break: break-word;
        }

        /* Button Group */
        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }

        .button-group .btn {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            color: white;
        }

        .button-group .btn-confirm {
            background-color: #4caf50;
        }

        .button-group .btn-confirm:hover {
            background-color: #43a047;
        }

        .button-group .btn-cancel {
            background-color: #ff6b81;
        }

        .button-group .btn-cancel:hover {
            background-color: #f44336;
        }

        .button-group .btn-edit {
            background-color: var(--primary-color);
        }

        .button-group .btn-edit:hover {
            background-color: #268a7e;
        }

        /* MODAL STYLES */
        .modal {
            display: none;
            position: fixed;
            z-index: 200;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
            justify-content: center;
            align-items: center;
            backdrop-filter: blur(4px);
        }

        .modal-content {
            background-color: var(--card-bg);
            margin: auto;
            padding: 24px;
            border-radius: 12px;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            position: relative;
            text-align: center;
        }

        .close-btn {
            color: var(--text-muted);
            font-size: 24px;
            font-weight: bold;
            position: absolute;
            top: 12px;
            right: 18px;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .close-btn:hover {
            color: var(--primary-color);
        }

        .modal-body {
            padding: 10px 0;
        }

        .modal-body h2 {
            color: var(--primary-color);
            margin-bottom: 15px;
            font-size: 20px;
        }

        .modal-body p {
            margin: 8px 0;
            font-size: 14px;
            color: var(--text-dark);
            text-align: left;
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                padding-top: 90px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-container">
            <div class="menu-toggle"><i class="fa fa-bars"></i></div>
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <asp:LinkButton ID="btnresaccount" runat="server" CssClass="profile-container" OnClick="btnresaccount_Click">
                <i class="fa fa-user"></i>
            </asp:LinkButton>
        </div>

        <div class="sidebar" id="sidebar">
            <a href="DeliveryPersonDashboard.aspx"><i class="fa fa-cutlery"></i> Request Order</a>
            <a href="Order Confirm.aspx" class="active"><i class="fa fa-shopping-cart"></i> Orders Confirm</a>
            <a href="DeliveryHistory.aspx"><i class="fa fa-list-alt"></i> Delivery History</a>
        </div>

        <div class="main-content" id="main-content">
            <div class="dashboard-container">
                <asp:Repeater ID="rptOrders" runat="server" OnItemCommand="rptOrders_ItemCommand">
                    <ItemTemplate>
                        <div class="order-card">
                            <div class="order-header">
                                <h1 class="order-id"><%# Eval("RestaurantName") %></h1>
                            </div>
                            
                            <div class="order-details">
                                <p><strong>Customer Name:</strong> <span><%# Eval("CustomerName") %></span></p>
                                <p><strong>Restaurant Address:</strong> <span><%# Eval("RestaurantAddress") %></span></p>
                                <p><strong>Order Address:</strong> <span><%# Eval("OrderAddress") %></span></p>
                                <p><strong>Phone:</strong> <span><%# Eval("Phone") %></span></p>
                            </div>

                            <div class="button-group">
                                <asp:Button ID="btnConfirm" runat="server" CssClass="btn btn-confirm"
                                    CommandName="Done" 
                                    CommandArgument='<%# Eval("orderid") %>' Text="Done"/>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <div id="profile-modal" class="modal">
            <div class="modal-content">
                <span class="close-btn">&times;</span>
                <div class="modal-body">
                    <h2>Delivery Profile</h2>
                    <p><strong>Name:</strong> John Doe</p>
                    <p><strong>Email:</strong> johndoe@example.com</p>
                    <p><strong>Password:</strong> ********</p>

                    <div class="button-group" style="margin-top: 20px;">
                        <button type="button" class="btn btn-edit">Edit</button>
                        <button type="button" class="btn btn-cancel">Cancel</button>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        const body = document.body;
        const menuToggle = document.querySelector('.menu-toggle');
        const profileModal = document.getElementById('profile-modal');
        const closeBtn = document.querySelector('.close-btn');

        menuToggle.addEventListener('click', function () {
            body.classList.toggle('sidebar-closed');
        });

        closeBtn.addEventListener('click', function () {
            profileModal.style.display = 'none';
        });

        window.addEventListener('click', function (event) {
            if (event.target === profileModal) {
                profileModal.style.display = 'none';
            }
        });
    </script>
</body>
</html>