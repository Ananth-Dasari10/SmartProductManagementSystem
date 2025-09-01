<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Message Page</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #ffecd2, #fcb69f);
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        height: 100vh;
        color: #333;
    }

    .message-box {
        background: rgba(255, 255, 255, 0.95);
        padding: 25px 40px;
        border-radius: 16px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        text-align: center;
        margin-bottom: 30px;
        animation: fadeIn 0.8s ease;
    }

    .message-box p {
        font-size: 1.2em;
        margin: 0;
        color: #555;
    }

    .button-group {
        display: flex;
        gap: 15px;
    }

    .button-group a button {
        padding: 12px 25px;
        border: none;
        border-radius: 30px;
        background: linear-gradient(45deg, #ff6a00, #ee0979);
        color: white;
        font-size: 15px;
        cursor: pointer;
        box-shadow: 0 4px 14px rgba(238, 9, 121, 0.4);
        transition: all 0.3s ease;
    }

    .button-group a button:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 22px rgba(238, 9, 121, 0.6);
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>
<body>

<div class="message-box">
    <p>
        <%
            String msg = (String) request.getAttribute("msg");
            out.println(msg);
        %>
    </p>
</div>

<div class="button-group">
    <a href="product.html"><button>Add Product</button></a>
    <a href="ViewAllProducts"><button>View All Products</button></a>
    <a href="logout"><button>Logout</button></a>
</div>

</body>
</html>
