<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Product</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #00c9ff, #92fe9d);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .form-container {
        background: rgba(255, 255, 255, 0.95);
        padding: 35px 50px;
        border-radius: 16px;
        box-shadow: 0 8px 30px rgba(0,0,0,0.2);
        text-align: center;
        animation: fadeIn 1s ease;
    }

    .form-container h2 {
        margin-bottom: 20px;
        color: #333;
    }

    .form-container label {
        display: block;
        margin: 15px 0 5px;
        font-weight: bold;
        color: #555;
    }

    .form-container input[type="text"],
    .form-container input[type="hidden"] {
        width: 100%;
        padding: 10px;
        border: 2px solid #0072ff;
        border-radius: 8px;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    .form-container input[type="text"]:focus {
        border-color: #00c6ff;
        outline: none;
        box-shadow: 0 0 8px rgba(0,198,255,0.4);
    }

    .form-container input[type="submit"] {
        margin-top: 20px;
        padding: 12px 25px;
        border: none;
        border-radius: 30px;
        background: linear-gradient(45deg, #0072ff, #00c6ff);
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .form-container input[type="submit"]:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0,198,255,0.5);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>
<body>
<%
ProductBean pb = (ProductBean) session.getAttribute("bean");
%>
<div class="form-container">
    <h2>Edit Product Details</h2>
    <form action="edit" method="post">
        <input type="hidden" name="code" value="<%= pb.getCode() %>">

        <label>Product Price:</label>
        <input type="text" name="price" value="<%= pb.getPrice() %>">

        <label>Product Quantity:</label>
        <input type="text" name="stock" value="<%= pb.getStock() %>">

        <input type="submit" value="Update Product">
    </form>
</div>
</body>
</html>
