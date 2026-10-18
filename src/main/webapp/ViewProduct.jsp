<%@page import="com.bean.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Electronic Store</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,Arial,sans-serif;
}

body{
    background:linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
    url("images/electronics-bg.jpg");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
}

.header{
    width:100%;
    background:#0d6efd;
    color:#fff;
    text-align:center;
    padding:20px;
    font-size:35px;
    font-weight:bold;
    letter-spacing:2px;
    box-shadow:0 5px 15px rgba(0,0,0,.4);
}
.header-container{
    display:flex;
    justify-content:space-between;
    align-items:center;
    background:#0d6efd;
    padding:15px 30px;
    color:white;
    box-shadow:0 5px 15px rgba(0,0,0,.4);
}

.header-title{
    font-size:35px;
    font-weight:bold;
    letter-spacing:2px;
}

.logout-btn{
    text-decoration:none;
    background:#dc3545;
    color:white;
    padding:10px 20px;
    border-radius:6px;
    font-weight:bold;
    transition:.3s;
}

.logout-btn:hover{
    background:#bb2d3b;
}

.container{
    width:95%;
    margin:40px auto;
}

.table-box{
    background:rgba(255,255,255,.95);
    border-radius:12px;
    overflow:hidden;
    box-shadow:0 10px 25px rgba(0,0,0,.5);
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#0d6efd;
    color:white;
    padding:16px;
    font-size:18px;
}

td{
    padding:14px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:16px;
}

tr:nth-child(even){
    background:#f8f9fa;
}

tr:hover{
    background:#dbeafe;
    transition:.3s;
}

.price{
    color:#198754;
    font-weight:bold;
}

.edit-btn{
    text-decoration:none;
    background:#ffc107;
    color:#000;
    padding:8px 18px;
    border-radius:6px;
    font-weight:bold;
}

.edit-btn:hover{
    background:#e0a800;
}

.delete-btn{
    text-decoration:none;
    background:#dc3545;
    color:white;
    padding:8px 18px;
    border-radius:6px;
    font-weight:bold;
}

.delete-btn:hover{
    background:#bb2d3b;
}

.message{
    text-align:center;
    color:white;
    font-size:30px;
    margin-top:100px;
    font-weight:bold;
}

.footer{
    margin:30px;
    text-align:center;
    color:white;
    font-size:18px;
}

</style>

</head>

<body>

<div class="header-container">

    <div class="header-title">
        🛒 Electronic Store Management System
    </div>

    <div>
        <a href="Logout.jsp" class="logout-btn">Logout</a>
    </div>

</div>

<div class="container">

<%
@SuppressWarnings("unchecked")
ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("prolist");

if(al==null || al.size()==0){
%>

<div class="message">
    No Product Records Found
</div>

<%
}
else{
%>

<div class="table-box">

<table>

<tr>
    <th>S.No</th>
    <th>Product Code</th>
    <th>Product Name</th>
    <th>Company</th>
    <th>Price</th>
    <th>Quantity</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>

<%
int i=1;

for(ProductBean pb:al){
%>

<tr>

<td><%=i++%></td>

<td><%=pb.getP_code()%></td>

<td><%=pb.getP_name()%></td>

<td><%=pb.getP_comp()%></td>

<td class="price">₹ <%=pb.getP_price()%></td>

<td><%=pb.getP_qnty()%></td>

<td>
<a class="edit-btn"
href="edit?pcode=<%=pb.getP_code()%>">
Edit
</a>
</td>

<td>
<a class="delete-btn"
href="delete?pcode=<%=pb.getP_code()%>"
onclick="return confirm('Are you sure you want to delete this product?');">
Delete
</a>
</td>

</tr>

<%
}
%>

</table>

</div>

<%
}
%>

</div>

<div class="footer">
    © 2026 Electronic Store Management System
</div>

</body>
</html>