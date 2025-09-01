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
        padding: 40px 20px;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #e0eafc, #cfdef3);
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    h1 {
        color: #333;
        margin-bottom: 30px;
        font-size: 32px;
    }

    .table-container {
        width: 90%;
        max-width: 1000px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        overflow: hidden;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 16px;
        text-align: center;
    }

    th {
        background: linear-gradient(90deg, #0072ff, #00c6ff);
        color: white;
        font-size: 16px;
    }

    td {
        font-size: 15px;
        color: #333;
    }

    tr:nth-child(even) {
        background-color: #f8f9fa;
    }

    tr:hover {
        background-color: #e3f2fd;
        transition: background-color 0.3s ease;
    }

    .actions a {
        text-decoration: none;
        padding: 8px 18px;
        border-radius: 25px;
        background: #28a745;
        color: white;
        font-weight: bold;
        transition: background 0.3s ease;
    }

    .actions a:hover {
        background: #1e7e34;
    }

    p {
        font-size: 18px;
        color: #555;
        margin-top: 40px;
    }

    .logout-btn {
        margin-top: 40px;
        background: #ff416c;
        background: linear-gradient(to right, #ff4b2b, #ff416c);
        border: none;
        color: white;
        padding: 12px 30px;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s ease;
    }

    .logout-btn:hover {
        background: linear-gradient(to right, #ff1b4b, #e91e63);
        box-shadow: 0 6px 18px rgba(255, 65, 108, 0.4);
        transform: translateY(-2px);
    }

</style>
</head>
<body>

<h1>Available Products</h1>

<%
    List<ProductBean> li = (List<ProductBean>) request.getAttribute("pbean");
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
            <td>₹<%= pb.getPrice() %></td>
            <td><%= pb.getStock() %></td>
            <td class="actions">
                <a href="buyProductServlet?pcode=<%= pb.getCode() %>">Buy</a>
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

<form action="logout" method="get">
    <button class="logout-btn">Logout</button>
</form>

</body>
</html>
