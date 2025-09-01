<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="login.com.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Welcome Page</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #74ebd5, #ACB6E5);
      height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      color: #333;
    }

    .message-container {
      background-color: rgba(255, 255, 255, 0.92);
      padding: 40px 50px;
      border-radius: 18px;
      box-shadow: 0 12px 35px rgba(0, 0, 0, 0.3);
      text-align: center;
      margin-bottom: 30px;
      animation: fadeIn 1s ease-out;
    }

    .message-container h1 {
      font-size: 2em;
      margin-bottom: 10px;
      color: #4e54c8;
    }

    .message-container p {
      font-size: 1.2em;
      color: #555;
      margin-top: 0;
    }

    .button-group {
      display: flex;
      gap: 15px;
    }

    .button-group a button {
      padding: 12px 22px;
      border: none;
      border-radius: 30px;
      font-size: 16px;
      background: linear-gradient(45deg, #0072ff, #00c6ff);
      color: white;
      cursor: pointer;
      box-shadow: 0 5px 15px rgba(0, 198, 255, 0.4);
      transition: all 0.3s ease;
    }

    .button-group a button:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(0, 198, 255, 0.6);
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-20px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>
<body>
  <%
    AdminBean ab = (AdminBean) session.getAttribute("bean");
  %>
  <div class="message-container">
    <h1>Welcome, <%= ab.getFname() %>!</h1>
    <p>Glad to have you back. Choose an option below:</p>
  </div>

  <div class="button-group">
    <a href="product.html"><button>Add Product</button></a>
    <a href="ViewAllProducts"><button>View All Products</button></a>
    <a href="logout"><button>Logout</button></a>
  </div>
</body>
</html>
