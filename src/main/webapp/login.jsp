<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Login</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            background: radial-gradient(ellipse at 20% 50%, #1a2a4a 0%, #050d1a 60%, #000000 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .login-container {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            width: 100%;
            padding: 20px;
        }

        .login-card {
            background: linear-gradient(145deg, #0d1f3c 0%, #091529 50%, #060e1c 100%);
            border: 1px solid rgba(201, 168, 76, 0.3);
            border-radius: 60px;
            padding: 60px 50px;
            width: 100%;
            max-width: 460px;
            position: relative;
            overflow: hidden;
            box-shadow:
                0 0 0 1px rgba(201,168,76,0.1),
                0 20px 60px rgba(0,0,0,0.8),
                0 0 100px rgba(201,168,76,0.05);
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 10%;
            width: 80%;
            height: 1px;
            background: linear-gradient(90deg, transparent, #c9a84c, transparent);
        }

        .login-card::after {
            content: '';
            position: absolute;
            top: -100px;
            right: -100px;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(201,168,76,0.06) 0%, transparent 70%);
            pointer-events: none;
        }

        .login-logo {
            text-align: center;
            margin-bottom: 40px;
        }

        .login-logo .logo-emblem {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d, #c9a84c);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 700;
            color: #060e1c;
            box-shadow: 0 4px 20px rgba(201,168,76,0.4), 0 0 40px rgba(201,168,76,0.1);
        }

        .login-logo h1 {
            font-family: 'Playfair Display', serif;
            font-size: 30px;
            letter-spacing: 6px;
            text-transform: uppercase;
            background: linear-gradient(135deg, #a07830, #e8c96d, #c9a84c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .login-logo p {
            color: #4a6080;
            font-size: 10px;
            letter-spacing: 3px;
            text-transform: uppercase;
            margin-top: 6px;
        }

        .login-heading {
            font-family: 'Playfair Display', serif;
            color: #ffffff;
            font-size: 22px;
            text-align: center;
            margin-bottom: 32px;
            font-weight: 400;
        }

        .login-heading span {
            color: #c9a84c;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            font-size: 10px;
            font-weight: 600;
            color: #c9a84c;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 24px;
            background: rgba(255,255,255,0.03);
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 50px;
            color: #ffffff;
            font-family: 'Raleway', sans-serif;
            font-size: 14px;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-group input:focus {
            border-color: #c9a84c;
            background: rgba(201,168,76,0.05);
            box-shadow: 0 0 0 3px rgba(201,168,76,0.08);
        }

        .form-group input::placeholder {
            color: #2a3f5f;
        }

        .password-wrapper {
            position: relative;
        }

        .password-wrapper input {
            padding-right: 52px;
        }

        .eye-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #4a6080;
            font-size: 15px;
            transition: color 0.3s;
        }

        .eye-icon:hover {
            color: #c9a84c;
        }

        .btn-login {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            border: none;
            border-radius: 50px;
            color: #060e1c;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            box-shadow: 0 4px 20px rgba(201,168,76,0.3);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(201,168,76,0.5);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .auth-links {
            text-align: center;
            margin-top: 28px;
        }

        .auth-links a {
            color: #4a6080;
            text-decoration: none;
            font-size: 12px;
            display: block;
            margin-top: 10px;
            letter-spacing: 0.5px;
            transition: color 0.3s;
        }

        .auth-links a:hover {
            color: #c9a84c;
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 16px;
            margin: 28px 0;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: rgba(201,168,76,0.15);
        }

        .divider span {
            color: #2a3f5f;
            font-size: 10px;
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .alert {
            padding: 12px 20px;
            border-radius: 50px;
            margin-bottom: 20px;
            font-size: 13px;
            text-align: center;
        }

        .alert-error {
            background: rgba(231,76,60,0.1);
            border: 1px solid rgba(231,76,60,0.3);
            color: #e74c3c;
        }

        .alert-success {
            background: rgba(46,204,113,0.1);
            border: 1px solid rgba(46,204,113,0.3);
            color: #2ecc71;
        }

        .particle {
            position: fixed;
            width: 2px;
            height: 2px;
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

    <div class="login-container">
        <div class="login-card">
            <div class="login-logo">
                <div class="logo-emblem">E</div>
                <h1>EduGear</h1>
                <p>Premium Equipment Management</p>
            </div>

            <% String error = (String) request.getAttribute("error"); %>
            <% String success = (String) request.getAttribute("success"); %>
            <% if (error != null) { %>
                <div class="alert alert-error" id="msg"><%= error %></div>
            <% } %>
            <% if (success != null) { %>
                <div class="alert alert-success" id="msg"><%= success %></div>
            <% } %>

            <h2 class="login-heading">Sign in to your <span>account</span></h2>

            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" required placeholder="you@example.com" />
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" id="password"
                            required placeholder="••••••••" />
                        <span class="eye-icon" onclick="togglePassword('password', this)">👁</span>
                    </div>
                </div>

                <button type="submit" class="btn-login">Sign In</button>
            </form>

            <div class="divider"><span>or</span></div>

            <div class="auth-links">
                <a href="register.jsp">Don't have an account? &nbsp;Register now</a>
                <a href="forgot-password.jsp">Forgot your password?</a>
            </div>
        </div>
    </div>

    <script>
        function togglePassword(fieldId, icon) {
            var field = document.getElementById(fieldId);
            if (field.type === "password") {
                field.type = "text";
                icon.style.opacity = "0.5";
            } else {
                field.type = "password";
                icon.style.opacity = "1";
            }
        }

        var msg = document.getElementById("msg");
        if (msg) {
            setTimeout(function() {
                msg.style.display = "none";
            }, 4000);
        }
    </script>
</body>
</html>