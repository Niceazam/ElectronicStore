<%@page import="com.bean.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
AdminBean ab=(AdminBean)session.getAttribute("adminbean");

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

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
background:#eef2f7;
display:flex;
}

/* Sidebar */

.sidebar{

width:250px;

height:100vh;

background:#1f2937;

position:fixed;

left:0;

top:0;

padding-top:25px;

color:white;

}

.sidebar h2{

text-align:center;

margin-bottom:35px;

font-size:28px;

}

.sidebar a{

display:block;

padding:16px 30px;

text-decoration:none;

color:white;

transition:.3s;

font-size:17px;

}

.sidebar a:hover{

background:#2563eb;

padding-left:40px;

}

/* Main */

.main{

margin-left:250px;

width:calc(100% - 250px);

}

/* Topbar */

.topbar{

height:70px;

background:white;

display:flex;

justify-content:space-between;

align-items:center;

padding:0 40px;

box-shadow:0 2px 8px rgba(0,0,0,.1);

}

.topbar h3{

color:#1f2937;

}

.logout{

background:#ef4444;

padding:10px 18px;

border-radius:8px;

color:white;

text-decoration:none;

font-weight:600;

}

.logout:hover{

background:#dc2626;

}

/* Content */

.content{

padding:35px;

}

.welcome{

background:linear-gradient(135deg,#2563eb,#3b82f6);

color:white;

padding:35px;

border-radius:15px;

margin-bottom:30px;

box-shadow:0 10px 25px rgba(0,0,0,.15);

}

.cards{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:20px;

margin-bottom:35px;

}

.card{

background:white;

padding:30px;

border-radius:12px;

box-shadow:0 8px 18px rgba(0,0,0,.08);

text-align:center;

}

.card h1{

font-size:38px;

color:#2563eb;

}

.card p{

margin-top:10px;

color:#555;

font-weight:600;

}

/* Quick Actions */

.actions{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(250px,1fr));

gap:25px;

}

.action{

background:white;

padding:35px;

border-radius:12px;

box-shadow:0 8px 18px rgba(0,0,0,.08);

text-align:center;

}

.action h2{

margin-bottom:15px;

color:#1f2937;

}

.action a{

display:inline-block;

margin-top:15px;

padding:12px 24px;

background:#2563eb;

color:white;

text-decoration:none;

border-radius:8px;

font-weight:600;

}

.action a:hover{

background:#1d4ed8;

}

.footer{

margin-top:35px;

text-align:center;

color:#666;

}

</style>

</head>

<body>

<div class="sidebar">

<h2>🛒 Store</h2>

<a href="#">📊 Dashboard</a>

<a href="AddProduct.html">➕ Add Product</a>

<a href="view1">📦 View Products</a>

<a href="#">📑 Reports</a>

<a href="#">⚙ Settings</a>

<a href="logout">🚪 Logout</a>

</div>

<div class="main">

<div class="topbar">

<h3>🛒 Electronic Store Admin Panel</h3>

<a href="logout" class="logout">Logout</a>

</div>

<div class="content">

<div class="welcome">

<h1>Welcome, <%=ab.getU_Fname()%> 👋</h1>

<p>Manage products and monitor your electronic store from one place.</p>

</div>

<div class="cards">

<div class="card">
<h1>120</h1>
<p>Total Products</p>
</div>

<div class="card">
<h1>85</h1>
<p>Customers</p>
</div>

<div class="card">
<h1>45</h1>
<p>Orders</p>
</div>

<div class="card">
<h1>$18K</h1>
<p>Revenue</p>
</div>

</div>

<div class="actions">

<div class="action">

<h2>➕ Add New Product</h2>

<p>Add laptops, mobiles, TVs, accessories and more.</p>

<a href="AddProduct.html">Open</a>

</div>

<div class="action">

<h2>📦 View Products</h2>

<p>Update or delete products from your inventory.</p>

<a href="view1">Open</a>

</div>

</div>

<div class="footer">

Electronic Store Management System © 2026

</div>

</div>

</div>

</body>
</html>