<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>System Message</title>
  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(120deg, #89f7fe, #66a6ff);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      color: #333;
    }

    .card {
      background: #ffffffee;
      padding: 40px 30px;
      border-radius: 16px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
      text-align: center;
      max-width: 500px;
      width: 90%;
    }

    .card h1 {
      margin-bottom: 20px;
      font-size: 2em;
      color: #4e54c8;
    }

    .card p {
      font-size: 1.2em;
      color: #555;
      word-wrap: break-word;
    }
  </style>
</head>
<body>
  <div class="card">
    <p>
      <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null && !msg.trim().isEmpty()) {
            out.println(msg);
        } else {
            out.println("No message to display.");
        }
      %>
    </p>
  </div>
</body>
</html>
