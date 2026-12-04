<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResDriver.aspx.cs" Inherits="Deligo.ResDriver" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Delivery Driver </title>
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
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-dark);
            margin: 0;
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
        .menu-toggle { font-size: 28px; cursor: pointer; margin-right: 50px; color: var(--text-dark); }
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
       /* SIDEBAR */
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
    transform: translateX(0); /* default visible */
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

.sidebar a:hover, .sidebar a.active { 
    background-color: var(--primary-color); 
    color: #fff; 
}

/* MAIN CONTENT adjust when sidebar hidden */
body.sidebar-hidden .main-content {
    margin-left: 0;
}

body .main-content {
    margin-left: 220px; /* default sidebar width */
    transition: margin-left 0.3s ease;
}



        /* MAIN CONTENT */
        .main-content {
            padding: 130px 20px 20px 20px;
            margin-left: 220px;
            transition: margin-left 0.3s ease;
        }
        body.sidebar-closed .main-content { margin-left: 0; }


        /* Table Styling */
        .delivery-table {
            width: 100%;
            border-collapse: collapse;
            background-color: var(--card-bg);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .delivery-table th, .delivery-table td {
            padding: 15px 20px;
            text-align: left;
            font-size: 14px;
        }
        .delivery-table th {
            background-color: var(--primary-color);
            color: #fff;
            text-transform: uppercase;
        }
        .delivery-table tr:nth-child(even) { background-color: #f9f9f9; }
        .delivery-table tr:hover { background-color: #e0f2f1; }

        .price { text-align: right; font-weight: bold; }

        /* Button select */
        .btn-select {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            border: none;
            cursor: pointer;
            background-color: blueviolet;
            color: orangered;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .btn-select.selected { background-color: var(--chk-selected-color); }
        .btn-select:hover { background-color: var(--btn-hover-color); color: rosybrown; }

        @media (max-width: 768px) {
            .main-content { margin-left: 0; padding: 100px 10px 20px 10px; }
            .delivery-table th, .delivery-table td { padding: 10px; font-size: 13px; }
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

        <!-- SIDEBAR -->
        <div class="sidebar" id="sidebar">
            <a href="RestaurantDashboard.aspx"><i class="fa fa-tachometer"></i> Dashboard</a>
            <a href="ResMenuAdd.aspx"><i class="fa fa-cutlery"></i> Menu</a>
            <a href="ResOrder.aspx"><i class="fa fa-shopping-cart"></i> Orders</a>
            <a href="ResOrderHistory.aspx"><i class="fa fa-list-alt"></i> Order History</a>
        </div>

        <div class="main-content">
            <h1 align="center">Delivery Men</h1>

            <asp:GridView ID="gvDeliveries" runat="server" AutoGenerateColumns="False"
                CssClass="delivery-table" GridLines="None" DataKeyNames="ID"
                OnRowCommand="gvDeliveries_RowCommand">
                <Columns>
                    <asp:BoundField DataField="ID" HeaderText="#" />
                    <asp:BoundField DataField="Name" HeaderText="Name" />
                    <asp:BoundField DataField="Phone" HeaderText="Phone" />
                    <asp:BoundField DataField="Email" HeaderText="Address" />
                    <asp:TemplateField HeaderText="Select">
                        <ItemTemplate>
                            <asp:Button ID="btnSelect" runat="server" Text="✔"
                                CommandName="SelectRow" CommandArgument='<%# Eval("ID") %>'
                                CssClass= "btn-select" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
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
