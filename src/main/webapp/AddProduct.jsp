<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">
    <title>Electronic Store - Admin Dashboard</title>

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
            background: #f4f7fb;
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

            padding: 0 30px;

            position: fixed;
            top: 0;
            left: 0;
            right: 0;

            z-index: 1000;
        }

        .logo {
            font-size: 24px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .logo i {
            color: #D4AF37;
            margin-right: 8px;
        }

        .admin-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .admin-icon {
            width: 40px;
            height: 40px;

            border-radius: 50%;

            background: #D4AF37;

            display: flex;
            align-items: center;
            justify-content: center;

            color: #0B3C5D;
        }

        /* ================= SIDEBAR ================= */

        .sidebar {
            width: 240px;
            height: 100vh;

            background: #ffffff;

            position: fixed;
            top: 70px;
            left: 0;

            padding: 25px 15px;

            box-shadow: 2px 0 10px rgba(0,0,0,0.05);
        }

        .sidebar-title {
            font-size: 12px;
            color: #94a3b8;

            text-transform: uppercase;

            padding: 0 15px;
            margin-bottom: 15px;
        }

        .menu {
            list-style: none;
        }

        .menu li {
            margin-bottom: 8px;
        }

        .menu a {
            text-decoration: none;

            display: flex;
            align-items: center;

            gap: 15px;

            padding: 13px 15px;

            border-radius: 10px;

            color: #475569;

            font-size: 14px;

            transition: 0.3s;
        }

        .menu a:hover,
        .menu .active {
            background: #0B3C5D;
            color: white;
        }

        .menu i {
            width: 20px;
            text-align: center;
        }

        .logout {
            color: #dc2626 !important;
        }

        .logout:hover {
            background: #fee2e2 !important;
            color: #dc2626 !important;
        }

        /* ================= MAIN ================= */

        .main {
            margin-left: 240px;

            padding: 110px 35px 40px;
        }

        .welcome {
            margin-bottom: 30px;
        }

        .welcome h1 {
            font-size: 28px;
            margin-bottom: 5px;
        }

        .welcome p {
            color: #64748b;
            font-size: 14px;
        }

        /* ================= MESSAGE ================= */

        .message {
            background: #ecfdf5;
            border-left: 5px solid #10b981;

            padding: 15px 20px;

            border-radius: 8px;

            margin-bottom: 25px;

            color: #065f46;
        }

        /* ================= CARDS ================= */

        .cards {
            display: grid;

            grid-template-columns:
                repeat(auto-fit, minmax(220px, 1fr));

            gap: 20px;

            margin-bottom: 30px;
        }

        .card {
            background: white;

            border-radius: 15px;

            padding: 25px;

            box-shadow: 0 5px 20px rgba(0,0,0,0.06);

            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);

            box-shadow:
                0 10px 30px rgba(0,0,0,0.10);
        }

        .card-icon {
            width: 55px;
            height: 55px;

            border-radius: 12px;

            background: #e8f1f7;

            display: flex;
            align-items: center;
            justify-content: center;

            color: #0B3C5D;

            font-size: 22px;

            margin-bottom: 18px;
        }

        .card h3 {
            font-size: 18px;
            margin-bottom: 8px;
        }

        .card p {
            color: #64748b;

            font-size: 13px;

            line-height: 1.6;

            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;

            padding: 10px 18px;

            border-radius: 8px;

            text-decoration: none;

            font-size: 13px;

            font-weight: 500;

            transition: 0.3s;
        }

        .btn-primary {
            background: #0B3C5D;
            color: white;
        }

        .btn-primary:hover {
            background: #082f49;
        }

        .btn-gold {
            background: #D4AF37;
            color: #ffffff;
        }

        .btn-gold:hover {
            background: #b89525;
        }

        /* ================= STATS ================= */

        .section-title {
            margin-bottom: 15px;

            font-size: 20px;
        }

        .stats {
            display: grid;

            grid-template-columns:
                repeat(auto-fit, minmax(180px, 1fr));

            gap: 20px;
        }

        .stat-box {
            background: white;

            padding: 20px;

            border-radius: 12px;

            display: flex;
            align-items: center;

            gap: 15px;

            box-shadow:
                0 5px 15px rgba(0,0,0,0.05);
        }

        .stat-icon {
            width: 45px;
            height: 45px;

            border-radius: 10px;

            background: #f1f5f9;

            display: flex;
            align-items: center;
            justify-content: center;

            color: #0B3C5D;
        }

        .stat-box h4 {
            font-size: 20px;
        }

        .stat-box span {
            font-size: 12px;
            color: #64748b;
        }

        /* ================= RESPONSIVE ================= */

        @media (max-width: 768px) {

            .sidebar {
                width: 70px;
            }

            .sidebar-title,
            .menu span {
                display: none;
            }

            .menu a {
                justify-content: center;
            }

            .main {
                margin-left: 70px;
            }

            .logo {
                font-size: 18px;
            }

            .admin-info span {
                display: none;
            }
        }

    </style>

