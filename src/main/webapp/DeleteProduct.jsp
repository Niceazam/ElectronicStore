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
    font-family:Arial, Helvetica, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
}

.container{
    width:420px;
    background:#fff;
    padding:40px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.4);
    text-align:center;
}

h1{
    color:#2c3e50;
    margin-bottom:20px;
}

.message{
    font-size:22px;
    color:#27ae60;
    font-weight:bold;
    margin-bottom:30px;
}

a{
    display:block;
    width:220px;
    margin:15px auto;
    padding:14px;
    text-decoration:none;
    font-size:18px;
    font-weight:bold;
    color:white;
    border-radius:8px;
    transition:0.3s;
}

.add{
    background:#3498db;
}

.add:hover{
    background:#2980b9;
    transform:scale(1.05);
}

.view{
    background:#27ae60;
}

.view:hover{
    background:#1e8449;
    transform:scale(1.05);
}

.logout{
    background:#e74c3c;
}

.logout:hover{
    background:#c0392b;
    transform:scale(1.05);
}
</style>

</head>
<body>

<div class="container">

    <h1>Electronic Store</h1>

    <div class="message">
        <%
            String data = (String)request.getAttribute("msg");
            if(data != null)
            {
                out.println(data);
            }
        %>
    </div>

    <a href="AddProduct.html" class="add">➕ Add Product</a>

    <a href="view1" class="view">📦 View Products</a>

    <a href="logout" class="logout">🚪 Logout</a>

</div>

</body>
</html>