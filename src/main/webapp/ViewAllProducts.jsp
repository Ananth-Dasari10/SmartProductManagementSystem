<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.ProductBean,login.com.AdminBean,java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Product List</title>
<style>
    body {
        margin: 0;
        padding: 20px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #ece9e6, #ffffff);
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    h1 {
        margin-bottom: 20px;
        color: #333;
    }
    .table-container {
        width: 90%;
        max-width: 1000px;
        background: white;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        border-radius: 12px;
        overflow: hidden;
    }
    table {
        width: 100%;
        border-collapse: collapse;
    }
    th, td {
        padding: 15px;
        text-align: center;
    }
    th {
        background-color: #0077ff;
        color: white;
    }
    tr:nth-child(even) {
        background-color: #f2f2f2;
    }
    tr:hover {
        background-color: #e6f7ff;
    }
    .actions a {
        text-decoration: none;
        padding: 6px 14px;
        margin: 0 5px;
        border-radius: 20px;
        color: white;
        background: #0077ff;
        transition: background 0.3s ease;
    }
    .actions a:hover {
        background: #005bb5;
    }
    .button-group {
        margin-top: 30px;
    }
    .button-group a {
        text-decoration: none;
        margin: 0 15px;
    }
    .button-group button {
        background: #00c6ff;
        background: linear-gradient(45deg, #0072ff, #00c6ff);
        border: none;
        color: white;
        padding: 12px 25px;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    .button-group button:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0,198,255,0.5);
    }
    p {
        font-size: 18px;
        color: #555;
    }
</style>
</head>
<body>

<h1>Available Products</h1>

<%
    List<ProductBean> li = (List<ProductBean>)request.getAttribute("pbean");
    if (li != null && !li.isEmpty()) {
%>
<div class="table-container">
    <table>
        <tr>
            <th>Product Code</th>
            <th>Product Name</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Actions</th>
        </tr>
<%
        for (ProductBean pb : li) {
%>
        <tr>
            <td><%= pb.getCode() %></td>
            <td><%= pb.getName() %></td>
            <td><%= pb.getPrice() %></td>
            <td><%= pb.getStock() %></td>
            <td class="actions">
                <a href="editProductServlet?pcode=<%= pb.getCode() %>">Edit</a>
                <a href="deleteProductServlet?pcode=<%= pb.getCode() %>">Delete</a>
            </td>
        </tr>
<%
        }
%>
    </table>
</div>
<%
    } else {
%>
    <p>No products found.</p>
<%
    }
%>

<div class="button-group">
    <a href="product.html"><button>Add Product</button></a>
    <a href="logout"><button>Logout</button></a>
</div>

</body>
</html>
