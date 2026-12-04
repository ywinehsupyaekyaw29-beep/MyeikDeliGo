<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeliveryHistory.aspx.cs" Inherits="Deligo.DeliveryHistory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delivery History</title>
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

        .menu-toggle { font-size: 28px; color: var(--text-dark); cursor: pointer;  margin-right:50px;}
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
            width: 45px; height: 45px;
            border-radius: 50%;
            background-color: #e0e0e0;
            display: flex; justify-content: center; align-items: center;
            cursor: pointer; margin-left: auto; margin-right: 30px;text-decoration: none;
        }
        .profile-container i { font-size: 22px; color: var(--text-dark); }

        /* SIDEBAR */
        .sidebar {
            position: fixed; top: 70px; left: 0;
            width: 220px; height: 100%;
            background-color: var(--secondary-color);
            padding-top: 20px;
            transform: translateX(0);
            transition: transform 0.3s ease;
            z-index: 90;
        }

        .sidebar a {
            display: flex; align-items: center; gap: 10px;
            padding: 12px 20px;
            text-decoration: none;
            color: var(--text-dark); font-weight: 600;
            border-radius: 0 20px 20px 0; margin: 5px 0;
            transition: all 0.3s ease;
        }

        .sidebar a:hover, .sidebar a.active { background-color: var(--primary-color); color: #fff; }

        .sidebar-closed .sidebar { transform: translateX(-220px); }

        /* CONTENT */
        .content-wrapper {
            margin-left: 220px; padding: 90px 20px 20px 20px;
            transition: margin-left 0.3s ease;
        }
        .sidebar-closed .content-wrapper { margin-left: 0; }

        /* TABLE */
        .table-container {
            background-color: var(--card-bg);
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            overflow-x: auto;
            max-width: 1000px;
            margin: 0 auto;
        }
        table { width: 100%; border-collapse: collapse; }
        th, td { text-align: left; padding: 12px; border-bottom: 1px solid #ddd; }
        th { background-color: var(--primary-color); color: #fff; }
        tr:hover { background-color: #f4f7f8; }

        
        .orders-table {
            width: 100%;
            border-radius: 10px;
            border-collapse: collapse;
            min-width: 800px;
        }

        .orders-table th, .orders-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .orders-table th {
            background: var(--primary-color);
            font-weight: 600;
            color: #fff;
            position: sticky;
            top: 0;
        }

        .orders-table tr:hover {
            background-color: #f9f9f9;
        }

        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
            display: inline-block;
            text-align: center;
            min-width: 90px;
        }

        

        .status-pending {
            background: rgba(233, 196, 106, 0.2);
            color: var(--sand-tan);
        }

        .status-driverassigning {
            background: rgba(42, 157, 143, 0.2);
            color: var(--deep-blue);
        }

        .status-outofderivery {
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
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
            <a href="DeliveryPersonDashboard.aspx"><i class="fa fa-cutlery"></i> Request Order</a>
            <a href="Order Confirm.aspx"><i class="fa fa-shopping-cart"></i> Orders Confirm</a>
            <a href="DeliveryHistory.aspx" class="active"><i class="fa fa-list-alt"></i> Delivery History</a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="content-wrapper">
            <h1 align="center">Delivery History</h1>
            <div class="table-container">
                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
    CssClass="orders-table" OnRowCommand="gvOrders_RowCommand" BorderColor="Transparent">
    <Columns>
        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
        <asp:BoundField DataField="OrderTime" HeaderText="Date & Time" 
            DataFormatString="{0:dd MMM yyyy, hh:mm tt}" />
        <asp:BoundField DataField="ItemCount" HeaderText="Items" />
        <asp:BoundField DataField="RestaurantName" HeaderText="Restaurant" />
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <span class="status status-<%# Eval("Status").ToString().ToLower() %>">
                    <%# Eval("Status") %>
                </span>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <asp:LinkButton ID="lnkView" runat="server" 
                    CommandName="ViewDetails" 
                    CommandArgument='<%# Eval("OrderID") %>'
                    CssClass="view-details">
                    <i class="fas fa-eye"></i>
                </asp:LinkButton>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
            </div>
        </div>

              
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
