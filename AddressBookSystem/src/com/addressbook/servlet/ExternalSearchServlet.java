package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.dao.ContactDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/contact/externalSearch")
public class ExternalSearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");

        ContactDao dao = new ContactDao();
        List<Contact> externalList = dao.searchExternalContacts(keyword);

        request.setAttribute("externalList", externalList);
        request.getRequestDispatcher("/jsp/external_search.jsp").forward(request, response);
    }
}