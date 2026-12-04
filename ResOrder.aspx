<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResOrder.aspx.cs" Inherits="Deligo.ResOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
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
            --text-muted: #555;
            --btn-color: #4CAF50;
            --btn-hover: #45a049;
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

        /* when closed */
        .sidebar-closed .sidebar {
            transform: translateX(-220px);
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

        /* CONTENT */
        .content-wrapper {
            padding: 100px 20px 20px 20px;
            margin-left: 220px; /* default offset because sidebar is open */
            transition: margin-left 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        body.sidebar-closed .content-wrapper {
            margin-left: 0;
        }

        .search-container {
            position: relative;
            width: 100%;
            max-width: 400px;
            margin-bottom: 20px;
        }

            .search-container input {
                width: 100%;
                padding: 10px 10px 10px 40px;
                border: 1px solid #ccc;
                border-radius: 25px;
                font-size: 16px;
                box-sizing: border-box;
                background-color: var(--card-bg);
            }

            .search-container .search-icon {
                position: absolute;
                left: 15px;
                top: 50%;
                transform: translateY(-50%);
                color: #888;
                pointer-events: none;
            }

        .main {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            width: 100%;
        }

        .order-card {
            background-color: var(--card-bg);
            border-radius: 12px;
            padding: 20px;
            width: 280px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            display: flex;
            flex-direction: column;
        }

            .order-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
            }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
            margin-bottom: 15px;
        }

            .order-header h3 {
                margin: 0;
                color: var(--primary-color);
                font-size: 18px;
            }

            .order-header .order-id {
                font-size: 14px;
                color: var(--text-muted);
            }

        .order-details p {
            margin: 5px 0;
            font-size: 13px;
            display: flex;
            justify-content: space-between;
            border-bottom: 1px dotted #ccc;
            padding-bottom: 3px;
        }

            .order-details p:last-child {
                border-bottom: none;
                padding-bottom: 0;
            }

            .order-details p strong {
                color: var(--text-dark);
            }

        .button-group {
            margin-top: auto;
            display: flex;
            justify-content: flex-end;
            padding-top: 15px;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            color: #fff;
            background-color: var(--btn-color);
            transition: background-color 0.3s ease;
            font-weight: bold;
        }

            .btn:hover {
                background-color: var(--btn-hover);
            }

        .driver-list {
            margin: 10px 0;
            padding: 10px;
            border: 1px solid #ccc;
            background: #f9f9f9;
        }

        @media (max-width: 768px) {
            .content-wrapper {
                margin-left: 0;
            }

            .sidebar {
                width: 200px;
            }

            .order-card {
                width: 90%;
            }
        }
    </style>
    <title>Order Dashboard</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-container">
            <div class="menu-toggle" onclick="toggleMenu()">
                <i class="fa fa-reorder"></i>
            </div>
            <div class="logo">
                <i class="fas fa-fish"></i>
                Myeik-DeliGo
            </div>
            <asp:LinkButton ID="btnresaccount" runat="server" CssClass="profile-container" OnClick="btnresaccount_Click"><i class="fa fa-user"></i></asp:LinkButton>
        </div>

        <!-- Sidebar (default open) -->
        <div class="sidebar" id="sidebar">
            <a href="RestaurantDashboard.aspx"><i class="fa fa-tachometer"></i>Dashboard</a>
            <a href="ResMenuAdd.aspx"><i class="fa fa-cutlery"></i>Menu</a>
            <a href="ResOrder.aspx" class="active"><i class="fa fa-shopping-cart"></i>Orders</a>
            <a href="ResOrderHistory.aspx"><i class="fa fa-list-alt"></i>Order History</a>
        </div>

        <div class="content-wrapper">
            <h1 align="center">Orders</h1>
            <div class="main" id="main-content">
                <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
                    <ItemTemplate>
                        <div class="order-card">
                            <div class="order-header">
                                <span class="order-id"><%# Eval("orderid") %></span>
                                <asp:Label ID="lblconfirm" runat="server" Text="" CssClass="order-id"></asp:Label>
                            </div>
                            <hr />
                            <div class="order-details">
                                <p><strong>Customer Name:</strong> <%# Eval("CustomerName") %></p>
                                <p><strong>Phone:</strong> <%# Eval("phone") %></p>
                                <p><strong>Items:</strong> <%# Eval("Items") %></p>
                                <p><strong>Total Price:</strong> <%# Eval("totalamount") %> MMK</p>
                                <p><strong>Order Date:</strong> <%# Eval("ordertime", "{0:yyyy-MM-dd}") %></p>
                            </div>
                            <div class="button-group">
                                <asp:Button ID="btnDone" runat="server" Text="Ready To Deliver" CommandArgument='<%# Eval("orderid") %>' CssClass="btn" OnCommand="btnDone_Command" />
                            </div>
                        </div>

                    </ItemTemplate>
                </asp:Repeater>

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
