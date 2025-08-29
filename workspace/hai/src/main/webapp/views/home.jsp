<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="Lesson3.model.User" %>
<%
    User account = (User) session.getAttribute("account");
    // Nếu chưa đăng nhập thì quay về login
    if (account == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<html>
<head>
    <title>Trang chủ - Người dùng</title>
    <style>
        body { font-family: Arial, sans-serif; background:#fffaf0; margin:0; }
        header { background:#ff7f50; color:white; padding:15px; }
        nav { background:#ff9966; padding:10px; }
        nav a { color:white; margin-right:15px; text-decoration:none; }
        .container { padding:20px; }
        .card { background:white; padding:15px; border-radius:8px; box-shadow:0 2px 5px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
<header>
    <h1>Xin chào, <%=account.getFullName() != null ? account.getFullName() : account.getUserName()%> 👋</h1>
</header>

<nav>
    <a href="<%=request.getContextPath()%>/profile">Thông tin cá nhân</a>
    <a href="<%=request.getContextPath()%>/logout">Đăng xuất</a>
</nav>

<div class="container">
    <div class="card">
        <h2>Chào mừng bạn đến trang chủ</h2>
        <p>Email: <%=account.getEmail()%></p>
        <p>Số điện thoại: <%=account.getPhone()%></p>
    </div>

    <div class="card">
        <h3>Tính năng người dùng</h3>
        <ul>
            <li>Xem và chỉnh sửa hồ sơ cá nhân</li>
            <li>Sử dụng các dịch vụ dành cho user</li>
            <li>Hỗ trợ khách hàng</li>
        </ul>
    </div>
</div>
</body>
</html>
