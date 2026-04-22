<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/30
  Time: 下午3:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.addressbook.bean.Contact" %>
<html>
<head>
    <title>外部联系人搜索</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .search-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 20px 40px rgba(0,0,0,0.2); max-width: 800px; width: 100%; }
        .btn-add { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); border: none; color: #333; font-weight: bold; }
    </style>
</head>
<body>
<div class="search-card">
    <h2 class="text-center mb-4">搜索外部联系人</h2>
    <form action="<%=request.getContextPath()%>/contact/externalSearch" method="get" class="mb-4">
        <div class="input-group">
            <input type="text" name="keyword" class="form-control" placeholder="搜索姓名、电话、学校、邮箱...">
            <button type="submit" class="btn btn-primary">搜索</button>
        </div>
    </form>

    <%
        List<Contact> externalList = (List<Contact>) request.getAttribute("externalList");
        if (externalList != null && !externalList.isEmpty()) {
    %>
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
            for (Contact c : externalList) {
        %>
        <tr>
            <td><%= c.getName() %></td>
            <td><%= c.getPhone() == null ? "" : c.getPhone() %></td>
            <td><%= c.getEmail() == null ? "" : c.getEmail() %></td>
            <td><%= c.getSchool() == null ? "" : c.getSchool() %></td>
            <td>
                <a href="<%=request.getContextPath()%>/contact/addFromExternal?id=<%= c.getId() %>" class="btn btn-sm btn-add">添加到我的（编辑）</a>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <%
    } else if (request.getParameter("keyword") != null) {
    %>
    <p class="text-center text-muted">未找到匹配的外部联系人～</p>
    <%
        }
    %>
    <div class="text-center mt-3">
        <a href="<%=request.getContextPath()%>/contact/list" class="btn btn-secondary">返回我的通讯录</a>
    </div>
</div>
</body>
</html>