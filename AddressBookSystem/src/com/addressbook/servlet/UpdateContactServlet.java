package com.addressbook.servlet;

import com.addressbook.util.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/contact/update")
public class UpdateContactServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("contact/list");
            return;
        }

        int id = Integer.parseInt(idStr);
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
            String sql = "UPDATE contact SET name=?, phone=?, email=?, school=?, wechat=?, qq=?, birthday=?, address=?, remark=?, tags=? WHERE id=?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, school);
            ps.setString(5, wechat);
            ps.setString(6, qq);
            ps.setString(7, birthday);
            ps.setString(8, address);
            ps.setString(9, remark);
            ps.setString(10, tags);  // 新增
            ps.setInt(11, id);       // id 往后移一位
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            DBUtil.close(ps, conn);
        }

        response.sendRedirect(request.getContextPath() + "/contact/list");
    }
}