<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Quên mật khẩu</title>
</head>
<body style="font-family: Arial;">
    <h2>Quên mật khẩu</h2>

    <form action="ForgotPasswordServlet" method="post">
        <div>
            <label>Nhập email:</label>
            <input type="email" name="email">
        </div>
        <div>
            <label>Hoặc số điện thoại:</label>
            <input type="text" name="phone">
        </div>
        <div>
            <button type="submit">Tìm mật khẩu</button>
        </div>
    </form>

    <c:if test="${message != null}">
        <p style="color:red;">${message}</p>
    </c:if>
</body>
</html>
