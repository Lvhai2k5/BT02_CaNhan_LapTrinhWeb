<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="Lesson3.model.User" %>
<%
    User account = (User) session.getAttribute("account");
    // Nếu chưa đăng nhập hoặc không phải Manager thì quay về login
    if (account == null || account.getRoleid() != 2) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<html>
<head>
    <title>Trang quản lý - Manager</title>
    <style>
        body { font-family: Arial, sans-serif; background: #eef5ff; margin:0; }
        header { background:#2c3e50; color:white; padding:15px; }
        nav { background:#34495e; padding:10px; }
        nav a { color:white; margin-right:15px; text-decoration:none; }
        .container { padding:20px; }
        .card { background:white; padding:15px; border-radius:8px; box-shadow:0 2px 5px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
<header>
    <h1>Trang Quản Lý (Manager)</h1>
</header>

<nav>
    <a href="<%=request.getContextPath()%>/manager/reports">Xem báo cáo</a>
    <a href="<%=request.getContextPath()%>/logout">Đăng xuất</a>
</nav>

<div class="container">
    <div class="card">
        <h2>Xin chào, <%=account.getFullName() != null ? account.getFullName() : account.getUserName()%> 👋</h2>
        <p>Email: <%=account.getEmail()%></p>
        <p>Vai trò: Manager</p>
    </div>

    <div class="card">
        <h3>Chức năng quản lý</h3>
        <ul>
            <li>Theo dõi báo cáo doanh thu</li>
            <li>Quản lý dự án / phòng ban</li>
            <li>Hỗ trợ quản trị viên</li>
        </ul>
    </div>
</div>
</body>
</html>
