<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="Lesson3.model.User" %>
<%
    // Lấy thông tin user từ session
    User account = (User) session.getAttribute("account");

    // Nếu chưa đăng nhập hoặc không phải admin thì quay về login
    if (account == null || account.getRoleid() != 1) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<html>
<head>
    <title>Trang quản trị - Admin</title>
    <!-- Font Awesome để có icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(120deg, #4facfe, #00f2fe);
            margin: 0;
            padding: 0;
        }
        header {
            background: #2c3e50;
            color: #fff;
            padding: 20px;
            text-align: center;
        }
        header h1 {
            margin: 0;
            font-size: 28px;
        }
        nav {
            background: #34495e;
            padding: 12px;
            text-align: center;
        }
        nav a {
            color: #ecf0f1;
            margin: 0 15px;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }
        nav a:hover {
            color: #f39c12;
        }
        .container {
            padding: 30px;
        }
        .card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 5px 10px rgba(0,0,0,0.2);
            margin-bottom: 25px;
            transition: 0.3s;
        }
        .card:hover {
            transform: scale(1.02);
        }
        .card h2, .card h3 {
            margin-top: 0;
            color: #2c3e50;
        }
        ul {
            list-style: none;
            padding: 0;
        }
        ul li {
            padding: 8px 0;
            font-size: 15px;
        }
        ul li::before {
            content: "✔ ";
            color: #27ae60;
            font-weight: bold;
        }
        .welcome {
            font-size: 18px;
            margin-bottom: 15px;
        }
        .logout-btn {
            background: #e74c3c;
            color: #fff;
            padding: 8px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
        }
        .logout-btn:hover {
            background: #c0392b;
        }
    </style>
</head>
<body>
<header>
    <h1><i class="fa-solid fa-user-shield"></i> Trang Quản Trị - ADMIN</h1>
</header>

<nav>
    <a href="<%=request.getContextPath()%>/admin/users"><i class="fa-solid fa-users"></i> Quản lý người dùng</a>
    <a href="<%=request.getContextPath()%>/admin/reports"><i class="fa-solid fa-chart-line"></i> Báo cáo</a>
    <a class="logout-btn" href="<%=request.getContextPath()%>/logout"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
</nav>

<div class="container">
    <div class="card">
        <h2>Xin chào, <%=account.getFullName() != null ? account.getFullName() : account.getUserName()%> 👋</h2>
        <div class="welcome">
            <p><i class="fa-solid fa-envelope"></i> Email: <b><%=account.getEmail()%></b></p>
            <p><i class="fa-solid fa-phone"></i> SĐT: <b><%=account.getPhone()%></b></p>
            <p><i class="fa-solid fa-calendar"></i> Ngày tạo: <b><%=account.getCreatedDate()%></b></p>
        </div>
    </div>

    <div class="card">
        <h3><i class="fa-solid fa-gears"></i> Chức năng quản trị</h3>
        <ul>
            <li>Xem danh sách người dùng</li>
            <li>Thêm / Sửa / Xóa user</li>
            <li>Quản lý vai trò & phân quyền</li>
            <li>Xem báo cáo hệ thống</li>
            <li>Cài đặt bảo mật</li>
        </ul>
    </div>
</div>
</body>
</html>
