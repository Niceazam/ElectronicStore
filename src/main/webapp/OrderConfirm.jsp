<%@ page import="com.bean.CustomerBean" %>
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Order Confirmation - Electronic Store</title>

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }


        body {

            min-height: 100vh;

            background:
                linear-gradient(
                    135deg,
                    #eef4f8,
                    #f8fafc
                );

            color: #1e293b;
        }


        /* ================= HEADER ================= */

        .header {

            height: 70px;

            background: #0B3C5D;

            color: white;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 35px;

            box-shadow:
                0 4px 15px rgba(0,0,0,0.12);
        }


        .logo {

            font-size: 23px;

            font-weight: 700;
        }


        .logo i {

            color: #D4AF37;

            margin-right: 8px;
        }


        .customer {

            display: flex;

            align-items: center;

            gap: 10px;

            font-size: 14px;
        }


        .customer-icon {

            width: 38px;

            height: 38px;

            border-radius: 50%;

            background: #D4AF37;

            color: #0B3C5D;

            display: flex;

            align-items: center;

            justify-content: center;
        }


        /* ================= MAIN ================= */

        .container {

            min-height: calc(100vh - 70px);

            display: flex;

            align-items: center;

            justify-content: center;

            padding: 40px 20px;
        }


        /* ================= SUCCESS CARD ================= */

        .success-card {

            width: 100%;

            max-width: 600px;

            background: white;

            border-radius: 20px;

            padding: 45px 40px;

            text-align: center;

            box-shadow:
                0 15px 45px rgba(0,0,0,0.10);
        }


        /* ================= SUCCESS ICON ================= */

        .success-icon {

            width: 85px;

            height: 85px;

            margin: 0 auto 20px;

            border-radius: 50%;

            background: #dcfce7;

            color: #16a34a;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 40px;

            animation: pop 0.5s ease;
        }


        @keyframes pop {

            0% {
                transform: scale(0.5);
                opacity: 0;
            }

            100% {
                transform: scale(1);
                opacity: 1;
            }

        }


        /* ================= TITLE ================= */

        .success-card h1 {

            color: #0B3C5D;

            font-size: 28px;

            margin-bottom: 8px;
        }


        .welcome {

            color: #64748b;

            font-size: 15px;

            margin-bottom: 25px;
        }


        .welcome strong {

            color: #0B3C5D;
        }


        /* ================= MESSAGE ================= */

        .message {

            background: #ecfdf5;

            border: 1px solid #bbf7d0;

            border-radius: 10px;

            padding: 15px;

            color: #166534;

            font-size: 14px;

            margin-bottom: 25px;
        }


        .message i {

            margin-right: 6px;
        }


        /* ================= TOTAL ================= */

        .total-box {

            background:
                linear-gradient(
                    135deg,
                    #0B3C5D,
                    #14557d
                );

            color: white;

            padding: 25px;

            border-radius: 14px;

            margin-bottom: 30px;
        }


        .total-label {

            font-size: 13px;

            opacity: 0.85;

            margin-bottom: 5px;
        }


        .total {

            font-size: 32px;

            font-weight: 700;

            color: #D4AF37;
        }


        /* ================= BUTTONS ================= */

        .buttons {

            display: flex;

            gap: 15px;

            justify-content: center;
        }


        .btn {

            text-decoration: none;

            padding: 13px 25px;

            border-radius: 9px;

            font-size: 14px;

            font-weight: 600;

            transition: 0.3s;

            min-width: 170px;
        }


        .shop-btn {

            background: #0B3C5D;

            color: white;
        }


        .shop-btn:hover {

            background: #082f49;

            transform: translateY(-2px);
        }


        .logout-btn {

            background: #f1f5f9;

            color: #475569;

            border: 1px solid #cbd5e1;
        }


        .logout-btn:hover {

            background: #e2e8f0;

            transform: translateY(-2px);
        }


        /* ================= FOOTER TEXT ================= */

        .footer-text {

            margin-top: 25px;

            color: #94a3b8;

            font-size: 12px;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 600px) {

            .header {

                padding: 0 20px;
            }


            .logo {

                font-size: 18px;
            }


            .customer span {

                display: none;
            }


            .success-card {

                padding: 35px 20px;
            }


            .success-card h1 {

                font-size: 23px;
            }


            .buttons {

                flex-direction: column;
            }


            .btn {

                width: 100%;
            }

        }

    </style>

</head>


<body>


<%

    CustomerBean cb =
        (CustomerBean) session.getAttribute("custbean");

    Object total =
        request.getAttribute("total");

    String data =
        (String) request.getAttribute("data");

%>


<!-- ================= HEADER ================= -->

<header class="header">

    <div class="logo">

        <i class="fa-solid fa-bolt"></i>

        Electronic Store

    </div>


    <div class="customer">

        <div class="customer-icon">

            <i class="fa-solid fa-user"></i>

        </div>

        <span>Customer</span>

    </div>

</header>



<!-- ================= MAIN ================= -->

<div class="container">


    <div class="success-card">


        <!-- SUCCESS ICON -->

        <div class="success-icon">

            <i class="fa-solid fa-check"></i>

        </div>


        <!-- TITLE -->

        <h1>
            Purchase Successful!
        </h1>


        <!-- CUSTOMER -->

        <p class="welcome">

            Hello
            <strong><%= cb.getC_fname() %></strong>,

            your order has been processed successfully.

        </p>



        <!-- SERVER MESSAGE -->

        <div class="message">

            <i class="fa-solid fa-circle-check"></i>

            <%= data %>

        </div>



        <!-- TOTAL -->

        <div class="total-box">

            <div class="total-label">

                Total Amount Charged

            </div>


            <div class="total">

                ₹ <%= total %>

            </div>

        </div>



        <!-- BUTTONS -->

        <div class="buttons">

            <a href="view1"
               class="btn shop-btn">

                <i class="fa-solid fa-cart-shopping"></i>

                Continue Shopping

            </a>


            <a href="logout"
               class="btn logout-btn">

                <i class="fa-solid fa-right-from-bracket"></i>

                Logout

            </a>

        </div>



        <div class="footer-text">

            Thank you for shopping with Electronic Store.

        </div>


    </div>

</div>


</body>

</html>