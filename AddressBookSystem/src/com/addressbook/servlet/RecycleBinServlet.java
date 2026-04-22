package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.bean.User;
import com.addressbook.dao.ContactDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/contact/recycle")
public class RecycleBinServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        ContactDao dao = new ContactDao();
        List<Contact> deletedContacts = dao.getDeletedContactsByUserId(user.getId());

        request.setAttribute("deletedContacts", deletedContacts);
        request.getRequestDispatcher("/jsp/recycle.jsp").forward(request, response);
    }
}