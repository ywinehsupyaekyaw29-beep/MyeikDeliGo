<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResAccount.aspx.cs" Inherits="Deligo.ResAccount" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Restaurant Account</title>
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
            --light-gray: #f5f7f9;
            --gray: #dfe4ea;
            --success: #2ecc71;
            --warning: #f39c12;
            --error: #e74c3c;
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
            font-size: 20px;
            font-weight: 600;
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
            gap: 15px;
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
            width: 100%; /* Reduce width inside grid */
    max-width: 400px; /* Prevent overlapping */
    padding: 10px 12px;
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
            .main-content { margin-left: 0; padding: 100px 10px 20px 10px; }
            .delivery-table th, .delivery-table td { padding: 10px; font-size: 13px; }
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
            <!-- Account Layout -->
        <section class="container account-layout">
            <!-- Account Sidebar -->
            <div class="account-sidebar">
                <div class="user-profile">
                    <h2 class="user-name"><asp:Label ID="lblUserName" runat="server" Text="Restaurant Info"></asp:Label></h2>
                </div>

                <ul class="account-menu">
                    <li><asp:Button ID="btnProfile" runat="server" CssClass="menu-btn active" Text="Restaurant Information" OnClick="btnProfile_Click" /></li>
                    <li><asp:Button ID="btnPassword" runat="server" CssClass="menu-btn" Text="Change Password" OnClick="btnPassword_Click" /></li>
                    <li><asp:Button ID="btnLogout" runat="server" CssClass="menu-btn logout-btn" Text="Logout" OnClick="btnLogout_Click" /></li>
                </ul>
            </div>

            <!-- Profile Section -->
<asp:Panel ID="ProfilePanel" runat="server" CssClass="account-content">
    <div class="content-header">
        <h2 class="content-title">Restaurant Information</h2>
        <asp:Button ID="btnEditProfile" runat="server" CssClass="btn" Text="Edit Info" OnClick="btnEditProfile_Click" />
    </div>

    <div class="form-grid">
        <div class="form-group">
            <label for="txtFirstName">Restaurant Name</label>
            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="txtEmail">Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="txtaddress">Address</label>
            <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="txtowner">Owner</label>
            <asp:TextBox ID="txtowner" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="txtdescription">Description</label>
            <asp:TextBox ID="txtdescription" runat="server" CssClass="form-control" ReadOnly="true" TextMode="MultiLine" Rows="4"></asp:TextBox>
        </div>
        <div class="form-group">
            <label for="ddlOC">Open/Close</label>
            <asp:DropDownList ID="ddlOC" runat="server" CssClass="form-control" Enabled="false">
                <asp:ListItem Text="Open" Value="1"></asp:ListItem>
                <asp:ListItem Text="Closed" Value="0"></asp:ListItem>
            </asp:DropDownList>
        </div>
    </div>

    <asp:Button ID="btnSaveProfile" runat="server" CssClass="btn" Text="Save Changes" Visible="false" OnClick="btnSaveProfile_Click" />
    <asp:Button ID="btnCancelEdit" runat="server" CssClass="btn btn-outline" Text="Cancel" Visible="false" OnClick="btnCancelEdit_Click" />
</asp:Panel>



            <!-- Password Section -->
            <asp:Panel ID="PasswordPanel" runat="server" CssClass="account-content" Visible="false">
                <div class="content-header">
                    <h2 class="content-title">Change Password</h2>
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
