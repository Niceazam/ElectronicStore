<%@ page import="com.bean.ProductBean" %>
<%@ page import="com.bean.AdminBean" %>

<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Edit Product - Electronic Store</title>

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


        .admin {

            display: flex;

            align-items: center;

            gap: 10px;

            font-size: 14px;
        }


        .admin-icon {

            width: 38px;

            height: 38px;

            border-radius: 50%;

            background: #D4AF37;

            color: #0B3C5D;

            display: flex;

            align-items: center;

            justify-content: center;
        }


        /* ================= PAGE ================= */

        .container {

            min-height: calc(100vh - 70px);

            display: flex;

            align-items: center;

            justify-content: center;

            padding: 40px 20px;
        }


        /* ================= CARD ================= */

        .edit-card {

            width: 100%;

            max-width: 550px;

            background: rgba(255,255,255,0.95);

            padding: 35px;

            border-radius: 18px;

            box-shadow:
                0 15px 40px rgba(0,0,0,0.10);
        }


        .title {

            text-align: center;

            margin-bottom: 8px;
        }


        .title h1 {

            font-size: 26px;

            color: #0B3C5D;
        }


        .title p {

            color: #64748b;

            font-size: 13px;

            margin-bottom: 25px;
        }


        /* ================= USER MESSAGE ================= */

        .welcome {

            background: #eef6fa;

            border-left: 4px solid #0B3C5D;

            padding: 12px 15px;

            border-radius: 8px;

            margin-bottom: 25px;

            font-size: 14px;

            color: #334155;
        }


        .welcome i {

            color: #D4AF37;

            margin-right: 7px;
        }


        /* ================= PRODUCT INFO ================= */

        .product-info {

            background: #f8fafc;

            border-radius: 10px;

            padding: 15px;

            margin-bottom: 25px;
        }


        .info-row {

            display: flex;

            justify-content: space-between;

            padding: 6px 0;

            font-size: 13px;
        }


        .info-label {

            color: #64748b;
        }


        .info-value {

            font-weight: 600;

            color: #0B3C5D;
        }


        /* ================= FORM ================= */

        .form-group {

            margin-bottom: 20px;
        }


        .form-group label {

            display: block;

            font-size: 14px;

            font-weight: 500;

            margin-bottom: 8px;

            color: #334155;
        }


        .input-box {

            position: relative;
        }


        .input-box i {

            position: absolute;

            left: 14px;

            top: 50%;

            transform: translateY(-50%);

            color: #94a3b8;
        }


        .input-box input {

            width: 100%;

            padding: 13px 15px 13px 42px;

            border: 1px solid #cbd5e1;

            border-radius: 9px;

            outline: none;

            font-size: 14px;

            transition: 0.3s;
        }


        .input-box input:focus {

            border-color: #0B3C5D;

            box-shadow:
                0 0 0 3px rgba(11,60,93,0.10);
        }


        /* ================= BUTTONS ================= */

        .buttons {

            display: flex;

            gap: 12px;

            margin-top: 25px;
        }


        .btn {

            flex: 1;

            padding: 13px;

            border: none;

            border-radius: 9px;

            font-size: 14px;

            font-weight: 600;

            text-decoration: none;

            text-align: center;

            cursor: pointer;

            transition: 0.3s;
        }


        .update-btn {

            background: #0B3C5D;

            color: white;
        }


        .update-btn:hover {

            background: #082f49;

            transform: translateY(-2px);
        }


        .cancel-btn {

            background: #e2e8f0;

            color: #334155;
        }


        .cancel-btn:hover {

            background: #cbd5e1;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 600px) {

            .header {

                padding: 0 20px;
            }


            .logo {

                font-size: 18px;
            }


            .admin span {

                display: none;
            }


            .edit-card {

                padding: 25px 20px;
            }


            .buttons {

                flex-direction: column;
            }

        }

    </style>

</head>


<body>


<%

    AdminBean abean =
        (AdminBean) session.getAttribute("adminbean");

    ProductBean pb =
        (ProductBean) request.getAttribute("probean");

%>


<!-- ================= HEADER ================= -->

<header class="header">

    <div class="logo">

        <i class="fa-solid fa-bolt"></i>

        Electronic Store

    </div>


    <div class="admin">

        <div class="admin-icon">

            <i class="fa-solid fa-user"></i>

        </div>

        <span>Administrator</span>

    </div>

</header>



<!-- ================= MAIN ================= -->

<div class="container">


    <div class="edit-card">


        <!-- TITLE -->

        <div class="title">

            <h1>
                <i class="fa-solid fa-pen-to-square"></i>
                Edit Product
            </h1>

            <p>
                Update the product price and available quantity
            </p>

        </div>



        <!-- ADMIN MESSAGE -->

        <div class="welcome">

            <i class="fa-solid fa-user-check"></i>

            Hello <strong><%= abean.getU_Fname() %></strong>,
            you want to edit this product.

        </div>



        <!-- PRODUCT INFORMATION -->

        <div class="product-info">

            <div class="info-row">

                <span class="info-label">
                    Product Code
                </span>

                <span class="info-value">
                    <%= pb.getP_code() %>
                </span>

            </div>


            <div class="info-row">

                <span class="info-label">
                    Product Name
                </span>

                <span class="info-value">
                    <%= pb.getP_name() %>
                </span>

            </div>

        </div>



        <!-- ================= FORM ================= -->

        <form action="upd"
              method="post"
              onsubmit="return validateForm();">


            <!-- PRODUCT PRICE -->

            <div class="form-group">

                <label for="price">

                    <i class="fa-solid fa-indian-rupee-sign"></i>

                    Product Price

                </label>


                <div class="input-box">

                    <i class="fa-solid fa-indian-rupee-sign"></i>

                    <input type="number"
                           id="price"
                           name="price"
                           value="<%= pb.getP_price() %>"
                           min="1"
                           step="0.01"
                           required>

                </div>

            </div>



            <!-- PRODUCT QUANTITY -->

            <div class="form-group">

                <label for="pqnty">

                    <i class="fa-solid fa-boxes-stacked"></i>

                    Product Quantity

                </label>


                <div class="input-box">

                    <i class="fa-solid fa-box"></i>

                    <input type="number"
                           id="pqnty"
                           name="pqnty"
                           value="<%= pb.getP_qnty() %>"
                           min="0"
                           required>

                </div>

            </div>



            <!-- HIDDEN PRODUCT CODE -->

            <input type="hidden"
                   name="pcode"
                   value="<%= pb.getP_code() %>">



            <!-- BUTTONS -->

            <div class="buttons">

                <a href="view1"
                   class="btn cancel-btn">

                    <i class="fa-solid fa-arrow-left"></i>

                    Cancel

                </a>


                <button type="submit"
                        class="btn update-btn">

                    <i class="fa-solid fa-floppy-disk"></i>

                    Update Product

                </button>

            </div>


        </form>


    </div>

</div>



<script>

    function validateForm() {

        let price =
            document.getElementById("price").value;

        let quantity =
            document.getElementById("pqnty").value;


        if (price <= 0) {

            alert("Product price must be greater than 0.");

            return false;
        }


        if (quantity < 0) {

            alert("Product quantity cannot be negative.");

            return false;
        }


        return true;

    }

</script>


</body>

</html>