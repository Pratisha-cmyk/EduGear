<%@ page import="com.edugear.model.User" %>
<%
User user = (User) session.getAttribute("loggedUser");
if (user == null || !"student".equals(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}
String error = (String) request.getAttribute("error");
String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Edit Profile</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background: radial-gradient(ellipse at 20% 50%, #1a2a4a 0%, #050d1a 60%, #000000 100%);
            font-family: 'Raleway', sans-serif;
            color: #ffffff;
            min-height: 100vh;
            display: flex;
            transition: background 0.5s ease;
        }

        body.theme-rose {
            background: radial-gradient(ellipse at 30% 20%, #8B0057 0%, #3d0035 30%, #1a0518 70%, #0a0010 100%);
        }

        .sidebar {
            width: 260px;
            background: linear-gradient(180deg, #060e1c 0%, #080f1e 100%);
            border-right: 1px solid rgba(201,168,76,0.15);
            display: flex;
            flex-direction: column;
            position: fixed;
            height: 100vh;
            overflow-y: auto;
            z-index: 100;
            transition: background 0.5s ease;
        }

        body.theme-rose .sidebar {
            background: linear-gradient(180deg, #10030f 0%, #1a0518 100%);
            border-right: 1px solid rgba(201,168,76,0.2);
        }

        .sidebar-logo { padding: 28px 24px; border-bottom: 1px solid rgba(201,168,76,0.1); display: flex; align-items: center; gap: 12px; }

        .emblem {
            width: 42px; height: 42px; border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            display: flex; align-items: center; justify-content: center;
            font-family: 'Playfair Display', serif; font-size: 18px; font-weight: 700;
            color: #060e1c; flex-shrink: 0; box-shadow: 0 4px 15px rgba(201,168,76,0.3);
        }

        .brand h2 { font-family: 'Playfair Display', serif; color: #c9a84c; font-size: 16px; letter-spacing: 3px; text-transform: uppercase; }
        .brand p { color: #2a3f5f; font-size: 9px; letter-spacing: 1.5px; text-transform: uppercase; margin-top: 2px; }
        body.theme-rose .brand p { color: #8a5070; }

        .sidebar-user { padding: 18px 24px; border-bottom: 1px solid rgba(201,168,76,0.1); display: flex; align-items: center; gap: 12px; }

        .user-avatar {
            width: 40px; height: 40px; border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c);
            display: flex; align-items: center; justify-content: center;
            font-size: 16px; font-weight: 700; color: #060e1c; flex-shrink: 0;
        }

        .user-info .name { font-size: 13px; font-weight: 600; color: #ffffff; }
        .user-info .role { font-size: 10px; color: #c9a84c; text-transform: uppercase; letter-spacing: 1px; }

        .sidebar-nav { padding: 12px 0; flex: 1; }
        .nav-section-label { padding: 12px 24px 4px; font-size: 9px; text-transform: uppercase; letter-spacing: 2px; color: #2a3f5f; }
        body.theme-rose .nav-section-label { color: #8a5070; }

        .sidebar-nav a {
            display: flex; align-items: center; gap: 10px; padding: 10px 24px;
            color: #4a6080; text-decoration: none; font-size: 13px; font-weight: 500;
            transition: all 0.3s ease; border-left: 3px solid transparent;
        }

        body.theme-rose .sidebar-nav a { color: #8a5070; }
        .sidebar-nav a:hover { color: #c9a84c; background: rgba(201,168,76,0.05); border-left-color: #c9a84c; }
        .sidebar-nav a.active { color: #c9a84c; background: rgba(201,168,76,0.08); border-left-color: #c9a84c; }
        .nav-icon { width: 18px; text-align: center; font-style: normal; }
        .sidebar-nav .logout-link { color: rgba(231,76,60,0.6); margin-top: 8px; border-top: 1px solid rgba(201,168,76,0.1); padding-top: 14px; }
        .sidebar-nav .logout-link:hover { color: #e74c3c; background: rgba(231,76,60,0.05); border-left-color: #e74c3c; }

        .main-content { margin-left: 260px; flex: 1; padding: 30px 40px; min-height: 100vh; display: flex; flex-direction: column; gap: 20px; }

        .topbar { display: flex; justify-content: space-between; align-items: center; padding-bottom: 16px; border-bottom: 1px solid rgba(201,168,76,0.1); }
        .topbar h1 { font-family: 'Playfair Display', serif; font-size: 24px; color: #ffffff; font-weight: 600; }
        .topbar h1 span { color: #c9a84c; }

        .theme-toggle {
            background: rgba(201,168,76,0.08); border: 1px solid rgba(201,168,76,0.3);
            color: #c9a84c; padding: 7px 16px; border-radius: 20px; cursor: pointer;
            font-size: 11px; font-family: 'Raleway', sans-serif; letter-spacing: 1px;
            text-transform: uppercase; transition: all 0.3s ease;
        }

        .theme-toggle:hover { background: #c9a84c; color: #060e1c; }

        .alert { padding: 11px 18px; border-radius: 8px; font-size: 13px; }
        .alert-success { background: rgba(46,204,113,0.1); border: 1px solid rgba(46,204,113,0.3); color: #2ecc71; }
        .alert-error { background: rgba(231,76,60,0.1); border: 1px solid rgba(231,76,60,0.3); color: #e74c3c; }

        .profile-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        .form-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px;
            padding: 28px;
            position: relative;
            overflow: hidden;
        }

        body.theme-rose .form-card {
            background: linear-gradient(145deg, #2a0828, #1f0520);
            border-color: rgba(201,168,76,0.2);
        }

        .form-card::before {
            content: '';
            position: absolute;
            top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.3), transparent);
        }

        .card-title {
            font-family: 'Playfair Display', serif;
            font-size: 15px; color: #c9a84c;
            margin-bottom: 20px; padding-bottom: 12px;
            border-bottom: 1px solid rgba(201,168,76,0.1);
        }

        .form-group { margin-bottom: 16px; }

        .form-group label {
            display: block; font-size: 9px; font-weight: 600; color: #c9a84c;
            letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px;
        }

        .form-group input {
            width: 100%; padding: 11px 16px;
            background: rgba(255,255,255,0.03) !important;
            border: 1px solid rgba(201,168,76,0.2); border-radius: 8px;
            color: #ffffff !important; font-family: 'Raleway', sans-serif; font-size: 13px;
            outline: none; transition: border-color 0.3s;
            -webkit-text-fill-color: #ffffff !important;
            box-shadow: 0 0 0px 1000px #091529 inset !important;
        }

        body.theme-rose .form-group input {
            box-shadow: 0 0 0px 1000px #1f0520 inset !important;
        }

        .form-group input:focus { border-color: #c9a84c; }
        .form-group input:disabled { opacity: 0.4; cursor: not-allowed; }
        .form-group input::placeholder { color: #2a3f5f; }

        .password-wrapper { position: relative; }
        .password-wrapper input { padding-right: 44px; }

        .eye-icon {
            position: absolute; right: 14px; top: 50%; transform: translateY(-50%);
            cursor: pointer; color: #4a6080; font-size: 14px; transition: color 0.3s;
        }

        .eye-icon:hover { color: #c9a84c; }

        .form-error { font-size: 10px; color: #e74c3c; margin-top: 4px; padding-left: 4px; }

        .btn-save {
            width: 100%; padding: 12px;
            background: linear-gradient(135deg, #a07830, #c9a84c);
            border: none; border-radius: 8px; color: #060e1c;
            font-family: 'Raleway', sans-serif; font-size: 12px; font-weight: 700;
            letter-spacing: 2px; text-transform: uppercase; cursor: pointer;
            transition: all 0.3s ease; margin-top: 8px;
        }

        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(201,168,76,0.3); }

        .profile-info {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px; padding: 28px;
            display: flex; flex-direction: column; align-items: center;
            text-align: center; gap: 12px;
        }

        body.theme-rose .profile-info { background: linear-gradient(145deg, #2a0828, #1f0520); }

        .profile-avatar {
            width: 80px; height: 80px; border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            display: flex; align-items: center; justify-content: center;
            font-family: 'Playfair Display', serif; font-size: 32px; font-weight: 700;
            color: #060e1c; box-shadow: 0 8px 25px rgba(201,168,76,0.3);
        }

        .profile-name { font-family: 'Playfair Display', serif; font-size: 20px; color: #ffffff; }
        .profile-email { font-size: 12px; color: #4a6080; }
        .profile-role {
            display: inline-block; padding: 4px 14px; border-radius: 20px;
            background: rgba(201,168,76,0.1); border: 1px solid rgba(201,168,76,0.3);
            color: #c9a84c; font-size: 10px; letter-spacing: 2px; text-transform: uppercase;
        }

        .profile-divider { width: 40px; height: 1px; background: rgba(201,168,76,0.2); }

        .profile-stat { font-size: 12px; color: #4a6080; }
        .profile-stat span { color: #c9a84c; font-weight: 600; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-logo">
            <div class="emblem">E</div>
            <div class="brand"><h2>EduGear</h2><p>Management System</p></div>
        </div>
        <div class="sidebar-user">
            <div class="user-avatar"><%= user.getFullName().charAt(0) %></div>
            <div class="user-info">
                <div class="name"><%= user.getFullName() %></div>
                <div class="role">Student</div>
            </div>
        </div>
        <div class="sidebar-nav">
            <div class="nav-section-label">Main</div>
            <a href="user-dashboard.jsp"><span class="nav-icon">&#9632;</span> Dashboard</a>
            <div class="nav-section-label">Equipment</div>
            <a href="equipment-list.jsp"><span class="nav-icon">&#9670;</span> Browse Equipment</a>
            <a href="my-checkouts.jsp"><span class="nav-icon">&#9670;</span> My Checkouts</a>
            <a href="my-reservations.jsp"><span class="nav-icon">&#9670;</span> My Reservations</a>
            <a href="my-fines.jsp"><span class="nav-icon">&#9670;</span> My Fines</a>
            <div class="nav-section-label">Account</div>
            <a href="edit-profile.jsp" class="active"><span class="nav-icon">&#9670;</span> Edit Profile</a>
            <a href="about.jsp"><span class="nav-icon">&#9670;</span> About</a>
            <a href="contact.jsp"><span class="nav-icon">&#9670;</span> Contact</a>
            <a href="logout" class="logout-link"><span class="nav-icon">&#9658;</span> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <div class="topbar">
            <h1>Edit <span>Profile</span></h1>
            <button class="theme-toggle" onclick="toggleTheme()">Rose Theme</button>
        </div>

        <% if (error != null) { %>
            <div class="alert alert-error" id="msg"><%= error %></div>
        <% } %>
        <% if (success != null) { %>
            <div class="alert alert-success" id="msg"><%= success %></div>
        <% } %>

        <div class="profile-grid">
            <div class="profile-info">
                <div class="profile-avatar"><%= user.getFullName().charAt(0) %></div>
                <div class="profile-name"><%= user.getFullName() %></div>
                <div class="profile-email"><%= user.getEmail() %></div>
                <div class="profile-role">Student</div>
                <div class="profile-divider"></div>
                <div class="profile-stat">Phone: <span><%= user.getPhone() %></span></div>
            </div>

            <div>
                <div class="form-card" style="margin-bottom: 20px;">
                    <div class="card-title">Personal Information</div>
                    <form action="UpdateProfileServlet" method="post" autocomplete="off">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text" name="fullName" id="fullName"
                                value="<%= user.getFullName() %>" required />
                            <div class="form-error" id="nameError"></div>
                        </div>
                        <div class="form-group">
                            <label>Email Address</label>
                            <input type="email" value="<%= user.getEmail() %>" disabled />
                        </div>
                        <div class="form-group">
                            <label>Phone Number</label>
                            <input type="text" name="phone" id="phone"
                                value="<%= user.getPhone() %>" required />
                            <div class="form-error" id="phoneError"></div>
                        </div>
                        <div class="form-group">
                            <label>New Password (leave blank to keep current)</label>
                            <div class="password-wrapper">
                                <input type="password" name="newPassword" id="newPassword"
                                    placeholder="New password" autocomplete="new-password" />
                                <span class="eye-icon" onclick="togglePassword('newPassword', this)">&#128065;</span>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Confirm New Password</label>
                            <div class="password-wrapper">
                                <input type="password" name="confirmPassword" id="confirmPassword"
                                    placeholder="Confirm password" autocomplete="new-password" />
                                <span class="eye-icon" onclick="togglePassword('confirmPassword', this)">&#128065;</span>
                            </div>
                            <div class="form-error" id="passError"></div>
                        </div>
                        <button type="submit" class="btn-save">Save Changes</button>
                    </form>
                </div>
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
            err.textContent = this.value !== document.getElementById("newPassword").value ? "Passwords do not match." : "";
        });

        function toggleTheme() {
            var body = document.body;
            var btn = document.querySelector('.theme-toggle');
            if (body.classList.contains('theme-rose')) {
                body.classList.remove('theme-rose');
                btn.textContent = 'Rose Theme';
                localStorage.setItem('theme', 'dark');
            } else {
                body.classList.add('theme-rose');
                btn.textContent = 'Dark Theme';
                localStorage.setItem('theme', 'rose');
            }
        }

        if (localStorage.getItem('theme') === 'rose') {
            document.body.classList.add('theme-rose');
            document.querySelector('.theme-toggle').textContent = 'Dark Theme';
        }

        var msg = document.getElementById("msg");
        if (msg) {
            setTimeout(function() { msg.style.display = "none"; }, 4000);
        }
    </script>
</body>
</html>