<%@page import="com.bean.ProductBean"%>
<%@page import="com.bean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
CustomerBean cb=(CustomerBean)session.getAttribute("custbean");
ProductBean pb=(ProductBean)request.getAttribute("buylist");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Buy Product</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:#f4f6f9;
}

/* Header */

header{

height:70px;

background:#0d6efd;

display:flex;

justify-content:space-between;

align-items:center;

padding:0 40px;

color:white;

box-shadow:0 3px 10px rgba(0,0,0,.2);

}

.logo{

font-size:28px;

font-weight:700;

}

.user{

font-size:17px;

}

/* Card */

.container{

width:90%;

max-width:1000px;

margin:40px auto;

background:white;

border-radius:15px;

box-shadow:0 10px 25px rgba(0,0,0,.12);

display:grid;

grid-template-columns:1fr 1.2fr;

overflow:hidden;

}

/* Product Image */

.image{

background:#eef4ff;

display:flex;

justify-content:center;

align-items:center;

padding:40px;

font-size:140px;

}

/* Details */

.details{

padding:40px;

}

.details h2{

margin-bottom:8px;

color:#222;

}

.company{

color:#666;

margin-bottom:20px;

}

.price{

font-size:30px;

font-weight:bold;

color:#198754;

margin-bottom:20px;

}

.stock{

display:inline-block;

background:#d1fae5;

color:#065f46;

padding:8px 18px;

border-radius:25px;

margin-bottom:30px;

font-weight:600;

}

.form-group{

margin-bottom:18px;

}

label{

display:block;

margin-bottom:6px;

font-weight:600;

}

input{

width:100%;

padding:12px;

border:1px solid #ccc;

border-radius:8px;

font-size:15px;

}

input[readonly]{

background:#f3f4f6;

}

.buy{

width:100%;

padding:15px;

border:none;

background:#0d6efd;

color:white;

font-size:18px;

font-weight:600;

border-radius:8px;

cursor:pointer;

margin-top:15px;

transition:.3s;

}

.buy:hover{

background:#0b5ed7;

}

.back{

display:inline-block;

margin-top:20px;

text-decoration:none;

color:#0d6efd;

font-weight:600;

}

</style>

</head>

<body>

<header>

<div class="logo">
🛒 Electronic Store
</div>

<div class="user">
👋 Hello, <%=cb.getC_fname()%>
</div>

</header>

<div class="container">

<div class="image">

💻

</div>

<div class="details">

<h2><%=pb.getP_name()%></h2>

<div class="company">

Brand : <%=pb.getP_comp()%>

</div>

<div class="price">

₹ <%=pb.getP_price()%>

</div>

<div class="stock">

Available Stock : <%=pb.getP_qnty()%>

</div>

<form action="buyP" method="post">

<div class="form-group">

<label>Product Code</label>

<input type="text" name="pcode"
value="<%=pb.getP_code()%>" readonly>

</div>

<div class="form-group">

<label>Product Name</label>

<input type="text" name="pname"
value="<%=pb.getP_name()%>" readonly>

</div>

<div class="form-group">

<label>Company</label>

<input type="text" name="pcomp"
value="<%=pb.getP_comp()%>" readonly>

</div>

<div class="form-group">

<label>Price</label>

<input type="text" name="price"
value="<%=pb.getP_price()%>" readonly>

</div>

<div class="form-group">

<label>Available Quantity</label>

<input type="text" name="pqnty"
value="<%=pb.getP_qnty()%>" readonly>

</div>

<div class="form-group">

<label>Required Quantity</label>

<input type="number"
name="rqnty"
placeholder="Enter quantity"
min="1"
required>

</div>

<input type="submit"
value="🛒 Buy Now"
class="buy">

</form>

<a href="viewP" class="back">
⬅ Back to Products
</a>

</div>

</div>

</body>
</html>