<%@ page import="com.edugear.model.User" %>
<%@ page import="com.edugear.dao.EquipmentDAO" %>
<%@ page import="com.edugear.dao.UserDAO" %>
<%@ page import="com.edugear.dao.CheckoutDAO" %>
<%@ page import="com.edugear.dao.FineDAO" %>
<%@ page import="java.util.List" %>
<%
User user = (User) session.getAttribute("loggedUser");
if (user == null || !"admin".equals(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}
EquipmentDAO equipmentDAO = new EquipmentDAO();
UserDAO userDAO = new UserDAO();
CheckoutDAO checkoutDAO = new CheckoutDAO();
FineDAO fineDAO = new FineDAO();

int totalEquipment = equipmentDAO.getAllEquipment().size();
int totalStudents = userDAO.getAllUsers().size();
int totalBorrowed = (int) checkoutDAO.getAllCheckouts().stream().filter(c -> "borrowed".equals(c.getStatus())).count();
int unpaidFines = (int) fineDAO.getAllFines().stream().filter(f -> !f.isPaid()).count();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Admin Dashboard</title>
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

        .sidebar-logo {
            padding: 28px 24px;
            border-bottom: 1px solid rgba(201,168,76,0.1);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .emblem {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c, #e8c96d);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', serif;
            font-size: 18px;
            font-weight: 700;
            color: #060e1c;
            flex-shrink: 0;
            box-shadow: 0 4px 15px rgba(201,168,76,0.3);
        }

        .brand h2 {
            font-family: 'Playfair Display', serif;
            color: #c9a84c;
            font-size: 16px;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        .brand p {
            color: #2a3f5f;
            font-size: 9px;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            margin-top: 2px;
        }

        body.theme-rose .brand p { color: #8a5070; }

        .sidebar-user {
            padding: 18px 24px;
            border-bottom: 1px solid rgba(201,168,76,0.1);
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #a07830, #c9a84c);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            font-weight: 700;
            color: #060e1c;
            flex-shrink: 0;
        }

        .user-info .name {
            font-size: 13px;
            font-weight: 600;
            color: #ffffff;
        }

        .user-info .role {
            font-size: 10px;
            color: #c9a84c;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .sidebar-nav { padding: 12px 0; flex: 1; }

        .nav-section-label {
            padding: 12px 24px 4px;
            font-size: 9px;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: #2a3f5f;
        }

        body.theme-rose .nav-section-label { color: #8a5070; }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 24px;
            color: #4a6080;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.3s ease;
            border-left: 3px solid transparent;
        }

        body.theme-rose .sidebar-nav a { color: #8a5070; }

        .sidebar-nav a:hover {
            color: #c9a84c;
            background: rgba(201,168,76,0.05);
            border-left-color: #c9a84c;
        }

        .sidebar-nav a.active {
            color: #c9a84c;
            background: rgba(201,168,76,0.08);
            border-left-color: #c9a84c;
        }

        .nav-icon {
            width: 18px;
            text-align: center;
            font-style: normal;
        }

        .sidebar-nav .logout-link {
            color: rgba(231,76,60,0.6);
            margin-top: 8px;
            border-top: 1px solid rgba(201,168,76,0.1);
            padding-top: 14px;
        }

        .sidebar-nav .logout-link:hover {
            color: #e74c3c;
            background: rgba(231,76,60,0.05);
            border-left-color: #e74c3c;
        }

        .main-content {
            margin-left: 260px;
            flex: 1;
            padding: 40px;
            min-height: 100vh;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 36px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(201,168,76,0.1);
        }

        .topbar h1 {
            font-family: 'Playfair Display', serif;
            font-size: 26px;
            color: #ffffff;
            font-weight: 600;
        }

        .topbar h1 span { color: #c9a84c; }

        .theme-toggle {
            background: rgba(201,168,76,0.08);
            border: 1px solid rgba(201,168,76,0.3);
            color: #c9a84c;
            padding: 8px 20px;
            border-radius: 20px;
            cursor: pointer;
            font-size: 11px;
            font-family: 'Raleway', sans-serif;
            letter-spacing: 1px;
            text-transform: uppercase;
            transition: all 0.3s ease;
        }

        .theme-toggle:hover {
            background: #c9a84c;
            color: #060e1c;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px;
            padding: 28px 24px;
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        body.theme-rose .stat-card {
            background: linear-gradient(145deg, #2a0828, #1f0520);
            border-color: rgba(201,168,76,0.2);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.4), transparent);
        }

        .stat-card:hover {
            transform: translateY(-4px);
            border-color: rgba(201,168,76,0.35);
            box-shadow: 0 12px 35px rgba(0,0,0,0.4);
        }

        .stat-number {
            font-family: 'Playfair Display', serif;
            font-size: 44px;
            color: #c9a84c;
            font-weight: 700;
            line-height: 1;
            margin-bottom: 10px;
        }

        .stat-label {
            font-size: 10px;
            color: #2a3f5f;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        body.theme-rose .stat-label { color: #8a5070; }

        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 18px;
            color: #c9a84c;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid rgba(201,168,76,0.1);
        }

        .quick-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        .quick-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 14px;
            padding: 26px;
            text-decoration: none;
            transition: all 0.3s ease;
            display: block;
            position: relative;
            overflow: hidden;
        }

        body.theme-rose .quick-card {
            background: linear-gradient(145deg, #2a0828, #1f0520);
            border-color: rgba(201,168,76,0.2);
        }

        .quick-card::before {
            content: '';
            position: absolute;
            top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.3), transparent);
        }

        .quick-card:hover {
            border-color: rgba(201,168,76,0.4);
            transform: translateY(-3px);
            box-shadow: 0 10px 28px rgba(0,0,0,0.35);
        }

        .qline {
            width: 30px;
            height: 2px;
            background: linear-gradient(90deg, #a07830, #c9a84c);
            border-radius: 2px;
            margin-bottom: 14px;
        }

        .qtitle {
            font-size: 14px;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 6px;
        }

        .qdesc {
            font-size: 11px;
            color: #2a3f5f;
        }

        body.theme-rose .qdesc { color: #8a5070; }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-logo">
            <div class="emblem">E</div>
            <div class="brand">
                <h2>EduGear</h2>
                <p>Management System</p>
            </div>
        </div>

        <div class="sidebar-user">
            <div class="user-avatar"><%= user.getFullName().charAt(0) %></div>
            <div class="user-info">
                <div class="name"><%= user.getFullName() %></div>
                <div class="role">Administrator</div>
            </div>
        </div>

        <div class="sidebar-nav">
            <div class="nav-section-label">Main</div>
            <a href="admin-dashboard.jsp" class="active">
                <span class="nav-icon">&#9632;</span> Dashboard
            </a>

            <div class="nav-section-label">Management</div>
            <a href="manage-equipment.jsp">
                <span class="nav-icon">&#9670;</span> Equipment
            </a>
            <a href="manage-users.jsp">
                <span class="nav-icon">&#9670;</span> Users
            </a>
            <a href="manage-checkouts.jsp">
                <span class="nav-icon">&#9670;</span> Checkouts
            </a>
            <a href="manage-reservations.jsp">
                <span class="nav-icon">&#9670;</span> Reservations
            </a>
            <a href="manage-fines.jsp">
                <span class="nav-icon">&#9670;</span> Fines
            </a>

            <div class="nav-section-label">Other</div>
            <a href="about.jsp">
                <span class="nav-icon">&#9670;</span> About
            </a>
            <a href="contact.jsp">
                <span class="nav-icon">&#9670;</span> Contact
            </a>
            <a href="logout" class="logout-link">
                <span class="nav-icon">&#9658;</span> Logout
            </a>
        </div>
    </div>

    <div class="main-content">
        <div class="topbar">
            <h1>Admin <span>Dashboard</span></h1>
            <button class="theme-toggle" onclick="toggleTheme()">Rose Theme</button>
        </div>

        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number"><%= totalEquipment %></div>
                <div class="stat-label">Total Equipment</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= totalStudents %></div>
                <div class="stat-label">Total Students</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= totalBorrowed %></div>
                <div class="stat-label">Currently Borrowed</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= unpaidFines %></div>
                <div class="stat-label">Unpaid Fines</div>
            </div>
        </div>

        <h3 class="section-title">Quick Access</h3>
        <div class="quick-grid">
            <a href="manage-equipment.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">Manage Equipment</div>
                <div class="qdesc">Add, edit or remove equipment</div>
            </a>
            <a href="manage-users.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">Manage Users</div>
                <div class="qdesc">View, lock or delete student accounts</div>
            </a>
            <a href="manage-checkouts.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">View Checkouts</div>
                <div class="qdesc">Track all borrowed equipment</div>
            </a>
            <a href="manage-reservations.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">Reservations</div>
                <div class="qdesc">Approve or reject reservations</div>
            </a>
            <a href="manage-fines.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">Manage Fines</div>
                <div class="qdesc">Issue and track student fines</div>
            </a>
            <a href="contact.jsp" class="quick-card">
                <div class="qline"></div>
                <div class="qtitle">Contact</div>
                <div class="qdesc">Support and inquiries</div>
            </a>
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
    <script src="js/session-timeout.js"></script>
</body>
</html>