<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Đăng nhập</title>
    <meta charset="UTF-8"/>
</head>
<body>
    <h2>Đăng nhập</h2>

    <!-- Hiển thị thông báo lỗi (nếu có) -->
    <c:if test="${alert != null}">
        <div style="color:red; font-weight:bold;">
            ${alert}
        </div>
    </c:if>

    <!-- Form đăng nhập -->
    <form action="login" method="post">
        <div>
            <label for="username">Tài khoản</label>
            <input type="text" id="username" name="username" required />
        </div>
        <br/>

        <div>
            <label for="password">Mật khẩu</label>
            <input type="password" id="password" name="password" required />
        </div>
        <br/>

        <div>
            <label>
                <input type="checkbox" name="remember" /> Ghi nhớ
            </label>
        </div>
        <br/>

        <button type="submit">Đăng nhập</button>
    </form>

    <!-- Link đăng ký -->
    <p>
        Chưa có tài khoản?
        <a href="${pageContext.request.contextPath}/register">Tạo tài khoản mới</a>
    </p>
</body>
</html>
