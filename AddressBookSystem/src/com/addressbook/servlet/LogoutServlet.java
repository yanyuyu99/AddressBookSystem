package com.addressbook.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 清空Session
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 跳转回登录页（用最保险的路径）
        response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    }

    // 支持POST方式（以防万一）
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}