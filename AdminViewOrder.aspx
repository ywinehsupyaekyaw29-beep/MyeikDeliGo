<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminViewOrder.aspx.cs" Inherits="Deligo.AdminViewOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Myeik-DeliGo - Order Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Style/AdminViewOrder.css">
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
                    <asp:LinkButton ID="btnadminvieworder" runat="server" class="menu-link active" OnClick="btnadminvieworder_Click">
                        <i class="fas fa-shopping-bag"></i>
                        <span>Orders</span>
                    </asp:LinkButton>
                </li>
               
                <li class="menu-item">
                    <asp:LinkButton ID="btnadminuser" runat="server" class="menu-link" OnClick="btnadminuser_Click">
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

            <!-- Order Management Content -->
            <div class="order-management">
                <div class="page-title">
                    <h1>Order Management</h1>
                </div>

                
                <!-- Orders Table -->
                <div class="orders-container">
                    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
    CssClass="orders-table" OnRowCommand="gvOrders_RowCommand" BorderColor="Transparent">
    <Columns>
        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
        <asp:BoundField DataField="OrderTime" HeaderText="Date & Time" 
            DataFormatString="{0:dd MMM yyyy, hh:mm tt}" />
        <asp:BoundField DataField="ItemCount" HeaderText="Items" />
        <asp:BoundField DataField="TotalAmount" HeaderText="Amount" 
            DataFormatString="{0:N0} MMK" />
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <span class="status status-<%# Eval("Status").ToString().ToLower() %>">
                    <%# Eval("Status") %>
                </span>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:BoundField DataField="res_name" HeaderText="Restaurant" />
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
</body>
</html>
