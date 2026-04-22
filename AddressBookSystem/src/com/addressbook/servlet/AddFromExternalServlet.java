package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.dao.ContactDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/contact/addFromExternal")
public class AddFromExternalServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect("externalSearch");
            return;
        }

        int externalId = Integer.parseInt(idStr);

        ContactDao dao = new ContactDao();
        Contact external = dao.getExternalContactById(externalId);  // 我们新加这个方法

        if (external == null) {
            response.sendRedirect("externalSearch");
            return;
        }

        request.setAttribute("contact", external);  // 预填到添加页
        request.getRequestDispatcher("/jsp/contact_add.jsp").forward(request, response);
    }
}