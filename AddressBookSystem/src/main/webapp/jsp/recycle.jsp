<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/30
  Time: 下午2:41
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.addressbook.bean.Contact" %>
<html>
<head>
    <title>回收站</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #434343 0%, #000000 100%); min-height: 100vh; color: white; }
        .container { margin-top: 50px; }
        .card { background: rgba(255,255,255,0.1); border: none; }
        .table { color: white; }
        .btn-restore { background: #28a745; }
        .btn-delete { background: #dc3545; }
    </style>
</head>
<body>
<div class="container">
    <div class="text-center mb-4">
        <h1 class="display-5">回收站</h1>
        <p>被删除的联系人会在这里停留，可恢复或彻底删除</p>
        <a href="<%=request.getContextPath()%>/contact/list" class="btn btn-light">返回联系人列表</a>
    </div>

    <div class="card">
        <div class="card-body">
            <table class="table table-hover">
                <thead>
                <tr>
                    <th>姓名</th>
                    <th>电话</th>
                    <th>邮箱</th>
                    <th>学校</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Contact> deletedContacts = (List<Contact>) request.getAttribute("deletedContacts");
                    if (deletedContacts != null && !deletedContacts.isEmpty()) {
                        for (Contact c : deletedContacts) {
                %>
                <tr>
                    <td><%= c.getName() %></td>
                    <td><%= c.getPhone() == null ? "" : c.getPhone() %></td>
                    <td><%= c.getEmail() == null ? "" : c.getEmail() %></td>
                    <td><%= c.getSchool() == null ? "" : c.getSchool() %></td>
                    <td>
                        <a href="<%=request.getContextPath()%>/contact/restore?id=<%= c.getId() %>" class="btn btn-success btn-sm btn-restore">恢复</a>
                        <a href="<%=request.getContextPath()%>/contact/permanentDelete?id=<%= c.getId() %>"
                           class="btn btn-danger btn-sm btn-delete"
                           onclick="return confirm('彻底删除【<%= c.getName() %>】吗？无法恢复！')">彻底删除</a>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="5" class="text-center py-4">回收站为空～</td>
                </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>