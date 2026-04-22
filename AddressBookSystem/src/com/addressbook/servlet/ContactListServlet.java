package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.bean.Remind;
import com.addressbook.bean.User;
import com.addressbook.dao.ContactDao;

import com.addressbook.dao.RemindDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/contact/list")
public class ContactListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String keyword = request.getParameter("keyword");
        String tag = request.getParameter("tag");

        ContactDao contactDao = new ContactDao();
        List<Contact> contacts;
        if (tag != null && !tag.trim().isEmpty()) {
            contacts = contactDao.getContactsByTag(user.getId(), tag);
        } else if (keyword != null && !keyword.trim().isEmpty()) {
            contacts = contactDao.searchContacts(user.getId(), keyword);
        } else {
            contacts = contactDao.getContactsByUserId(user.getId());
        }

        // ←←←←← 保留原来的生日提醒！！！
        List<Contact> birthdayList = contactDao.getUpcomingBirthdays(user.getId(), 7);
        request.setAttribute("birthdayList", birthdayList);

        // ←←←←← 加上新的自定义提醒！！！
        RemindDao remindDao = new RemindDao();
        List<Remind> reminderList = remindDao.getUpcomingReminders(user.getId(), 7);
        request.setAttribute("reminderList", reminderList);

        // 设置联系人列表
        request.setAttribute("contacts", contacts);

        // 最后 forward
        request.getRequestDispatcher("/jsp/index.jsp").forward(request, response);
    }
    }