<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buy Product</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #f8f9fa, #e0eafc);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .form-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        width: 400px;
    }

    h1 {
        position: absolute;
        top: 20px;
        left: 20px;
        font-size: 20px;
        color: #333;
    }

    h2 {
        margin-bottom: 20px;
        color: #007BFF;
        text-align: center;
    }

    label {
        display: block;
        margin-top: 15px;
        color: #333;
        font-weight: bold;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-sizing: border-box;
        font-size: 14px;
    }

    input[type="submit"] {
        margin-top: 20px;
        width: 100%;
        padding: 12px;
        border: none;
        background-color: #28a745;
        color: white;
        font-size: 16px;
        font-weight: bold;
        border-radius: 10px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }
</style>
</head>
<body>
<%
ProductBean pb = (ProductBean) session.getAttribute("pbean");
CustomerBean cb = (CustomerBean) session.getAttribute("bean");
%>
<h1>Page Belongs To: <%= cb.getUserName() %></h1>
<div class="form-container">
    <h2>Buy Product</h2>
    <form action="bill" method="post">
        <label>Code:</label>
        <input type="text" name="code" value="<%= pb.getCode() %>" readonly>

        <label>Name:</label>
        <input type="text" name="name" value="<%= pb.getName() %>" readonly>

        <label>Price:</label>
        <input type="text" name="price" value="<%= pb.getPrice() %>" readonly>

        <label>Stock:</label>
        <input type="text" name="stock" value="<%= pb.getStock() %>" readonly>

        <label>Required Quantity:</label>
        <input type="text" name="qty" required>

        <input type="submit" value="Buy Product">
    </form>
</div>
</body>
</html>
