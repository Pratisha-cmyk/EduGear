<%@ page import="java.util.List" %>
<%@ page import="com.edugear.dao.ReservationDAO" %>
<%@ page import="com.edugear.dao.EquipmentDAO" %>
<%@ page import="com.edugear.model.Reservation" %>
<%@ page import="com.edugear.model.Equipment" %>
<%@ page import="com.edugear.model.User" %>
<%
User user = (User) session.getAttribute("loggedUser");
if (user == null || !"student".equals(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}
ReservationDAO reservationDAO = new ReservationDAO();
EquipmentDAO equipmentDAO = new EquipmentDAO();
List<Reservation> reservations = reservationDAO.getReservationsByUser(user.getUserId());
List<Equipment> equipmentList = equipmentDAO.getAllEquipment();
String success = request.getParameter("success");
String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduGear - My Reservations</title>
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

        .topbar-actions { display: flex; gap: 10px; align-items: center; }

        .theme-toggle {
            background: rgba(201,168,76,0.08); border: 1px solid rgba(201,168,76,0.3);
            color: #c9a84c; padding: 7px 16px; border-radius: 20px; cursor: pointer;
            font-size: 11px; font-family: 'Raleway', sans-serif; letter-spacing: 1px;
            text-transform: uppercase; transition: all 0.3s ease;
        }

        .theme-toggle:hover { background: #c9a84c; color: #060e1c; }

        .btn-add {
            background: linear-gradient(135deg, #a07830, #c9a84c);
            border: none; color: #060e1c; padding: 8px 20px; border-radius: 8px;
            cursor: pointer; font-size: 12px; font-family: 'Raleway', sans-serif;
            font-weight: 700; letter-spacing: 1px; text-transform: uppercase;
            transition: all 0.3s ease;
        }

        .btn-add:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(201,168,76,0.3); }

        .alert { padding: 11px 18px; border-radius: 8px; font-size: 13px; }
        .alert-success { background: rgba(46,204,113,0.1); border: 1px solid rgba(46,204,113,0.3); color: #2ecc71; }
        .alert-error { background: rgba(231,76,60,0.1); border: 1px solid rgba(231,76,60,0.3); color: #e74c3c; }

        .add-form-panel {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.2);
            border-radius: 12px; overflow: hidden; max-height: 0;
            transition: max-height 0.4s ease;
        }

        body.theme-rose .add-form-panel { background: linear-gradient(145deg, #2a0828, #1f0520); }
        .add-form-panel.open { max-height: 120px; }
        .add-form-inner { padding: 20px 24px; }

        .form-row { display: flex; gap: 12px; align-items: flex-end; }
        .form-group { flex: 1; }

        .form-group label {
            display: block; font-size: 9px; font-weight: 600; color: #c9a84c;
            letter-spacing: 2px; text-transform: uppercase; margin-bottom: 6px;
        }

        .form-group select {
            width: 100%; padding: 10px 14px;
            background: rgba(255,255,255,0.03) !important;
            border: 1px solid rgba(201,168,76,0.2); border-radius: 8px;
            color: #ffffff !important; font-family: 'Raleway', sans-serif; font-size: 12px;
            outline: none; transition: border-color 0.3s;
            -webkit-text-fill-color: #ffffff !important;
            box-shadow: 0 0 0px 1000px #091529 inset !important;
        }

        body.theme-rose .form-group select { box-shadow: 0 0 0px 1000px #1f0520 inset !important; }
        .form-group select:focus { border-color: #c9a84c; }
        .form-group select option { background: #091529; }

        .btn-submit {
            padding: 10px 20px; background: linear-gradient(135deg, #a07830, #c9a84c);
            border: none; border-radius: 8px; color: #060e1c; font-family: 'Raleway', sans-serif;
            font-size: 11px; font-weight: 700; letter-spacing: 1px; text-transform: uppercase;
            cursor: pointer; white-space: nowrap; flex-shrink: 0;
        }

        .table-card {
            background: linear-gradient(145deg, #0d1f3c, #091529);
            border: 1px solid rgba(201,168,76,0.15);
            border-radius: 16px; overflow: hidden; flex: 1;
        }

        body.theme-rose .table-card { background: linear-gradient(145deg, #2a0828, #1f0520); border-color: rgba(201,168,76,0.2); }

        .table-wrapper { overflow-x: auto; }
        .data-table { width: 100%; border-collapse: collapse; font-size: 12px; }

        .data-table th {
            background: rgba(201,168,76,0.08); color: #c9a84c;
            padding: 12px 14px; text-align: left; font-size: 10px;
            font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase;
            border-bottom: 1px solid rgba(201,168,76,0.1); white-space: nowrap;
        }

        .data-table td { padding: 11px 14px; border-bottom: 1px solid rgba(201,168,76,0.05); color: #a8b8d0; vertical-align: middle; }
        body.theme-rose .data-table td { color: #e8c0d8; }
        .data-table tr:hover td { background: rgba(201,168,76,0.04); color: #ffffff; }
        .data-table tr.row-pending td { background: rgba(243,156,18,0.04); }
        .data-table tr.row-approved td { background: rgba(46,204,113,0.04); }
        .data-table tr.row-rejected td { background: rgba(231,76,60,0.04); }

        .status-badge {
            display: inline-block; padding: 2px 8px; border-radius: 20px;
            font-size: 9px; font-weight: 600; letter-spacing: 1px; text-transform: uppercase;
        }

        .badge-pending { background: rgba(243,156,18,0.15); color: #f39c12; border: 1px solid #f39c12; }
        .badge-approved { background: rgba(46,204,113,0.15); color: #2ecc71; border: 1px solid #2ecc71; }
        .badge-rejected { background: rgba(231,76,60,0.15); color: #e74c3c; border: 1px solid #e74c3c; }
        .badge-cancelled { background: rgba(108,117,125,0.15); color: #6c757d; border: 1px solid #6c757d; }

        .btn-cancel {
            padding: 5px 12px; border-radius: 5px; font-size: 10px; font-weight: 600;
            cursor: pointer; border: 1px solid rgba(231,76,60,0.3);
            font-family: 'Raleway', sans-serif; transition: all 0.2s ease;
            background: transparent; color: #e74c3c; white-space: nowrap;
        }

        .btn-cancel:hover { background: #e74c3c; color: #ffffff; }

        .empty-state { text-align: center; padding: 60px 20px; color: #2a3f5f; }
        .empty-state p { font-size: 14px; }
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
            <a href="my-reservations.jsp" class="active"><span class="nav-icon">&#9670;</span> My Reservations</a>
            <a href="my-fines.jsp"><span class="nav-icon">&#9670;</span> My Fines</a>
            <div class="nav-section-label">Account</div>
            <a href="edit-profile.jsp"><span class="nav-icon">&#9670;</span> Edit Profile</a>
            <a href="about.jsp"><span class="nav-icon">&#9670;</span> About</a>
            <a href="contact.jsp"><span class="nav-icon">&#9670;</span> Contact</a>
            <a href="logout" class="logout-link"><span class="nav-icon">&#9658;</span> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <div class="topbar">
            <h1>My <span>Reservations</span></h1>
            <div class="topbar-actions">
                <button class="btn-add" onclick="toggleForm()">+ New Reservation</button>
                <button class="theme-toggle" onclick="toggleTheme()">Rose Theme</button>
            </div>
        </div>

        <% if (success != null) { %>
            <div class="alert alert-success" id="msg"><%= success %></div>
        <% } %>
        <% if (error != null) { %>
            <div class="alert alert-error" id="msg"><%= error %></div>
        <% } %>

        <div class="add-form-panel" id="addForm">
            <div class="add-form-inner">
                <form action="ReservationServlet" method="post">
                    <input type="hidden" name="action" value="reserve" />
                    <div class="form-row">
                        <div class="form-group">
                            <label>Select Equipment</label>
                            <select name="equipmentId">
                                <% for (Equipment e : equipmentList) { %>
                                <option value="<%= e.getEquipmentId() %>">
                                    <%= e.getName() %> - <%= e.getStatus() %>
                                </option>
                                <% } %>
                            </select>
                        </div>
                        <div style="display:flex; align-items:flex-end;">
                            <button type="submit" class="btn-submit">Reserve</button>
                        </div>
                    </div>
                </form>
            </div>
        </div>

        <div class="table-card">
            <div class="table-wrapper">
                <% if (reservations.isEmpty()) { %>
                <div class="empty-state"><p>You have no reservations yet.</p></div>
                <% } else { %>
                <table class="data-table">
                    <tr>
                        <th>Equipment</th>
                        <th>Reservation Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                    <% for (Reservation r : reservations) { %>
                    <tr class="row-<%= r.getStatus() %>">
                        <td><%= r.getEquipmentName() %></td>
                        <td><%= r.getReservationDate() %></td>
                        <td>
                            <span class="status-badge badge-<%= r.getStatus() %>">
                                <%= r.getStatus() %>
                            </span>
                        </td>
                        <td>
                            <% if ("pending".equals(r.getStatus())) { %>
                            <form action="ReservationServlet" method="post">
                                <input type="hidden" name="action" value="cancel" />
                                <input type="hidden" name="reservationId" value="<%= r.getReservationId() %>" />
                                <button type="submit" class="btn-cancel"
                                    onclick="return confirm('Cancel this reservation?')">Cancel</button>
                            </form>
                            <% } else { %>
                                -
                            <% } %>
                        </td>
                    </tr>
                    <% } %>
                </table>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        function toggleForm() {
            var panel = document.getElementById("addForm");
            panel.classList.toggle("open");
        }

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