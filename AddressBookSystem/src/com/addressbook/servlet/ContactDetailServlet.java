package com.addressbook.servlet;

import com.addressbook.bean.Contact;
import com.addressbook.dao.ContactDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/contact/detail")
public class ContactDetailServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 检查是否登录
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        // 获取联系人id
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/contact/list");
            return;
        }

        int id = Integer.parseInt(idStr);

        // 查询联系人信息
        ContactDao dao = new ContactDao();
        Contact contact = dao.getContactById(id);

        if (contact == null) {
            request.setAttribute("error", "联系人不存在或已被删除！");
            request.getRequestDispatcher("/contact/list").forward(request, response);
            return;
        }

        // 把数据传给JSP页面
        request.setAttribute("contact", contact);

        // 转发到详情页面
        request.getRequestDispatcher("/jsp/contact_detail.jsp").forward(request, response);
    }
}