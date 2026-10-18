<%@page import="com.bean.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
CustomerBean cb=(CustomerBean)session.getAttribute("custbean");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Customer Dashboard</title>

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
    background:#f4f7fc;
}

/* ================= HEADER ================= */

header{
    height:70px;
    background:#0d6efd;
    color:white;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:0 40px;
    box-shadow:0 3px 10px rgba(0,0,0,.15);
}

.logo{
    font-size:28px;
    font-weight:700;
}

.user{
    font-size:16px;
    font-weight:500;
}

/* ================= NAVBAR ================= */

nav{
    background:#ffffff;
    padding:15px 40px;
    display:flex;
    gap:30px;
    box-shadow:0 2px 8px rgba(0,0,0,.08);
}

nav a{
    text-decoration:none;
    color:#333;
    font-weight:600;
}

nav a:hover{
    color:#0d6efd;
}

/* ================= HERO ================= */

.hero{
    margin:35px;
    background:linear-gradient(135deg,#0d6efd,#4f8dfd);
    color:white;
    padding:45px;
    border-radius:18px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
}

.hero-text h1{
    font-size:38px;
    margin-bottom:10px;
}

.hero-text p{
    font-size:18px;
    opacity:.9;
}

.hero-icon{
    font-size:90px;
}

/* ================= CARDS ================= */

.cards{
    width:92%;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}

.card{
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 18px rgba(0,0,0,.08);
    text-align:center;
    transition:.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card h2{
    margin:15px 0;
    color:#222;
}

.card p{
    color:#666;
    margin-bottom:20px;
}

.btn{
    display:inline-block;
    padding:12px 24px;
    border-radius:8px;
    text-decoration:none;
    color:white;
    font-weight:600;
}

.blue{
    background:#0d6efd;
}

.red{
    background:#dc3545;
}

.blue:hover{
    background:#0b5ed7;
}

.red:hover{
    background:#bb2d3b;
}

/* ================= FOOTER ================= */

footer{
    margin-top:50px;
    text-align:center;
    padding:20px;
    background:#1f2937;
    color:white;
}

</style>

</head>

<body>

<header>

<div class="logo">
🛒 Electronic Store
</div>

<div class="user">
👋 Welcome, <%=cb.getC_fname()%>
</div>

</header>

<nav>

<a href="#">🏠 Home</a>
<a href="viewP">📦 Products</a>
<a href="#">🛍 Orders</a>
<a href="#">👤 Profile</a>
<a href="logoutP">🚪 Logout</a>

</nav>

<div class="hero">

<div class="hero-text">

<h1>Hello, <%=cb.getC_fname()%>!</h1>

<p>
Welcome to the Electronic Store.<br>
Browse the latest electronics and shop with confidence.
</p>

</div>

<div class="hero-icon">
🛍️
</div>

</div>

<div class="cards">

<div class="card">

<div style="font-size:60px;">📦</div>

<h2>View Products</h2>

<p>
Explore laptops, mobiles, watches,
accessories, and many more products.
</p>

<a href="viewP" class="btn blue">
Browse Products
</a>

</div>

<div class="card">

<div style="font-size:60px;">🚪</div>

<h2>Logout</h2>

<p>
Securely end your session and return
to the home page.
</p>

<a href="logout" class="btn red">
Logout
</a>

</div>

</div>

<footer>

© 2026 Electronic Store Management System

</footer>

</body>
</html>