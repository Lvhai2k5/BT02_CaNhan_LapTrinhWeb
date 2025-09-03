package controller;

import dao.UserDao;
import dao.UserDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDaoImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");

        String email = userDao.getEmailByToken(token);
        if (email != null) {
            userDao.updatePassword(email, newPassword);
            userDao.deleteToken(token);
            request.setAttribute("message", "Đặt lại mật khẩu thành công!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("message", "Link đặt lại mật khẩu không hợp lệ hoặc đã hết hạn!");
            request.getRequestDispatcher("resetPassword.jsp").forward(request, response);
        }
    }
}
