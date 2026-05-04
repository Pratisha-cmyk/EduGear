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
    <title>EduGear - About</title>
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

        .main-content { margin-left: 260px; flex: 1; padding: 30px 40px; min-height: 100vh; display: flex; flex-direction: column; gap: 24px; }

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

        .hero-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 20px; padding: 40px;
            text-align: center; position: relative; overflow: hidden;
        }

        body.theme-rose .hero-card { background: linear-gradient(145deg, #2a0828, #1f0520); }

        .hero-card::before {
            content: '';
            position: absolute; top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.5), transparent);
        }

        .hero-emblem {
            width: 80px; height: 80px; border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 20px;
            font-family: 'Playfair Display', serif; font-size: 32px; font-weight: 700;
            color: #060e1c; box-shadow: 0 8px 30px rgba(201,168,76,0.4);
        }

        .hero-card h2 {
            font-family: 'Playfair Display', serif;
            font-size: 28px; color: #c9a84c;
            letter-spacing: 4px; text-transform: uppercase; margin-bottom: 12px;
        }

        .hero-card p { font-size: 14px; color: #a8b8d0; line-height: 1.8; max-width: 600px; margin: 0 auto; }
        body.theme-rose .hero-card p { color: #e8c0d8; }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .info-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px; padding: 24px;
            position: relative; overflow: hidden;
        }

        body.theme-rose .info-card { background: linear-gradient(145deg, #2a0828, #1f0520); border-color: rgba(201,168,76,0.2); }

        .info-card::before {
            content: '';
            position: absolute; top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.3), transparent);
        }

        .info-card .qline { width: 30px; height: 2px; background: linear-gradient(90deg, #a07830, #c9a84c); border-radius: 2px; margin-bottom: 14px; }
        .info-card h3 { font-family: 'Playfair Display', serif; font-size: 15px; color: #ffffff; margin-bottom: 10px; }
        .info-card p { font-size: 12px; color: #4a6080; line-height: 1.7; }
        body.theme-rose .info-card p { color: #8a5070; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-logo">
            <div class="emblem">E</div>
            <div class="brand"><h2>EduGear</h2><p>Management System</p></div>
        </div>
        <% if (user != null) { %>
        <div class="sidebar-user">
            <div class="user-avatar"><%= user.getFullName().charAt(0) %></div>
            <div class="user-info">
                <div class="name"><%= user.getFullName() %></div>
                <div class="role"><%= role %></div>
            </div>
        </div>
        <% } %>
        <div class="sidebar-nav">
            <% if ("admin".equals(role)) { %>
            <div class="nav-section-label">Main</div>
            <a href="admin-dashboard.jsp"><span class="nav-icon">&#9632;</span> Dashboard</a>
            <div class="nav-section-label">Management</div>
            <a href="manage-equipment.jsp"><span class="nav-icon">&#9670;</span> Equipment</a>
            <a href="manage-users.jsp"><span class="nav-icon">&#9670;</span> Users</a>
            <a href="manage-checkouts.jsp"><span class="nav-icon">&#9670;</span> Checkouts</a>
            <a href="manage-reservations.jsp"><span class="nav-icon">&#9670;</span> Reservations</a>
            <a href="manage-fines.jsp"><span class="nav-icon">&#9670;</span> Fines</a>
            <div class="nav-section-label">Other</div>
            <a href="about.jsp" class="active"><span class="nav-icon">&#9670;</span> About</a>
            <a href="contact.jsp"><span class="nav-icon">&#9670;</span> Contact</a>
            <a href="logout" class="logout-link"><span class="nav-icon">&#9658;</span> Logout</a>
            <% } else { %>
            <div class="nav-section-label">Main</div>
            <a href="user-dashboard.jsp"><span class="nav-icon">&#9632;</span> Dashboard</a>
            <div class="nav-section-label">Equipment</div>
            <a href="equipment-list.jsp"><span class="nav-icon">&#9670;</span> Browse Equipment</a>
            <a href="my-checkouts.jsp"><span class="nav-icon">&#9670;</span> My Checkouts</a>
            <a href="my-reservations.jsp"><span class="nav-icon">&#9670;</span> My Reservations</a>
            <a href="my-fines.jsp"><span class="nav-icon">&#9670;</span> My Fines</a>
            <div class="nav-section-label">Account</div>
            <a href="edit-profile.jsp"><span class="nav-icon">&#9670;</span> Edit Profile</a>
            <a href="about.jsp" class="active"><span class="nav-icon">&#9670;</span> About</a>
            <a href="contact.jsp"><span class="nav-icon">&#9670;</span> Contact</a>
            <a href="logout" class="logout-link"><span class="nav-icon">&#9658;</span> Logout</a>
            <% } %>
        </div>
    </div>

    <div class="main-content">
        <div class="topbar">
            <h1>About <span>EduGear</span></h1>
            <button class="theme-toggle" onclick="toggleTheme()">Rose Theme</button>
        </div>

        <div class="hero-card">
            <div class="hero-emblem">E</div>
            <h2>EduGear</h2>
            <p>
                EduGear is a premium equipment management platform built for Islington College.
                It connects students with the tools they need and gives administrators
                full control over inventory, lending and accountability.
            </p>
        </div>

        <div class="info-grid">
            <div class="info-card">
                <div class="qline"></div>
                <h3>What is EduGear?</h3>
                <p>A web-based system that lets students borrow and reserve educational equipment
                while giving administrators full oversight of inventory and records.</p>
            </div>
            <div class="info-card">
                <div class="qline"></div>
                <h3>For Students</h3>
                <p>Browse available equipment, borrow items, make reservations,
                track your borrowing history and view any outstanding fines — all in one place.</p>
            </div>
            <div class="info-card">
                <div class="qline"></div>
                <h3>For Administrators</h3>
                <p>Manage the full equipment inventory, approve reservations, assign fines,
                track all checkouts and manage student accounts with ease.</p>
            </div>
        </div>
    </div>

    <script>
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
    </script>
</body>
</html>