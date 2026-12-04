<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="Deligo.Signup" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Sign Up - Myeik-DeliGo</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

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
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }


        .container {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 100%;
            max-width: 1000px;
        }


        .bigfish {
            font-size: 60px;
            color: white;
        }


        .logo {
            margin-bottom: 30px;
            text-align: center;
        }


        .logo h1 {
            color: white;
            font-size: 2.8rem;
            margin-bottom: 10px;
        }


        .logo p {
            color: var(--deep-blue);
            font-size: 1.2rem;
        }


        .signup-card {
            background-color: var(--white);
            border-radius: 15px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 900px;
            overflow: hidden;
            display: flex;
        }


        .signup-form {
            flex: 1;
            padding: 40px;
        }


        .welcome-text {
            margin-bottom: 30px;
        }


        .welcome-text h2 {
            color: var(--deep-blue);
            font-size: 2rem;
            margin-bottom: 10px;
        }


        .welcome-text p {
            color: var(--dark);
            opacity: 0.8;
        }


        .form-row {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }


        .form-group {
            flex: 1;
            margin-bottom: 15px;
        }


        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: var(--deep-blue);
            font-weight: 500;
        }


        .input-with-icon {
            position: relative;
        }


        .input-with-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--ocean-blue);
        }


        .input-with-icon input,
        .input-with-icon select {
            width: 100%;
            padding: 15px 45px 15px 45px;
            border: 2px solid #e1e1e1;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }


        .input-with-icon input:focus,
        .input-with-icon select:focus {
            border-color: var(--ocean-blue);
            outline: none;
            box-shadow: 0 0 0 3px rgba(42, 157, 143, 0.2);
        }


        /* =====================================
           HIDE MICROSOFT EDGE PASSWORD EYE
           ===================================== */

        input[type="password"]::-ms-reveal,
        input[type="password"]::-ms-clear {
            display: none;
        }


        /* =====================================
           PASSWORD EYE ICON
           ===================================== */

        .input-with-icon .password-eye {
            position: absolute !important;
            left: auto !important;
            right: 15px !important;
            top: 50% !important;
            transform: translateY(-50%) !important;

            color: #777 !important;

            cursor: pointer;

            z-index: 10;

            font-size: 16px;
        }


        .input-with-icon .password-eye:hover {
            color: var(--ocean-blue) !important;
        }


        /* =====================================
           PASSWORD MATCH MESSAGE
           ===================================== */

        .password-message {
            margin-top: 6px;
            font-size: 13px;
            font-weight: 600;
            min-height: 18px;
        }


        .password-message.error {
            color: #e63946;
        }


        .password-message.success {
            color: var(--ocean-blue);
        }


        .terms {
            display: flex;
            align-items: flex-start;
            margin: 20px 0;
        }


        .terms input {
            margin-right: 10px;
            margin-top: 5px;
            accent-color: var(--ocean-blue);
        }


        .terms label {
            color: var(--dark);
            font-size: 0.9rem;
        }


        .terms a {
            color: var(--ocean-blue);
            text-decoration: none;
            transition: color 0.3s ease;
        }


        .terms a:hover {
            color: var(--coral);
            text-decoration: underline;
        }


        .signup-button {
            width: 100%;
            padding: 15px;
            background-color: var(--ocean-blue);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-bottom: 20px;
        }


        .signup-button:hover {
            background-color: var(--deep-blue);
        }


        .separator {
            display: flex;
            align-items: center;
            margin: 25px 0;
            color: var(--dark);
            opacity: 0.7;
        }


        .separator::before,
        .separator::after {
            content: "";
            flex: 1;
            height: 1px;
            background-color: #e1e1e1;
        }


        .separator span {
            padding: 0 15px;
        }


        .social-signup {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 25px;
        }


        .social-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: var(--light-sand);
            color: var(--deep-blue);
            font-size: 18px;
            transition: all 0.3s ease;
            border: 1px solid #e1e1e1;
        }


        .social-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
        }


        .login-link {
            text-align: center;
            margin-top: 20px;
            color: var(--dark);
        }


        .login-link a {
            color: var(--ocean-blue);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }


        .login-link a:hover {
            color: var(--coral);
            text-decoration: underline;
        }


        .signup-image {
            flex: 1;
            background: linear-gradient(to bottom right, var(--ocean-blue), var(--deep-blue));
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px;
            color: white;
            text-align: center;
        }


        .signup-image h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
        }


        .signup-image p {
            margin-bottom: 15px;
            font-size: 1.1rem;
            max-width: 300px;
        }


        .benefit-list {
            text-align: left;
            margin-top: 30px;
        }


        .benefit-list div {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }


        .benefit-list i {
            background-color: var(--seafoam);
            color: var(--deep-blue);
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 10px;
        }


        /* =====================================
           RESPONSIVE DESIGN
           ===================================== */

        @media (max-width: 768px) {

            .signup-card {
                flex-direction: column;
            }


            .signup-image {
                order: -1;
                padding: 20px;
            }


            .signup-form {
                padding: 30px;
            }


            .form-row {
                flex-direction: column;
                gap: 0;
            }

        }

    </style>

