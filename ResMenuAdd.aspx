<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ResMenuAdd.aspx.cs" Inherits="Deligo.ResMenuAdd" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Menu List</title>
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
        .sidebar {
            position: fixed;
            top: 70px; left: 0;
            width: 220px; height: 100%;
            background-color: var(--secondary-color);
            padding-top: 20px;
            transition: transform 0.3s ease;
        }
        .sidebar-closed .sidebar { transform: translateX(-220px); }
        .sidebar a { display:flex; align-items:center; gap:10px; padding:12px 20px; text-decoration:none; color: var(--text-dark); font-weight:600; border-radius:0 20px 20px 0; margin:5px 0; transition: all 0.3s ease; }
        .sidebar a:hover, .sidebar a.active { background: var(--primary-color); color:#fff; }

        /* MAIN */
        .main { margin-left: 220px; padding: 20px; margin-top:90px; transition: margin-left 0.3s ease; display:flex; justify-content:flex-end; }
        body.sidebar-closed .menu-management { margin-left:0; }

        /* BUTTON */
        .btn-modern { background: var(--primary-color); color: #fff; border:none; border-radius:25px; padding:10px 25px; font-weight:bold; cursor:pointer; box-shadow: 0 4px 12px rgba(0,0,0,0.2); transition: all 0.3s ease; }
        .btn-modern:hover { opacity: 0.9; transform: translateY(-2px); }

        .menu-management {
            padding: 30px;
            flex: 1;
            margin-left: 220px;     /* Push content right of sidebar */
    padding: 30px;
    margin-top: 80px;       /* Keep below fixed header */
    transition: margin-left 0.3s ease;
        }

        .page-title {
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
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

        /* Categories Navigation */
        .categories-nav {
            display: flex;
            overflow-x: auto;
            gap: 10px;
            margin-bottom: 20px;
            padding-bottom: 10px;
            scrollbar-width: thin;
        }

        .categories-nav::-webkit-scrollbar {
            height: 5px;
        }

        .categories-nav::-webkit-scrollbar-thumb {
            background: #ccc;
            border-radius: 10px;
        }

        .category-btn {
            padding: 10px 20px;
            border: none;
            border-radius: 20px;
            background: var(--white);
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
        }

        .category-btn.active {
            background: var(--ocean-blue);
            color: white;
        }

        /* Menu Items Grid */
        .menu-items-container {
            background: var(--white);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .menu-items-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }

        .menu-item-card {
            border: 1px solid #eee;
            border-radius: 10px;
            overflow: hidden;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .menu-item-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .menu-item-image {
            height: 200px;
            overflow: hidden;
            position: relative;
        }

        .menu-item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .menu-item-card:hover .menu-item-image img {
            transform: scale(1.05);
        }

        .item-status {
            position: absolute;
            top: 10px;
            right: 10px;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .status-available {
            background: rgba(42, 157, 143, 0.2);
            color: var(--ocean-blue);
        }

        .status-unavailable {
            background: rgba(231, 111, 81, 0.2);
            color: #e76f51;
        }

        .menu-item-content {
            padding: 15px;
        }

        .menu-item-title {
            font-size: 18px;
            margin-bottom: 5px;
            color: var(--deep-blue);
        }

        .menu-item-desc {
            color: #777;
            font-size: 14px;
            margin-bottom: 10px;
            display: -webkit-box;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .menu-item-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .menu-item-price {
            font-weight: 600;
            color: var(--ocean-blue);
            font-size: 18px;
        }

        .menu-item-category {
            font-size: 12px;
            padding: 3px 8px;
            background: #f5f7fa;
            border-radius: 10px;
            color: #777;
        }

        .menu-item-actions {
            display: flex;
            justify-content: space-between;
        }

        .action-btn {
            padding: 8px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .edit-btn {
            background: var(--sand-tan);
            color: var(--dark);
        }

        .edit-btn:hover {
            background: #e0b456;
        }

        .delete-btn {
            background: rgba(231, 111, 81, 0.2);
            color: #e76f51;
        }

        .delete-btn:hover {
            background: rgba(231, 111, 81, 0.3);
        }

        .toggle-btn {
            background: rgba(42, 157, 143, 0.2);
            color: var(--ocean-blue);
        }

        .toggle-btn:hover {
            background: rgba(42, 157, 143, 0.3);
        }

        /* MODAL */
        .modal {
            display:none;
            position:fixed;
            inset:0;
            background:rgba(0,0,0,0.5);
            justify-content:center;
            align-items:center;
            z-index:300;
        }
        .modal-content {
            background:#fff;
            padding:30px 35px;
            border-radius:20px;
            width:650px;
            max-width:95%;
            box-shadow:0 12px 28px rgba(0,0,0,0.3);
            position:relative;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px 45px;
            transition: all 0.3s ease;
        }
        .modal-content h2 {
            grid-column: 1 / -1;
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 20px;
            color: var(--text-dark);
        }
        .close {
            position:absolute;
            top:12px;
            right:15px;
            font-size:24px;
            cursor:pointer;
            color:#555;
            transition: all 0.3s ease;
        }
        .close:hover { color: var(--secondary-color); transform: scale(1.1); }

        /* FORM GROUP */
        .form-group {
            display: flex;
            flex-direction: column;
        }
        .form-group label {
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--text-dark);
            font-size: 14px;
        }
        .form-control, .dropdown {
            padding: 12px 14px;
            border-radius: 12px;
            border: 1px solid #ccc;
            font-size: 15px;
            width: 100%;
            transition: all 0.3s ease;
            background-color: #fafafa;
        }
        .form-control:focus, .dropdown:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 10px rgba(42,157,143,0.3);
            background-color: #fff;
        }

        /* 2-COLUMN LAYOUT */
        .two-column-form .form-group.full-width {
            grid-column: 1 / -1;
        }

        /* IMAGE PREVIEW */
        #imagePreview {
            margin-top: 10px;
            max-width: 100%;
            border-radius: 12px;
            display: block;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        /* FORM ACTIONS */
        .form-actions {
            display: flex;
            gap: 10px;
            margin-top: 25px;
            justify-content: flex-end;
        }
        .btn-submit {
            flex: 1;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color:#fff;
            border:none;
            padding:14px;
            border-radius: 14px;
            font-size: 15px;
            font-weight:600;
            cursor:pointer;
            transition: all 0.3s ease;
            box-shadow: 0 6px 14px rgba(42,157,143,0.25);
        }
        .btn-submit:hover { transform: translateY(-2px); box-shadow:0 8px 18px rgba(42,157,143,0.3); }
        .btn-cancel {
            flex: 1;
            background: var(--secondary-color);
            color:#fff;
            border:none;
            padding:10px;
            border-radius:14px;
            display:flex;
            align-items:center;
            justify-content:center;
            gap:8px;
            font-size:15px;
            font-weight:600;
            cursor:pointer;
            transition: all 0.3s ease;
            box-shadow:0 6px 14px rgba(244,162,97,0.25);
        }
        .btn-cancel:hover { background:#c9182b; transform: translateY(-2px); box-shadow:0 8px 18px rgba(201,24,43,0.3); }

        /* MOBILE RESPONSIVE */
        @media(max-width:600px) {
            .modal-content { grid-template-columns: 1fr; padding: 10px 10px; }
            .two-column-form .form-group.full-width { grid-column: 1 / -1; }
            .form-actions { flex-direction: column; gap: 12px; }
            .btn-submit, .btn-cancel { flex: unset; width: 100%; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" enctype="multipart/form-data">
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
            <a href="RestaurantDashboard.aspx" ><i class="fa fa-tachometer"></i> Dashboard</a>
            <a href="ResMenuAdd.aspx" class="active"><i class="fa fa-cutlery"></i> Menu</a>
            <a href="ResOrder.aspx"><i class="fa fa-shopping-cart"></i> Orders</a>
            <a href="ResOrderHistory.aspx"><i class="fa fa-list-alt"></i> Order History</a>
        </div>

        <!-- MAIN CONTENT -->
        <div class="menu-management">
                <div class="page-title">
                    <h1>Menu Management</h1>
                    <div class="action-buttons">
                        <button class="btn btn-primary" id="addButton">
                            <i class="fas fa-plus"></i> Add New Item
                        </button>
                    </div>
                </div>


                <!-- Menu Items Grid -->
                <div class="menu-items-container">
                    <div class="menu-items-grid">
                        <!-- Menu Item 1 -->
                        <asp:Repeater ID="rptMenuItems" runat="server" OnItemCommand="rptMenuItems_ItemCommand">
    <ItemTemplate>
        <div class="menu-item-card">
            <div class="menu-item-image">
                <img src='/uploads/<%# Eval("Itemimg") %>' alt='<%# Eval("ItemName") %>' />
                <span class="item-status <%# Convert.ToBoolean(Eval("Isavail")) ? "status-available" : "status-unavailable" %>">
                    <%# Convert.ToBoolean(Eval("Isavail")) ? "Available" : "Unavailable" %>
                </span>
            </div>

            <div class="menu-item-content">
                <h3 class="menu-item-title"><%# Eval("ItemName") %></h3>
                <p class="menu-item-desc"><%# Eval("ItemDesc") %></p>

                <div class="menu-item-meta">
                    <span class="menu-item-price"><%# String.Format("{0:N0} MMK", Eval("Itemprice")) %></span>
                </div>

                <div class="menu-item-actions">
                    <asp:LinkButton ID="btnEdit" runat="server" CssClass="action-btn edit-btn"
                        CommandName="EditItem" CommandArgument='<%# Eval("Itemid") %>'>
                        <i class="fas fa-edit"></i> Edit
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnDelete" runat="server" CssClass="action-btn delete-btn"
                        CommandName="DeleteItem" CommandArgument='<%# Eval("Itemid") %>' 
                        OnClientClick="return confirm('Are you sure you want to delete this item?');">
                        <i class="fas fa-ban"></i> Delete
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

                    </div>
                    </div>

        <!-- MODAL FORM -->
        <div id="addFormModal" class="modal">
            <div class="modal-content two-column-form">
                <span class="close">&times;</span>
                <h2>Add New Menu Item</h2>

                <div class="form-group">
                    <label for="itemName">Name</label>
                    <asp:TextBox ID="itemName" runat="server" CssClass="form-control" placeholder="Enter item name..." required></asp:TextBox>
                </div>

               <div class="form-group">
                    <label for="itemDesc">Description</label>
                    <asp:TextBox ID="itemdesc" runat="server" CssClass="form-control" placeholder="Enter item description..." required></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="itemPrice">Price (MMK)</label>
                    <asp:TextBox ID="itemPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="0" required></asp:TextBox>
                </div>

                <div class="form-group">
                    <label for="itemImage">Upload Image</label>
                    <asp:FileUpload ID="itemImage" runat="server" CssClass="form-control" accept="image/*" onchange="previewImage(this)" />
                </div>

                <div class="form-group">
                    <label for="Category">Category</label>
                    <asp:DropDownList ID="Category" runat="server" CssClass="dropdown">
                        <asp:ListItem>All</asp:ListItem>
                        <asp:ListItem>Food</asp:ListItem>
                        <asp:ListItem>Juice</asp:ListItem>
                        <asp:ListItem>Coffee</asp:ListItem>
                        <asp:ListItem>Sea Food</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group full-width">
                    <label>Available</label>
                    <asp:RadioButtonList ID="AvailableList" runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem Text="Yes" Value="Yes" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="No" Value="No"></asp:ListItem>
                    </asp:RadioButtonList>
                </div>

                <div class="form-actions full-width">
                    <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn-submit" OnClick="SaveMenuItem" />
                </div>
            </div>
        </div>

        <!-- EDIT MODAL FORM -->
<div id="editFormModal" class="modal">
    <div class="modal-content two-column-form">
        <span class="close">&times;</span>
        <h2>Edit Menu Item</h2>

        <asp:HiddenField ID="editItemId" runat="server" />

        <div class="form-group">
            <label for="editName">Name</label>
            <asp:TextBox ID="editName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="editDesc">Description</label>
            <asp:TextBox ID="editDesc" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="editPrice">Price (MMK)</label>
            <asp:TextBox ID="editPrice" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
        </div>
        <!-- Edit modal excerpt -->
<div class="form-group">
    <label for="editImage">Upload Image</label>
    <asp:FileUpload ID="editImage" runat="server" CssClass="form-control" accept="image/*" onchange="previewEditImage(this)" />
</div>


        <div class="form-group">
            <label for="editCategory">Category</label>
            <asp:DropDownList ID="editCategory" runat="server" CssClass="dropdown">
                <asp:ListItem>All</asp:ListItem>
                <asp:ListItem>Food</asp:ListItem>
                <asp:ListItem>Juice</asp:ListItem>
                <asp:ListItem>Coffee</asp:ListItem>
                <asp:ListItem>Sea Food</asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="form-group full-width">
            <label>Available</label>
            <asp:RadioButtonList ID="editAvailable" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                <asp:ListItem Text="No" Value="No"></asp:ListItem>
            </asp:RadioButtonList>
        </div>

        <div class="form-actions full-width">
            <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn-submit" OnClick="UpdateMenuItem" UseSubmitBehavior="false"/>
        </div>
    </div>
</div>

    </form>

    <script>
        const sidebar = document.getElementById('sidebar');
        const menuToggle = document.querySelector('.menu-toggle');
        menuToggle.addEventListener('click', ()=> {
            sidebar.classList.toggle('closed');
        document.body.classList.toggle('sidebar-closed');
        });

        // Get both modals
        const addModal = document.getElementById("addFormModal");
        const editModal = document.getElementById("editFormModal");

        // Get buttons (example: your Add button opens Add modal, you might also have an Edit button later)
        const addButton = document.getElementById("addButton");

        // Get all close buttons
        const closeBtns = document.querySelectorAll(".close");

        // Open Add modal when Add button is clicked
        if (addButton) {
            addButton.addEventListener("click", () => addModal.style.display = "flex");
        }

        // Close modal when clicking any close button
        closeBtns.forEach(btn => {
            btn.addEventListener("click", () => {
                btn.closest(".modal").style.display = "none"; // closes the parent modal
        });
        });

        // Close modal when clicking outside
        window.addEventListener("click", e => {
            if (e.target.classList.contains("modal")) {
                e.target.style.display = "none";
        }
        });




        function previewImage(input) {
            const preview = document.getElementById('imagePreview');
            if(input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = e => { preview.src = e.target.result; preview.style.display="block"; };
            reader.readAsDataURL(input.files[0]);
        }
        }

        function previewEditImage(input) {
            const preview = document.getElementById('editImagePreview');
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = e => { preview.src = e.target.result; preview.style.display = "block"; };
            reader.readAsDataURL(input.files[0]);
        }
        }
    </script>
</body>
</html>
