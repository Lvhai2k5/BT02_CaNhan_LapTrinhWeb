<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký</title>
    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .register-box {
            width: 400px;
            margin: 60px auto;
            padding: 30px;
            background: #fff;
            border-radius: 10px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        }
        .register-box h3 {
            text-align: center;
            margin-bottom: 25px;
            color: #555;
        }
        .form-control {
            height: 45px;
            border-radius: 5px;
        }
        .btn-register {
            background-color: #28a745;
            color: #fff;
            font-weight: 500;
            height: 45px;
            border-radius: 5px;
        }
        .btn-register:hover {
            background-color: #218838;
        }
        .extra-links {
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="register-box">
    <h3>Tạo tài khoản mới</h3>

    <!-- Thông báo nếu có -->
    <c:if test="${alert != null}">
        <div class="alert alert-danger text-center" role="alert">
            ${alert}
        </div>
    </c:if>

    <!-- Form đăng ký -->
    <form action="register" method="post">
        <!-- Tài khoản -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-user"></i></span>
            <input type="text" name="username" class="form-control" placeholder="Tên đăng nhập" required>
        </div>

        <!-- Email -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-envelope"></i></span>
            <input type="email" name="email" class="form-control" placeholder="Email" required>
        </div>

        <!-- Mật khẩu -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-lock"></i></span>
            <input type="password" name="password" class="form-control" placeholder="Mật khẩu" required>
        </div>

        <!-- Xác nhận mật khẩu -->
        <div class="input-group mb-3">
            <span class="input-group-text"><i class="fa fa-key"></i></span>
            <input type="password" name="confirmPassword" class="form-control" placeholder="Nhập lại mật khẩu" required>
        </div>

        <!-- Nút đăng ký -->
        <button type="submit" class="btn btn-register w-100">Đăng ký</button>
    </form>

    <!-- Link quay lại đăng nhập -->
    <p class="text-center mt-3 extra-links">
        Đã có tài khoản? <a href="login.jsp">Đăng nhập</a>
    </p>
</div>

</body>
</html>
