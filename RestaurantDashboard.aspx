<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RestaurantDashboard.aspx.cs" Inherits="Deligo.RestaurantDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Restaurant Dashboard</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
            :root {
            --primary-color: #2a9d8f;
            --secondary-color: #f4a261;
            --bg-color: #fefae0;
            --card-bg: #ffffff;
            --text-dark: #264653;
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
            transition: margin-left 0.3s ease;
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

        .sidebar-closed .sidebar { transform: translateX(-220px); }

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

        .main-content {
            padding: 120px 20px 20px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: margin-left 0.3s ease;
            margin-left: 220px; /* Sidebar open offset */
        }

        body.sidebar-closed .main-content {
            margin-left: 0; /* Sidebar closed, content takes full width */
        }

        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            width: 100%;
            max-width: 1000px;
        }

        .card {
            background-color: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            transition: transform 0.3s ease-in-out;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
        }

        .card:hover {
            transform: translateY(-5px);
        }
        
        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: transparent;
            border-radius: 10px;
            opacity: 0.1;
            z-index: 1;
        }

        .card.categories::before { background-color: #4A90E2; }
        .card.orders::before { background-color: #5CB85C; }
        .card.pending::before { background-color: #ff6b81; }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 15px;
            position: relative;
            z-index: 2;
        }

        .card-header .icon-container {
            width: 45px;
            height: 45px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
            font-size: 24px;
        }

        .icon-container.blue { background-color: #4A90E2; }
        .icon-container.red { background-color: #ff6b81; }
        .icon-container.green { background-color: #5CB85C; }

        .title-and-value {
            text-align: right;
        }

        .card-title { font-size: 1.1em; margin: 0; }
        .card-value { font-size: 2.5em; font-weight: bold; color: var(--primary-color); margin: 0; }

        .card-details {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--text-muted);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.2s ease;
            position: relative;
            z-index: 2;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }

        .card-details:hover { color: var(--primary-color); }

        @media (max-width: 768px) {
            .main-content { padding-top: 90px; }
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
            <asp:LinkButton ID="btnresaccount" runat="server" CssClass="profile-container" OnClick="btnresaccount_Click"><i class="fa fa-user"></i></asp:LinkButton>
        </div>

        
        <div class="sidebar sidebar-active" id="sidebar">
            <a href="RestaurantDashboard.aspx" class="active"><i class="fa fa-tachometer"></i> Dashboard</a>
            <a href="ResMenuAdd.aspx"><i class="fa fa-cutlery"></i> Menu</a>
            <a href="ResOrder.aspx"><i class="fa fa-shopping-cart"></i> Orders</a>
            <a href="ResOrderHistory.aspx"><i class="fa fa-list-alt"></i> Order History</a>
        </div>

        
        <div class="main-content" id="main-content">
            <div class="dashboard-container">
                <div class="card categories">
                    <div class="card-header">
                        <div class="icon-container blue"><i class="fa fa-cutlery"></i></div>
                        <div class="title-and-value">
                            <div class="card-title">Menu</div>
                            <asp:Label ID="lblmenu" runat="server" Text="8" CssClass="card-value"></asp:Label>
                        </div>
                    </div>
                    <a href="ResMenuAdd.aspx" class="card-details"><i class="fa fa-eye"></i> View Details</a>
                </div>

                <div class="card orders">
                    <div class="card-header">
                        <div class="icon-container green"><i class="fa fa-list-alt"></i></div>
                        <div class="title-and-value">
                            <div class="card-title">Pending Orders</div>
                            <asp:Label ID="lblporder" runat="server" Text="31" CssClass="card-value"></asp:Label>
                        </div>
                    </div>
                    <a href="ResOrder.aspx" class="card-details"><i class="fa fa-eye"></i> View Details</a>
                </div>

                <div class="card orders">
                    <div class="card-header">
                        <div class="icon-container green"><i class="fa fa-list-alt"></i></div>
                        <div class="title-and-value">
                            <div class="card-title">Order Histories</div>
                            <asp:Label ID="lblhorder" runat="server" Text="31" CssClass="card-value"></asp:Label>
                        </div>
                    </div>
                    <a href="ResOrderHistory.aspx" class="card-details"><i class="fa fa-eye"></i> View Details</a>
                </div>

                <div class="card pending">
                    <div class="card-header">
                        <div class="icon-container red"><i class="fa fa-motorcycle"></i></div>
                        <div class="title-and-value">
                            <div class="card-title">Delivery Men</div>
                            <asp:Label ID="lbldp" runat="server" Text="22" CssClass="card-value"></asp:Label>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </form>
    <script>
        const menuToggle = document.querySelector('.menu-toggle');
        const body = document.body;

        menuToggle.addEventListener('click', function () {
            body.classList.toggle('sidebar-closed');
        });
    </script>
    </body>
</html>
