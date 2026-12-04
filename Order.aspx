<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="Deligo.Order" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Myeik DeliGo - Confirm Your Order</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --ocean-blue: #2a9d8f;
            --sand-tan: #e9c46a;
            --coral: #f4a261;
            --deep-blue: #264653;
            --seafoam: #8ecae6;
            --light-sand: #fefae0;
            --white: #ffffff;
            --dark: #264653;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, var(--seafoam) 0%, var(--ocean-blue) 100%);
            color: var(--dark);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .container {
            max-width: 900px;
            width: 100%;
            background: var(--white);
            border-radius: 12px;
            overflow: hidden;
            margin: auto;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }
        
        header {
            background: linear-gradient(to right, var(--deep-blue), var(--ocean-blue));
            color: var(--white);
            padding: 25px 15px 35px 15px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .header-content {
            position: relative;
            z-index: 2;
        }
        
        .wave {
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 100%;
            height: 30px;
            background: url('data:image/svg+xml;utf8,<svg viewBox="0 0 1200 120" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg" fill="%23fefae0"><path d="M0 0v46.29c47.79 22.2 103.59 32.17 158 28 70.36-5.37 136.33-33.31 206.8-37.5 73.84-4.36 147.54 16.88 218.2 35.26 69.27 18 138.3 24.88 209.4 13.08 36.15-6 69.85-17.84 104.45-29.34C989.49 25 1113-14.29 1200 52.47V0z" /></svg>') no-repeat center bottom;
            background-size: 100% 100%;
        }
        
        h1 {
            font-size: 1.8rem;
            margin-bottom: 4px;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.3);
        }
        
        .tagline {
            font-size: 0.95rem;
            opacity: 0.9;
        }
        
        .order-container {
            padding: 25px;
            background: var(--light-sand);
        }
        
        .form-title {
            font-size: 1.4rem;
            color: var(--ocean-blue);
            margin-bottom: 20px;
            text-align: center;
            padding-bottom: 6px;
            border-bottom: 2px solid var(--coral);
        }

        .order-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            align-items: start;
        }
        
        .order-details {
            background: var(--white);
            border-radius: 8px;
            padding: 18px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.05);
            height: 100%;
        }
        
        .detail-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            padding: 6px 0;
            border-bottom: 1px dashed var(--seafoam);
            font-size: 0.95rem;
        }
        
        .total-row {
            display: flex;
            justify-content: space-between;
            font-size: 1.2rem;
            font-weight: 700;
            margin-top: 10px;
            padding-top: 10px;
            border-top: 2px solid var(--coral);
            color: var(--deep-blue);
        }
        
        .form-group {
            margin-bottom: 12px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--deep-blue);
        }
        
        .form-group input, .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1.5px solid var(--seafoam);
            border-radius: 6px;
            font-size: 0.95rem;
            transition: border-color 0.3s;
        }
        
        .form-group input:focus, .form-control:focus {
            border-color: var(--ocean-blue);
            outline: none;
        }
        
        .readonly-input {
            background-color: #f5f5f5;
            font-weight: 600;
            color: var(--deep-blue);
        }
        
        .confirm-btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: var(--coral);
            color: var(--dark);
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 700;
            margin-top: 18px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
        }
        
        .confirm-btn:hover {
            background: var(--sand-tan);
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }
        
        .confirm-btn:active {
            transform: translateY(0);
        }
        
        .back-btn {
            display: inline-block;
            padding: 8px 16px;
            background: var(--seafoam);
            color: var(--dark);
            border: none;
            border-radius: 6px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-top: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .back-btn:hover {
            background: var(--ocean-blue);
            color: white;
        }

        @media (max-width: 768px) {
            .order-grid {
                grid-template-columns: 1fr;
            }
            
            body {
                padding: 10px;
            }
            
            .order-container {
                padding: 15px;
            }
            
            h1 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <form id="form1" runat="server">
            
            <header>
                <div class="header-content">
                    <h1>Myeik - DeliGo</h1>
                    <p class="tagline">Confirm your order details</p>
                </div>
                <div class="wave"></div>
            </header>
            
            <div class="order-container">
                <h2 class="form-title">Order Information</h2>
                
                <div class="order-grid">
                    <div class="order-details">
                        <h3 style="color: #0077b6; margin-bottom: 12px; font-size: 1.1rem;">Order Summary</h3>

                        <div class="detail-row">
                            <span>Selected Items:</span>
                            <asp:Label ID="lblSelectedItems" runat="server" Text="Chicken Biryani, Fresh Lime Juice"></asp:Label>
                        </div>

                        <div class="detail-row">
                            <span>Items Total:</span>
                            <asp:Label ID="lblItemsTotal" runat="server" Text="0 MMK"></asp:Label>
                        </div>

                        <div class="detail-row">
                            <span>Delivery Fee:</span>
                            <asp:Label ID="lblDeliveryFee" runat="server" Text="1,500 MMK"></asp:Label>
                        </div>

                        <div class="total-row">
                            <span>Total Amount:</span>
                            <asp:Label ID="lblTotalAmount" runat="server" Text="0 MMK"></asp:Label>
                        </div>
                    </div>

                    <div class="form-section">
                        <div class="form-group">
                            <label for="txtPhone"><i class="fas fa-phone"></i> Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="ဖုန်းနံပါတ်ရိုက်ထည့်ပါ"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="* Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Dropdown for Delivery Location Selection -->
                        <div class="form-group">
                            <label for="ddlLocation"><i class="fas fa-map-marked-alt"></i> Select Delivery Area</label>
                            <asp:DropDownList ID="ddlLocation" runat="server" CssClass="form-control" onchange="calculateTotal()">
                                <asp:ListItem Value="3000">မြိတ်မြို့အတွင်း/ရှမ်းချောင်းရပ်ကွက်အထိ3,000 MMK</asp:ListItem>
                                
                                <asp:ListItem Value="5000"> မြို့အပြင်- 5,000 MMK</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <!-- Address Field with 'Please your address' Placeholder -->
                        <div class="form-group">
                            <label for="txtAddress"><i class="fas fa-map-marker-alt"></i> Delivery Address</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="လိပ်စာအပြည့်အစုံရေးပေးပါ"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="* Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="form-group">
                            <label for="txtTotal"><i class="fas fa-receipt"></i> Total Amount to Pay</label>
                            <asp:TextBox ID="txtTotal" runat="server" CssClass="readonly-input form-control" ReadOnly="true" Text=""></asp:TextBox>
                        </div>

                        <asp:Button ID="btnConfirm" runat="server" Text="✔ Confirm Order" CssClass="confirm-btn" OnClick="btnConfirm_Click" />

                        <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="CusRes.aspx" CssClass="back-btn">
                            <i class="fas fa-arrow-left"></i> Back to Menu
                        </asp:HyperLink>
                    </div>
                </div>
            </div>

            <asp:HiddenField ID="hfGrandTotal" runat="server" />
            <asp:HiddenField ID="hfCartData" runat="server" />
        </form>
    </div>

    <script type="text/javascript">
        window.onload = function () {
            calculateTotal();
        };

        function calculateTotal() {
            const cart = JSON.parse(localStorage.getItem("cart")) || [];
            const cartTotal = localStorage.getItem("cartTotal") || "0 MMK";

            let itemsList = cart.map(function (item) {
                return item.name + " (x" + item.quantity + ")";
            }).join(", ");

            // Get selected delivery fee from DropDownList
            const ddlLocation = document.getElementById("<%= ddlLocation.ClientID %>");
            const deliveryFee = parseInt(ddlLocation.value) || 0;

            let itemsTotal = parseInt(cartTotal.replace(/[^\d]/g, "")) || 0;
            let grandTotal = itemsTotal + deliveryFee;

            // Update UI elements
            document.getElementById("<%= lblSelectedItems.ClientID %>").innerText = itemsList || "No items selected";
            document.getElementById("<%= lblItemsTotal.ClientID %>").innerText = itemsTotal.toLocaleString() + " MMK";
            document.getElementById("<%= lblDeliveryFee.ClientID %>").innerText = deliveryFee.toLocaleString() + " MMK";
            document.getElementById("<%= lblTotalAmount.ClientID %>").innerText = grandTotal.toLocaleString() + " MMK";

            // Update form inputs and hidden fields
            document.getElementById("<%= hfGrandTotal.ClientID %>").value = grandTotal;
            document.getElementById("<%= txtTotal.ClientID %>").value = grandTotal.toLocaleString() + " MMK";
            document.getElementById("<%= hfCartData.ClientID %>").value = JSON.stringify(cart);
        }
    </script>
</body>
</html>