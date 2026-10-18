<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Electronic Store</title>
</head>

<body style="text-align:center;">

    <h1>
        <%
            session.invalidate();
            out.println("Logout Successfully!!");
        %>
    </h1>

    <%@ include file="index.html" %>

</body>
</html>