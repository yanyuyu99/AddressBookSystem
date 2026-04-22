package com.addressbook.servlet;

import com.addressbook.util.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String phone = request.getParameter("phone");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "SELECT * FROM user WHERE username = ? AND phone = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, phone);
            rs = ps.executeQuery();

            if (rs.next()) {
                // 验证通过，允许重设
                request.setAttribute("allowReset", true);
                request.setAttribute("username", username);
                request.setAttribute("msg", "验证通过，请设置新密码");
            } else {
                request.setAttribute("error", "用户名或电话号码不匹配");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "系统错误");
        } finally {
            DBUtil.close(rs, ps, conn);
        }

        request.getRequestDispatcher("/jsp/forgot_password.jsp").forward(request, response);
    }
}