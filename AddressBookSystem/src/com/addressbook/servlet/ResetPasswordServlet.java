package com.addressbook.servlet;

import com.addressbook.util.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.security.MessageDigest;
import java.sql.*;

@WebServlet("/resetPassword")
public class ResetPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "两次密码不一致");
            request.setAttribute("username", username);
            request.getRequestDispatcher("/jsp/forgot_password.jsp").forward(request, response);
            return;
        }

        String md5Password = md5(newPassword);

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "UPDATE user SET password = ? WHERE username = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, md5Password);
            ps.setString(2, username);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                // 修改密码成功的代码（你的原代码保持）

// 然后加这句：跳转到登录页，并提示成功
                request.setAttribute("message", "密码重设成功！请重新登录～");
                request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
                return;  // 记得加 return 防止继续执行
            } else {
                request.setAttribute("error", "重设失败");
                request.getRequestDispatcher("/jsp/forgot_password.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "系统错误");
            request.getRequestDispatcher("/jsp/forgot_password.jsp").forward(request, response);
        } finally {
            DBUtil.close(ps, conn);
        }
    }

    private String md5(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] bytes = md.digest(input.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : bytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            return null;
        }
    }
}