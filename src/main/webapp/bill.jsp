<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Billing Summary</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #fdfbfb, #ebedee);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .billing-container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        width: 450px;
        text-align: center;
    }

    h1 {
        font-size: 20px;
        color: #333;
        margin: 10px 0;
    }

    .amount {
        font-size: 24px;
        color: #28a745;
        font-weight: bold;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 15px;
        border: 1px solid #ccc;
        border-radius: 10px;
        font-size: 16px;
    }

    input[type="submit"], .back-btn {
        margin-top: 20px;
        width: 100%;
        padding: 12px;
        border: none;
        font-size: 16px;
        font-weight: bold;
        border-radius: 10px;
        cursor: pointer;
        transition: 0.3s ease;
    }

    input[type="submit"] {
        background-color: #007BFF;
        color: white;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

    .back-btn {
        background-color: #6c757d;
        color: white;
        text-decoration: none;
        display: inline-block;
        margin-top: 10px;
        text-align: center;
    }

    .back-btn:hover {
        background-color: #5a6268;
    }
</style>
</head>
<body>
<%
int qty = (int) request.getAttribute("quantity");
ProductBean pb = (ProductBean) request.getAttribute("product");
double bill = pb.getPrice() * qty;
%>
<div class="billing-container">
    <h1>Product Code: <%= pb.getCode() %></h1>
    <h1>Product Name: <%= pb.getName() %></h1>
    <h1>Unit Price: ₹<%= pb.getPrice() %></h1>
    <h1>Required Quantity: <%= qty %></h1>
    <h1 class="amount">Total Billing Amount: ₹<%= bill %></h1>

    <form action="payment" method="post">
        <input type="text" name="bill" value="<%= bill %>" readonly>
        <input type="hidden" name="code" value="<%= pb.getCode() %>">
        <input type="hidden" name="qty" value="<%= qty %>">
        <input type="submit" value="Proceed to Payment">
    </form>

    <a href="customerViewAllProducts" class="back-btn">← Back to Products</a>
</div>
</body>
</html>
