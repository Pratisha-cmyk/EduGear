<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.edugear.model.User" %>
<%
User user = (User) session.getAttribute("loggedUser");
String role = (user != null) ? user.getRole() : "";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Page Not Found</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: radial-gradient(ellipse at 20% 50%, #1a2a4a 0%, #050d1a 60%, #000000 100%);
            font-family: 'Raleway', sans-serif;
            color: #ffffff;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 20px;
        }

        .error-container {
            max-width: 500px;
        }

        .error-number {
            font-family: 'Playfair Display', serif;
            font-size: 120px;
            line-height: 1;
            background: linear-gradient(135deg, #a07830, #e8c96d, #c9a84c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .error-line {
            width: 60px;
            height: 2px;
            background: linear-gradient(90deg, #a07830, #c9a84c);
            margin: 0 auto 24px;
            border-radius: 2px;
        }

        .error-title {
            font-family: 'Playfair Display', serif;
            font-size: 24px;
            color: #ffffff;
            margin-bottom: 12px;
        }

        .error-desc {
            font-size: 13px;
            color: #4a6080;
            margin-bottom: 36px;
            line-height: 1.7;
        }

        .btn-home {
            display: inline-block;
            padding: 13px 36px;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            border: none; border-radius: 50px; color: #060e1c;
            font-family: 'Raleway', sans-serif; font-size: 12px; font-weight: 700;
            letter-spacing: 2px; text-transform: uppercase; cursor: pointer;
            transition: all 0.3s ease; text-decoration: none;
            box-shadow: 0 4px 20px rgba(201,168,76,0.3);
        }

        .btn-home:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(201,168,76,0.5);
        }

        .particle {
            position: fixed;
            width: 2px; height: 2px;
            background: #c9a84c;
            border-radius: 50%;
            opacity: 0;
            animation: float 8s infinite;
        }

        @keyframes float {
            0% { opacity: 0; transform: translateY(100vh) scale(0); }
            10% { opacity: 0.6; }
            90% { opacity: 0.2; }
            100% { opacity: 0; transform: translateY(-100px) scale(1); }
        }
    </style>
</head>
<body>
    <div class="particle" style="left:10%; animation-delay:0s; animation-duration:9s;"></div>
    <div class="particle" style="left:25%; animation-delay:2s; animation-duration:7s;"></div>
    <div class="particle" style="left:40%; animation-delay:4s; animation-duration:11s;"></div>
    <div class="particle" style="left:60%; animation-delay:1s; animation-duration:8s;"></div>
    <div class="particle" style="left:75%; animation-delay:3s; animation-duration:10s;"></div>
    <div class="particle" style="left:90%; animation-delay:5s; animation-duration:7s;"></div>

    <div class="error-container">
        <div class="error-number">404</div>
        <div class="error-line"></div>
        <div class="error-title">Page Not Found</div>
        <div class="error-desc">
            The page you are looking for does not exist or has been moved.
            Please check the URL or go back to the dashboard.
        </div>
        <% if ("admin".equals(role)) { %>
            <a href="admin-dashboard.jsp" class="btn-home">Back to Dashboard</a>
        <% } else if ("student".equals(role)) { %>
            <a href="user-dashboard.jsp" class="btn-home">Back to Dashboard</a>
        <% } else { %>
            <a href="login.jsp" class="btn-home">Go to Login</a>
        <% } %>
    </div>
</body>
</html>