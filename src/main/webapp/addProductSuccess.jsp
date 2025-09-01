<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import ="login.com.*"%>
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
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
                        url('https://source.unsplash.com/1600x900/?nature,technology') no-repeat center center fixed;
            background-size: cover;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            flex-direction: column;
            text-align: center;
        }
        .message {
            background: rgba(0,0,0,0.6);
            padding: 20px 30px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 1.5rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
            animation: fadeIn 1s ease-out;
        }
        .button-group {
            display: flex;
            gap: 20px;
        }
        .button-group a {
            text-decoration: none;
        }
        .button-group button {
            background: #00c6ff;
            background: linear-gradient(45deg, #0072ff, #00c6ff);
            border: none;
            color: white;
            padding: 14px 30px;
            border-radius: 30px;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 24px rgba(0,198,255,0.4);
        }
        .button-group button:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 28px rgba(0,198,255,0.6);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <%
        String msg = (String)request.getAttribute("msg");
        if(msg != null && !msg.trim().isEmpty()) {
    %>
        <div class="message"><%= msg %></div>
    <%
        }
    %>
    <div class="button-group">
        <a href="ViewAllProducts"><button>View All Products</button></a>
        <a href="logout"><button>Logout</button></a>
    </div>
</body>
</html>
