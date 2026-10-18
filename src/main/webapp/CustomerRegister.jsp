<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Electronic Store</title>
</head>
<body style = "text-align:center;">

<h1>
	<%
		String data = (String)request.getAttribute("msg");
		out.println(data+"<br><br>");
	%>
</h1>
	<%@include file = "CustomerLogin.html" %>

</body>
</html>