</head>

<body>

<%
    String data = (String) request.getAttribute("msg");

    if (data == null) {
        data = "Welcome to Electronic Store Admin Panel";
    }
%>

<!-- ================= HEADER ================= -->

<header class="header">

    <div class="logo">
        <i class="fa-solid fa-bolt"></i>
        Electronic Store
    </div>

    <div class="admin-info">

        <div class="admin-icon">
            <i class="fa-solid fa-user"></i>
        </div>

        <span>Administrator</span>

    </div>

</header>


<!-- ================= SIDEBAR ================= -->

<aside class="sidebar">

    <div class="sidebar-title">
        Admin Panel
    </div>

    <ul class="menu">

        <li>
            <a href="#" class="active">
                <i class="fa-solid fa-gauge"></i>
                <span>Dashboard</span>
            </a>
        </li>

        <li>
            <a href="AddProduct.html">
                <i class="fa-solid fa-plus"></i>
                <span>Add Product</span>
            </a>
        </li>

        <li>
            <a href="view1">
                <i class="fa-solid fa-box"></i>
                <span>View Products</span>
            </a>
        </li>

        <li>
            <a href="CustomerLogin.html">
                <i class="fa-solid fa-users"></i>
                <span>Customers</span>
            </a>
        </li>

        <li>
            <a href="OrderConfirm.jsp">
                <i class="fa-solid fa-cart-shopping"></i>
                <span>Orders</span>
            </a>
        </li>

        <li>
            <a href="EditProfile.jsp">
                <i class="fa-solid fa-chart-line"></i>
                <span>Reports</span>
            </a>
        </li>

        <li>
            <a href="logout" class="logout">
                <i class="fa-solid fa-right-from-bracket"></i>
                <span>Logout</span>
            </a>
        </li>

    </ul>

</aside>


<!-- ================= MAIN CONTENT ================= -->

<main class="main">

    <div class="welcome">

        <h1>Admin Dashboard</h1>

        <p>
            Manage your electronic store products and orders
            from one place.
        </p>

    </div>


    <!-- SERVER MESSAGE -->

    <div class="message">

        <i class="fa-solid fa-circle-check"></i>

        <%= data %>

    </div>


    <!-- ACTION CARDS -->

    <div class="cards">

        <!-- ADD PRODUCT -->

        <div class="card">

            <div class="card-icon">
                <i class="fa-solid fa-plus"></i>
            </div>

            <h3>Add Product</h3>

            <p>
                Add new electronic products to your store
                with product details and pricing.
            </p>

            <a href="AddProduct.html"
               class="btn btn-primary">

                Add Product

            </a>

        </div>


        <!-- VIEW PRODUCT -->

        <div class="card">

            <div class="card-icon">
                <i class="fa-solid fa-box-open"></i>
            </div>

            <h3>View Products</h3>

            <p>
                View, manage and update all products
                available in your electronic store.
            </p>

            <a href="view1"
               class="btn btn-gold">

                View Products

            </a>

        </div>


        <!-- CUSTOMERS -->

        <div class="card">

            <div class="card-icon">
                <i class="fa-solid fa-users"></i>
            </div>

            <h3>Customers</h3>

            <p>
                Manage registered customers and view
                customer information.
            </p>

            <a href="#"
               class="btn btn-primary">

                Customers

            </a>

        </div>


        <!-- ORDERS -->

        <div class="card">

            <div class="card-icon">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>

            <h3>Orders</h3>

            <p>
                Monitor customer orders and manage
                the order processing workflow.
            </p>

            <a href="#"
               class="btn btn-gold">

                View Orders

            </a>

        </div>

    </div>


    <!-- STATISTICS -->

    <h2 class="section-title">
        Store Overview
    </h2>


    <div class="stats">

        <div class="stat-box">

            <div class="stat-icon">
                <i class="fa-solid fa-box"></i>
            </div>

            <div>
                <h4>--</h4>
                <span>Total Products</span>
            </div>

        </div>


        <div class="stat-box">

            <div class="stat-icon">
                <i class="fa-solid fa-users"></i>
            </div>

            <div>
                <h4>--</h4>
                <span>Total Customers</span>
            </div>

        </div>


        <div class="stat-box">

            <div class="stat-icon">
                <i class="fa-solid fa-cart-shopping"></i>
            </div>

            <div>
                <h4>--</h4>
                <span>Total Orders</span>
            </div>

        </div>


        <div class="stat-box">

            <div class="stat-icon">
                <i class="fa-solid fa-indian-rupee-sign"></i>
            </div>

            <div>
                <h4>--</h4>
                <span>Total Sales</span>
            </div>

        </div>

    </div>

</main>

</body>
</html>
