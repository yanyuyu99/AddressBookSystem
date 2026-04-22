package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.dao.ContactDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/contact/edit")
public class EditContactServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/contact/list");
            return;
        }

        int id = Integer.parseInt(idStr);
        System.out.println("EditContactServlet 被访问了！！！ ID = " + id);

        ContactDao dao = new ContactDao();
        Contact contact = dao.getContactById(id);

        if (contact == null) {
            response.sendRedirect(request.getContextPath() + "/contact/list");
            return;
        }

        request.setAttribute("contact", contact);
        request.getRequestDispatcher("/jsp/contact_edit.jsp").forward(request, response);
    }
}