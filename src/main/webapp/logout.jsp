<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Logout Successful</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('https://source.unsplash.com/1600x900/?success,abstract') no-repeat center center fixed;
        background-size: cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: white;
    }
    .logout-message {
        background: rgba(0, 0, 0, 0.6);
        padding: 30px 40px;
        border-radius: 16px;
        text-align: center;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
    }
    .logout-message h1 {
        margin: 0;
        font-size: 24px;
        color: #00e6e6;
    }
    .logout-message p {
        margin-top: 10px;
        font-size: 16px;
        color: #e0e0e0;
    }
    .logout-message a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        background: linear-gradient(45deg, #00c6ff, #0072ff);
        padding: 10px 20px;
        border-radius: 30px;
        color: white;
        transition: all 0.3s ease;
    }
    .logout-message a:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0,198,255,0.5);
    }
</style>
</head>
<body>
<%
    session.invalidate();
%>
<div class="logout-message">
    <h1>Logout Successful</h1>
    <p>You have been logged out successfully.</p>
    <a href="home.html">Return to Home</a>
</div>
</body>
</html>
