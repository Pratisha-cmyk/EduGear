<%@ page import="com.edugear.dao.EquipmentDAO" %>
<%@ page import="com.edugear.model.Equipment" %>
<%@ page import="com.edugear.model.User" %>
<%
User user = (User) session.getAttribute("loggedUser");
if (user == null || !"admin".equals(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}
String idParam = request.getParameter("id");
if (idParam == null) {
    response.sendRedirect("manage-equipment.jsp");
    return;
}
EquipmentDAO dao = new EquipmentDAO();
Equipment e = dao.getEquipmentById(Integer.parseInt(idParam));
if (e == null) {
    response.sendRedirect("manage-equipment.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - Edit Equipment</title>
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

        .sidebar-nav a {
            display: flex; align-items: center; gap: 10px; padding: 10px 24px;
            color: #4a6080; text-decoration: none; font-size: 13px; font-weight: 500;
            transition: all 0.3s ease; border-left: 3px solid transparent;
        }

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

        .form-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px; padding: 32px;
            max-width: 600px;
            position: relative; overflow: hidden;
        }

        .form-card::before {
            content: '';
            position: absolute; top: 0; left: 10%;
            width: 80%; height: 1px;
            background: linear-gradient(90deg, transparent, rgba(201,168,76,0.3), transparent);
        }

        .form-group { margin-bottom: 18px; }

        .form-group label {
            display: block; font-size: 9px; font-weight: 600; color: #c9a84c;
            letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px;
        }

        .form-group input,
        .form-group select {
            width: 100%; padding: 12px 16px;
            background: rgba(255,255,255,0.05) !important;
            border: 1px solid rgba(201,168,76,0.2); border-radius: 8px;
            color: #ffffff !important; font-family: 'Raleway', sans-serif; font-size: 13px;
            outline: none; transition: border-color 0.3s;
            -webkit-text-fill-color: #ffffff !important;
            box-shadow: 0 0 0px 1000px #0d1f3c inset !important;
        }

        .form-group input:focus,
        .form-group select:focus { border-color: #c9a84c; }

        .form-group select option { background: #091529; color: #ffffff; }

        .form-row { display: flex; gap: 16px; }
        .form-row .form-group { flex: 1; }

        .btn-save {
            width: 100%; padding: 13px;
            background: linear-gradient(135deg, #a07830, #c9a84c);
            border: none; border-radius: 8px; color: #060e1c;
            font-family: 'Raleway', sans-serif; font-size: 12px; font-weight: 700;
            letter-spacing: 2px; text-transform: uppercase; cursor: pointer;
            transition: all 0.3s ease; margin-top: 8px;
        }

        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(201,168,76,0.3); }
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
                <div class="role">Administrator</div>
            </div>
        </div>
        <div class="sidebar-nav">
            <div class="nav-section-label">Main</div>
            <a href="admin-dashboard.jsp"><span class="nav-icon">&#9632;</span> Dashboard</a>
            <div class="nav-section-label">Management</div>
            <a href="manage-equipment.jsp" class="active"><span class="nav-icon">&#9670;</span> Equipment</a>
            <a href="manage-users.jsp"><span class="nav-icon">&#9670;</span> Users</a>
            <a href="manage-checkouts.jsp"><span class="nav-icon">&#9670;</span> Checkouts</a>
            <a href="manage-reservations.jsp"><span class="nav-icon">&#9670;</span> Reservations</a>
            <a href="manage-fines.jsp"><span class="nav-icon">&#9670;</span> Fines</a>
            <div class="nav-section-label">Other</div>
            <a href="about.jsp"><span class="nav-icon">&#9670;</span> About</a>
            <a href="contact.jsp"><span class="nav-icon">&#9670;</span> Contact</a>
            <a href="logout" class="logout-link"><span class="nav-icon">&#9658;</span> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <div class="topbar">
            <h1>Edit <span>Equipment</span></h1>
            <button class="theme-toggle" onclick="toggleTheme()">Rose Theme</button>
        </div>

        <div class="form-card">
            <form action="EquipmentServlet" method="post">
                <input type="hidden" name="action" value="update" />
                <input type="hidden" name="equipmentId" value="<%= e.getEquipmentId() %>" />

                <div class="form-row">
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" name="name" value="<%= e.getName() %>" required />
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <input type="text" name="category" value="<%= e.getCategory() %>" required />
                    </div>
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <input type="text" name="description" value="<%= e.getDescription() %>" />
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Serial Number</label>
                        <input type="text" name="serialNumber" value="<%= e.getSerialNumber() %>" required />
                    </div>
                    <div class="form-group">
                        <label>Status</label>
                        <select name="status">
                            <option value="available" <%= "available".equals(e.getStatus()) ? "selected" : "" %>>Available</option>
                            <option value="borrowed" <%= "borrowed".equals(e.getStatus()) ? "selected" : "" %>>Borrowed</option>
                            <option value="maintenance" <%= "maintenance".equals(e.getStatus()) ? "selected" : "" %>>Maintenance</option>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-save">Save Changes</button>
            </form>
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