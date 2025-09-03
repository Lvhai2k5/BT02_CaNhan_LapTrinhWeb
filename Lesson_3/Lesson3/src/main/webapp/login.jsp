<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>
    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .login-box {
            width: 380px;
            margin: 60px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        }
        .login-box h3 {
            text-align: center;
            margin-bottom: 25px;
            color: #555;
        }
        .form-control {
            height: 45px;
            border-radius: 5px;
        }
        .btn-login {
            background-color: #0099FF;
            color: #fff;
            font-weight: 500;
            height: 45px;
            border-radius: 5px;
        }
        .btn-login:hover {
            background-color: #007acc;
        }
        .extra-links {
            font-size: 14px;
        }
        .extra-links a {
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="login-box">
    <h3>Đăng nhập hệ thống</h3>

    <!-- Thông báo nếu có -->
    <c:if test="${alert != null}">
        <div class="alert alert-danger text-center" role="alert">
            ${alert}
        </div>
    </c:if>

    <!-- Form đăng nhập -->
    <form action="login" method="post">
        <!-- Username -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-user"></i></span>
            <input type="text" name="username" class="form-control" placeholder="Tài khoản" required>
        </div>

        <!-- Password -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-lock"></i></span>
            <input type="password" name="password" class="form-control" placeholder="Mật khẩu" required>
        </div>

        <!-- Nhớ tôi + Quên mật khẩu -->
        <div class="d-flex justify-content-between align-items-center mb-3 extra-links">
            <div>
                <input type="checkbox" name="remember"> Ghi nhớ
            </div>
            <div>
                <a href="forgotPassword.jsp">Quên mật khẩu?</a>
            </div>
        </div>

        <!-- Nút đăng nhập -->
        <button type="submit" class="btn btn-login w-100">Đăng nhập</button>
    </form>

    <!-- Link đăng ký -->
    <p class="text-center mt-3 extra-links">
        Nếu bạn chưa có tài khoản trên hệ thống, thì hãy <a href="register.jsp">Đăng ký</a>
    </p>
    
</div>

</body>
</html>
