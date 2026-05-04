<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.edugear.model.User" %>
<%
User loggedUser = (User) session.getAttribute("loggedUser");
if (loggedUser != null) {
    if (loggedUser.getRole().equals("admin")) {
        response.sendRedirect("admin-dashboard.jsp");
    } else {
        response.sendRedirect("user-dashboard.jsp");
    }
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Register</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: radial-gradient(ellipse at 20% 50%, #1a2a4a 0%, #050d1a 60%, #000000 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            font-family: 'Raleway', sans-serif;
        }

        .login-card {
            background: linear-gradient(145deg, #0d1f3c 0%, #091529 50%, #060e1c 100%);
            border: 1px solid rgba(201, 168, 76, 0.3);
            border-radius: 40px;
            padding: 40px 44px;
            width: 100%;
            max-width: 520px;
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
            top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, #c9a84c, transparent);
        }

        .login-logo {
            text-align: center;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 14px;
        }

        .logo-emblem {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            font-weight: 700;
            color: #060e1c;
            box-shadow: 0 4px 20px rgba(201,168,76,0.4);
            flex-shrink: 0;
        }

        .logo-text h1 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            letter-spacing: 5px;
            text-transform: uppercase;
            background: linear-gradient(135deg, #a07830, #e8c96d, #c9a84c);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .logo-text p {
            color: #4a6080;
            font-size: 9px;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-top: 2px;
        }

        .login-heading {
            font-family: 'Playfair Display', serif;
            color: #ffffff;
            font-size: 18px;
            text-align: center;
            margin-bottom: 22px;
            font-weight: 400;
        }

        .login-heading span { color: #c9a84c; }

        .two-col {
            display: flex;
            gap: 14px;
        }

        .two-col .form-group { flex: 1; }

        .form-group { margin-bottom: 14px; }

        .form-group label {
            display: block;
            font-size: 9px;
            font-weight: 600;
            color: #c9a84c;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 6px;
        }

        .form-group input {
            width: 100%;
            padding: 11px 20px;
            background: rgba(255,255,255,0.03) !important;
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 50px;
            color: #ffffff !important;
            font-family: 'Raleway', sans-serif;
            font-size: 13px;
            transition: all 0.3s ease;
            outline: none;
            -webkit-text-fill-color: #ffffff !important;
            box-shadow: 0 0 0px 1000px #091529 inset !important;
        }

        .form-group input:focus {
            border-color: #c9a84c;
            box-shadow: 0 0 0px 1000px #0d1f3c inset, 0 0 0 3px rgba(201,168,76,0.08) !important;
        }

        .form-group input::placeholder { color: #2a3f5f; }

        .password-wrapper { position: relative; }
        .password-wrapper input { padding-right: 44px; }

        .eye-icon {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #4a6080;
            font-size: 14px;
            transition: color 0.3s;
        }

        .eye-icon:hover { color: #c9a84c; }

        .form-error {
            font-size: 10px;
            color: #e74c3c;
            margin-top: 4px;
            padding-left: 12px;
        }

        .btn-login {
            width: 100%;
            padding: 13px;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            border: none;
            border-radius: 50px;
            color: #060e1c;
            font-family: 'Raleway', sans-serif;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 3px;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 6px;
            box-shadow: 0 4px 20px rgba(201,168,76,0.3);
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(201,168,76,0.5);
        }

        .auth-links { text-align: center; margin-top: 16px; }

        .auth-links a {
            color: #4a6080;
            text-decoration: none;
            font-size: 12px;
            transition: color 0.3s;
        }

        .auth-links a:hover { color: #c9a84c; }

        .alert {
            padding: 10px 20px;
            border-radius: 50px;
            margin-bottom: 14px;
            font-size: 12px;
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

    <div class="login-card">
        <div class="login-logo">
            <div class="logo-emblem">E</div>
            <div class="logo-text">
                <h1>EduGear</h1>
                <p>Premium Equipment Management</p>
            </div>
        </div>

        <h2 class="login-heading">Create your <span>account</span></h2>

        <% String error = (String) request.getAttribute("error"); %>
        <% String success = (String) request.getAttribute("success"); %>
        <% if (error != null) { %>
            <div class="alert alert-error" id="msg"><%= error %></div>
        <% } %>
        <% if (success != null) { %>
            <div class="alert alert-success" id="msg"><%= success %></div>
        <% } %>

        <form action="RegisterServlet" method="post" autocomplete="off">
            <div class="two-col">
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" id="fullName"
                        required placeholder="John Doe" autocomplete="off" />
                    <div class="form-error" id="nameError"></div>
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="phone" id="phone"
                        required placeholder="98XXXXXXXX" autocomplete="off" />
                    <div class="form-error" id="phoneError"></div>
                </div>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email"
                    required placeholder="you@example.com" autocomplete="off" />
            </div>

            <div class="two-col">
                <div class="form-group">
                    <label>Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="password" id="password"
                            required placeholder="Min. 6 chars" autocomplete="new-password" />
                        <span class="eye-icon" onclick="togglePassword('password', this)">👁</span>
                    </div>
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <div class="password-wrapper">
                        <input type="password" name="confirmPassword" id="confirmPassword"
                            required placeholder="Re-enter" autocomplete="new-password" />
                        <span class="eye-icon" onclick="togglePassword('confirmPassword', this)">👁</span>
                    </div>
                    <div class="form-error" id="passError"></div>
                </div>
            </div>

            <button type="submit" class="btn-login">Create Account</button>
        </form>

        <div class="auth-links">
            <a href="login.jsp">Already have an account? Sign in</a>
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

        document.getElementById("fullName").addEventListener("input", function() {
            var err = document.getElementById("nameError");
            err.textContent = !/^[a-zA-Z ]+$/.test(this.value) ? "Letters only." : "";
        });

        document.getElementById("phone").addEventListener("input", function() {
            var err = document.getElementById("phoneError");
            err.textContent = !/^[0-9]{10}$/.test(this.value) ? "10 digits only." : "";
        });

        document.getElementById("confirmPassword").addEventListener("input", function() {
            var err = document.getElementById("passError");
            err.textContent = this.value !== document.getElementById("password").value ? "Passwords do not match." : "";
        });

        var msg = document.getElementById("msg");
        if (msg) {
            setTimeout(function() { msg.style.display = "none"; }, 4000);
        }
    </script>
</body>
</html>