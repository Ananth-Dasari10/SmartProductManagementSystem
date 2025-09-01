<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.CustomerBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Welcome Page</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #c3ec52, #0ba29d);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .welcome-container {
        background: white;
        padding: 40px 50px;
        border-radius: 20px;
        text-align: center;
        box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        max-width: 400px;
        width: 100%;
    }
    .welcome-container h1 {
        color: #333;
        margin-bottom: 25px;
        font-size: 24px;
    }
    .welcome-container button {
        background: #0077ff;
        color: white;
        border: none;
        padding: 12px 25px;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: background 0.3s, transform 0.2s;
    }
    .welcome-container button:hover {
        background: #005ec2;
        transform: translateY(-2px);
    }
</style>
</head>
<body>

<div class="welcome-container">
<%
    CustomerBean cb = (CustomerBean) session.getAttribute("bean");
%>
<h1>Welcome, <%= cb.getUserName() %>!</h1>
<a href="customerViewAllProducts">
    <button>View Products</button>
</a>
</div>

</body>
</html>
