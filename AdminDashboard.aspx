<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="Deligo.AdminDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Style/AdminDashboard.css">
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
                    <asp:LinkButton ID="btnadmindashboard" runat="server" class="menu-link active" OnClick="btnadmindashboard_Click">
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

            <!-- Dashboard Content -->
            <div class="dashboard">
                <div class="page-title">
                    <h1>Dashboard</h1>
                </div>

                <!-- Stats Cards -->
                <div class="stats-cards">
                    <div class="stat-card">
                        <div class="stat-icon orders-icon">
                            <i class="fas fa-shopping-bag"></i>
                        </div>
                        <div class="stat-info">
                            <asp:Label ID="lbltotalorder" runat="server" Text="totalorder" CssClass="stat-info-label"></asp:Label>
                            <p>Total Orders</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon customers-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-info">
                            <asp:Label ID="lblcus" runat="server" Text="Label" CssClass="stat-info-label"></asp:Label>
                            <p>Total Customers</p>
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-icon pending-icon">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-info">
                            <asp:Label ID="lblporder" runat="server" Text="Label" CssClass="stat-info-label"></asp:Label>
                            <p>Pending Orders</p>
                        </div>
                    </div>
                </div>

                <!-- Recent Orders -->
                <div class="recent-orders">
                    <div class="section-title">
                        <h2>Recent Orders</h2>
                        <a href="AdminViewOrder.aspx" class="view-all">View All</a>
                    </div>
                    <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="orders-table" GridLines="None">
    <Columns>
        <asp:BoundField DataField="orderid" HeaderText="Order ID" />
        <asp:BoundField DataField="customername" HeaderText="Customer" />
        <asp:BoundField DataField="restaurantname" HeaderText="Restaurant" />
        <asp:BoundField DataField="ordertime" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
        <asp:BoundField DataField="totalamount" HeaderText="Amount" DataFormatString="{0:N0} MMK" />
        
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <span class='status <%# "status-" + Eval("status").ToString().ToLower() %>'>
                    <%# Eval("status") %>
                </span>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
                </div>
            </div>
        </div>
    </div>
    </form>
</body>
</html>
