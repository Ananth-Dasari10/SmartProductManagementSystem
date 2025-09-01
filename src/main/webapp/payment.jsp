<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.CustomerBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Dashboard</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #74ebd5, #acb6e5);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background-color: white;
        padding: 40px 60px;
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    h1 {
        margin-bottom: 20px;
        color: #333;
    }

    .btn {
        background-color: #007BFF;
        color: white;
        border: none;
        padding: 12px 25px;
        font-size: 16px;
        border-radius: 10px;
        margin: 10px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    .btn:hover {
        background-color: #0056b3;
    }

    .message {
        color: #28a745;
        font-weight: bold;
        margin-bottom: 20px;
    }
</style>
</head>
<body>
<%
CustomerBean cb = (CustomerBean) session.getAttribute("bean");
String msg = (String) request.getAttribute("msg");
%>
<div class="container">
    <h1>Welcome, <%= cb.getUserName() %>!</h1>
    <% if (msg != null) { %>
        <div class="message"><%= msg %></div>
    <% } %>
    <a href="customerViewAllProducts"><button class="btn">View All Products</button></a>
    <a href="logout"><button class="btn">Logout</button></a>
</div>
</body>
</html>