</head>


<body>

    <form id="form1" runat="server">

        <div class="container">

            <div class="signup-card">


                <!-- =====================================
                     LEFT SIDE - SIGNUP FORM
                     ===================================== -->

                <div class="signup-form">


                    <div class="welcome-text">

                        <h2>
                            Create Account
                        </h2>

                    </div>


                    <!-- =====================================
                         NAME
                         ===================================== -->

                    <div class="form-group">

                        <label for="text">
                            Name
                        </label>


                        <div class="input-with-icon">

                            <i class="fas fa-user"></i>


                            <asp:TextBox
                                runat="server"
                                id="txtname"
                                class="form-control"
                                placeholder="Enter your name"
                                required>
                            </asp:TextBox>

                        </div>

                    </div>


                    <!-- =====================================
                         EMAIL
                         ===================================== -->

                    <div class="form-group">

                        <label for="email">
                            Email Address
                        </label>


                        <div class="input-with-icon">

                            <i class="fas fa-envelope"></i>


                            <asp:TextBox
                                runat="server"
                                id="txtemail"
                                class="form-control"
                                placeholder="Enter your email address"
                                required>
                            </asp:TextBox>

                        </div>

                    </div>


                    <!-- =====================================
                         PASSWORD
                         ===================================== -->

                    <div class="form-group">

                        <label for="password">
                            Password
                        </label>


                        <div class="input-with-icon">

                            <!-- Lock Icon -->

                            <i class="fas fa-lock"></i>


                            <!-- Password -->

                            <asp:TextBox
                                runat="server"
                                id="txtpw"
                                class="form-control"
                                placeholder="Create a password"
                                required
                                TextMode="password"
                                onkeyup="checkPasswordMatch()">
                            </asp:TextBox>


                            <!-- Eye Icon -->

                            <i
                                class="fas fa-eye password-eye"
                                onclick="togglePassword('<%= txtpw.ClientID %>', this)">
                            </i>

                        </div>

                    </div>


                    <!-- =====================================
                         CONFIRM PASSWORD
                         ===================================== -->

                    <div class="form-group">

                        <label for="confirmPassword">
                            Confirm Password
                        </label>


                        <div class="input-with-icon">

                            <!-- Lock Icon -->

                            <i class="fas fa-lock"></i>


                            <!-- Confirm Password -->

                            <asp:TextBox
                                runat="server"
                                id="txtcpw"
                                class="form-control"
                                placeholder="Confirm your password"
                                required
                                TextMode="password"
                                onkeyup="checkPasswordMatch()">
                            </asp:TextBox>


                            <!-- Eye Icon -->

                            <i
                                class="fas fa-eye password-eye"
                                onclick="togglePassword('<%= txtcpw.ClientID %>', this)">
                            </i>

                        </div>


                        <!-- Password Match Message -->

                        <div
                            id="passwordMessage"
                            class="password-message">
                        </div>

                    </div>


                    <!-- =====================================
                         CREATE ACCOUNT BUTTON
                         ===================================== -->

                    <asp:Button
                        ID="btnsignup"
                        runat="server"
                        CssClass="signup-button"
                        Text="Create Account"
                        OnClick="btnsignup_Click"
                        OnClientClick="return validatePassword();" />


                    <!-- =====================================
                         LOGIN LINK
                         ===================================== -->

                    <div class="login-link">

                        Already have an account?

                        <a href="Login.aspx">
                            Log in here
                        </a>

                    </div>


                </div>


                <!-- =====================================
                     RIGHT SIDE
                     ===================================== -->

                <div class="signup-image">


                    <div class="logo">

                        <i class="fas fa-fish bigfish"></i>


                        <h1>
                            Myeik-DeliGo
                        </h1>

                    </div>


                    <h3>
                        Why Join Us?
                    </h3>


                    <p>
                        Create an account to access these benefits
                    </p>


                    <!-- =====================================
                         BENEFIT LIST
                         ===================================== -->

                    <div class="benefit-list">


                        <div>

                            <i class="fas fa-truck"></i>

                            <span>
                                Fast &amp; Reliable Delivery
                            </span>

                        </div>


                        <div>

                            <i class="fas fa-map-pin"></i>

                            <span>
                                Real-time Package Tracking
                            </span>

                        </div>


                        <div>

                            <i class="fas fa-tag"></i>

                            <span>
                                Exclusive Member Discounts
                            </span>

                        </div>


                        <div>

                            <i class="fas fa-history"></i>

                            <span>
                                Shipping History &amp; Records
                            </span>

                        </div>


                        <div>

                            <i class="fas fa-shield-alt"></i>

                            <span>
                                Secure Payment Options
                            </span>

                        </div>


                    </div>

                </div>

            </div>

        </div>

    </form>


    <!-- =====================================
         JAVASCRIPT
         ===================================== -->

    <script>


        /* =====================================
           PASSWORD MATCH CHECK
           ===================================== */

        function checkPasswordMatch() {

            var password =
                document.getElementById('<%= txtpw.ClientID %>').value;


            var confirmPassword =
                document.getElementById('<%= txtcpw.ClientID %>').value;


            var message =
                document.getElementById('passwordMessage');


            /* Confirm Password မရိုက်သေးရင် */

            if (confirmPassword.length === 0) {

                message.innerHTML = "";

                message.className = "password-message";

                return;
            }


            /* Password မတူရင် */

            if (password !== confirmPassword) {

                message.innerHTML =
                    "Passwords Do Not Match!";

                message.className =
                    "password-message error";

            }


                /* Password တူရင် */

            else {

                message.innerHTML =
                    "Passwords Match ✓";

                message.className =
                    "password-message success";

            }

        }


        /* =====================================
           SUBMIT PASSWORD VALIDATION
           ===================================== */

        function validatePassword() {

            var password =
                document.getElementById('<%= txtpw.ClientID %>').value;


            var confirmPassword =
                document.getElementById('<%= txtcpw.ClientID %>').value;


            var message =
                document.getElementById('passwordMessage');


            /* Password မတူရင် */

            if (password !== confirmPassword) {

                message.innerHTML =
                    "Passwords Do Not Match!";

                message.className =
                    "password-message error";


                alert("Passwords Do Not Match!");


                return false;

            }


            /* Password တူရင် */

            return true;

        }


        /* =====================================
           SHOW / HIDE PASSWORD
           ===================================== */

        function togglePassword(id, icon) {

            var passwordBox =
                document.getElementById(id);


            if (passwordBox.type === "password") {

                passwordBox.type = "text";


                icon.classList.remove("fa-eye");


                icon.classList.add("fa-eye-slash");

            }

            else {

                passwordBox.type = "password";


                icon.classList.remove("fa-eye-slash");


                icon.classList.add("fa-eye");

            }

        }

    </script>


</body>

</html>