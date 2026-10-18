<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html>
<head>
<%
String msg = (String)request.getAttribute("msg");
if(msg != null)
{
%>
<script>
alert("<%= msg%>");    
</script>
<%
}
%>
<meta charset="UTF-8">
<title>Admin Login | Electronic Store</title>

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
    background:linear-gradient(135deg,#141E30,#243B55);
}

.login-box{
    width:380px;
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0px 10px 25px rgba(0,0,0,.4);
    text-align:center;
}

.login-box h1{
    color:#243B55;
    margin-bottom:8px;
}

.login-box p{
    color:gray;
    margin-bottom:30px;
}

.input-box{
    width:100%;
    padding:12px;
    margin:12px 0;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:16px;
}

.input-box:focus{
    border-color:#007BFF;
    outline:none;
}

.login-btn{
    width:100%;
    padding:12px;
    margin-top:20px;
    background:#007BFF;
    color:white;
    border:none;
    border-radius:8px;
    font-size:18px;
    cursor:pointer;
    transition:.3s;
}

.login-btn:hover{
    background:#0056b3;
}

.back{
    display:inline-block;
    margin-top:20px;
    text-decoration:none;
    color:#243B55;
    font-weight:bold;
}

.back:hover{
    color:#007BFF;
}

</style>

</head>

<body>

<div class="login-box">

<h1>🔐 Admin Login</h1>

<p>Electronic Store Management System</p>

<form action="adminlog">

<input
type="text"
name="uname"
class="input-box"
placeholder="Enter Username"
required>

<input
type="password"
name="upass"
class="input-box"
placeholder="Enter Password"
required>

<input
type="submit"
value="Login"
class="login-btn">

</form>

<a href="index.html" class="back">← Back to Home</a>

</div>

</body>
</html>