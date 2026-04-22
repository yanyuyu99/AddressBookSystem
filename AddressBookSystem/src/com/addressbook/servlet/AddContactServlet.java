package com.addressbook.servlet;

import com.addressbook.bean.User;
import com.addressbook.util.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.sql.Types;

@WebServlet("/contact/add")  // ← 必须写在类名上面！！！
public class AddContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 获取当前登录用户
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        int userId = user.getId();

        // 获取表单数据
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String school = request.getParameter("school");
        String wechat = request.getParameter("wechat");
        String qq = request.getParameter("qq");
        String birthday = request.getParameter("birthday");
        String address = request.getParameter("address");
        String remark = request.getParameter("remark");
        String tags = request.getParameter("tags");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = DBUtil.getConnection();
            String sql = "INSERT INTO contact (user_id, name, phone, email, school, wechat, qq, birthday, address, remark, tags) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.setString(2, name);
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, school);
            ps.setString(6, wechat);
            ps.setString(7, qq);
            // 处理生日：如果为空或空字符串，就设为 NULL
            if (birthday == null || birthday.trim().isEmpty()) {
                ps.setNull(8, java.sql.Types.DATE);
            } else {
                ps.setString(8, birthday);
            }

            ps.setString(9, address);
            ps.setString(10, remark);
            ps.setString(11, tags);

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (ps != null) try { ps.close(); } catch (SQLException e) { e.printStackTrace(); }
            if (conn != null) try { conn.close(); } catch (SQLException e) { e.printStackTrace(); }
        }

        response.sendRedirect(request.getContextPath() + "/contact/list");
    }
}

