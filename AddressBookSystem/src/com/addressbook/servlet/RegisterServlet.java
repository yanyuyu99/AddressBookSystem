package com.addressbook.servlet;

import com.addressbook.bean.User;
import com.addressbook.util.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.security.MessageDigest;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = md5(request.getParameter("password"));
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String school = request.getParameter("school");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = DBUtil.getConnection();

            // 查重：用户名是否已存在
            String checkSql = "SELECT id FROM user WHERE username = ?";
            ps = conn.prepareStatement(checkSql);
            ps.setString(1, username);
            rs = ps.executeQuery();
            if (rs.next()) {
                request.setAttribute("msg", "用户名已存在！请换一个～");
                request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
                return;
            }

            // 插入新用户
            String insertSql = "INSERT INTO user (username, password, phone, email, school) VALUES (?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(insertSql);
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, school);

            int row = ps.executeUpdate();
            if (row > 0) {
                // 注册成功，自动登录
                User user = new User();
                user.setId(getUserIdByUsername(conn, username));  // 获取新用户ID
                user.setUsername(username);

                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                request.setAttribute("success", "true");
                request.setAttribute("msg", "注册成功！欢迎 " + username + " ～");
                response.sendRedirect(request.getContextPath() + "/contact/list");
            } else {
                request.setAttribute("msg", "注册失败，请重试");
                request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("msg", "数据库错误：" + e.getMessage());
            request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }

    // 辅助方法：根据用户名获取ID
    private int getUserIdByUsername(Connection conn, String username) throws SQLException {
        String sql = "SELECT id FROM user WHERE username = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        }
        return -1;
    }

    // MD5加密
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