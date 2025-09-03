package controller;

import java.io.IOException;

import dao.UserDao;
import dao.UserDaoImpl;
import model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDaoImpl();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String phone = req.getParameter("phone");

        User user = null;
        if (email != null && !email.isEmpty()) {
            user = userDao.findByEmail(email);
        } else if (phone != null && !phone.isEmpty()) {
            user = userDao.findByPhone(phone);
        }

        if (user != null) {
            req.setAttribute("message", "Mật khẩu của bạn là: " + user.getPassWord());
        } else {
            req.setAttribute("message", "Không tìm thấy tài khoản với thông tin đã nhập!");
        }

        req.getRequestDispatcher("forgotPassword.jsp").forward(req, resp);
    }
}
