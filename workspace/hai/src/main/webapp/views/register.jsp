<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Đăng ký</title>
    <meta charset="UTF-8"/>
</head>
<body>
    <h2>Tạo tài khoản mới</h2>

    <!-- Hiển thị thông báo nếu có -->
    <c:if test="${alert != null}">
        <div style="color:red; font-weight:bold;">
            ${alert}
        </div>
    </c:if>

    <!-- Form đăng ký -->
    <form action="register" method="post">
        <div>
            <label for="username">Tài khoản</label>
            <input type="text" id="username" name="username" required />
        </div>
        <br/>

        <div>
            <label for="password">Mật khẩu</label>
            <input type="password" id="password" name="password" required minlength="6"/>
        </div>
        <br/>

        <div>
            <label for="email">Email</label>
            <input type="email" id="email" name="email" required />
        </div>
        <br/>

        <div>
            <label for="fullname">Họ tên</label>
            <input type="text" id="fullname" name="fullname" required />
        </div>
        <br/>

        <div>
            <label for="phone">Điện thoại</label>
            <input type="tel" id="phone" name="phone" pattern="[0-9]{10,11}" required />
        </div>
        <br/>

        <button type="submit">Đăng ký</button>
    </form>

    <!-- Link quay lại đăng nhập -->
    <p>
        Đã có tài khoản? 
        <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
    </p>
</body>
</html>
