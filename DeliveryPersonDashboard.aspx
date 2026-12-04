<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeliveryPersonDashboard.aspx.cs" Inherits="Deligo.DeliveryPersonDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delivery Person Dashboard</title>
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
            margin-left: 220px;
        }

        .sidebar-closed .main-content {
            margin-left: 0;
        }

        /* Dashboard Container */
        .dashboard-container {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
            width: 100%;
            max-width: 1100px;
            justify-content: center;
        }

        /* Order Card */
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

        /* Alignments for Labels and Values */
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

        /* Buttons Aligning Side by Side */
        .button-group {
            display: flex;
            gap: 12px;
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
            background-color: #5cb85c;
        }

        .button-group .btn-confirm:hover {
            background-color: #4cae4c;
        }

        .button-group .btn-cancel {
            background-color: #ff6b81;
        }

        .button-group .btn-cancel:hover {
            background-color: #f44336;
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
            <asp:LinkButton ID="btnresaccount" runat="server" CssClass="profile-container">
                <i class="fa fa-user"></i>
            </asp:LinkButton>
        </div>

        <div class="sidebar" id="sidebar">
            <a href="DeliveryPersonDashboard.aspx" class="active"><i class="fa fa-cutlery"></i> Request Order</a>
            <a href="Order Confirm.aspx"><i class="fa fa-shopping-cart"></i> Orders Confirm</a>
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
                                    CommandName="Confirm" 
                                    CommandArgument='<%# Eval("orderid") %>' Text="Confirm"/>
                                <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-cancel"
                                    CommandName="Cancel" 
                                    CommandArgument='<%# Eval("orderid") %>' Text="Cancel"/>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>

    <script>
        const body = document.body;
        const menuToggle = document.querySelector('.menu-toggle');

        menuToggle.addEventListener('click', function () {
            body.classList.toggle('sidebar-closed');
        });
    </script>
</body>
</html>