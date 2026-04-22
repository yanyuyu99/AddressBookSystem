<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/29
  Time: 下午8:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.addressbook.bean.Contact" %>
<html>
<head>
    <title>添加联系人</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .add-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 20px 40px rgba(0,0,0,0.2); max-width: 800px; width: 100%; }
    </style>
</head>
<body>
<div class="add-card">
    <h2 class="text-center mb-4 title">添加新联系人</h2>

    <%
        // 从外部搜索带过来的联系人（如果有就预填，没有就是null）
        Contact c = (Contact) request.getAttribute("contact");

        // 预填变量（如果c为空就用""）
        String name = (c != null && c.getName() != null) ? c.getName() : "";
        String phone = (c != null && c.getPhone() != null) ? c.getPhone() : "";
        String email = (c != null && c.getEmail() != null) ? c.getEmail() : "";
        String school = (c != null && c.getSchool() != null) ? c.getSchool() : "";
        String wechat = (c != null && c.getWechat() != null) ? c.getWechat() : "";
        String qq = (c != null && c.getQq() != null) ? c.getQq() : "";
        String birthday = (c != null && c.getBirthday() != null) ? c.getBirthday() : "";
        String address = (c != null && c.getAddress() != null) ? c.getAddress() : "";
        String remark = (c != null && c.getRemark() != null) ? c.getRemark() : "";
        String tags = (c != null && c.getTags() != null) ? c.getTags() : "";
    %>

    <form action="<%=request.getContextPath()%>/contact/add" method="post">
        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">姓名 <span class="text-danger">*</span></label>
                <input type="text" name="name" class="form-control" value="<%= name %>" required>
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">电话 <span class="text-danger">*</span></label>
                <input type="text" name="phone" class="form-control" value="<%= phone %>" required>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">邮箱</label>
                <input type="email" name="email" class="form-control" value="<%= email %>">
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">学校</label>
                <input type="text" name="school" class="form-control" value="<%= school %>">
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">微信</label>
                <input type="text" name="wechat" class="form-control" value="<%= wechat %>">
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">QQ</label>
                <input type="text" name="qq" class="form-control" value="<%= qq %>">
            </div>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">生日</label>
                <input type="date" name="birthday" class="form-control" value="<%= birthday %>">
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">住址</label>
                <input type="text" name="address" class="form-control" value="<%= address %>">
            </div>
        </div>

        <div class="mb-3">

            <textarea name="remark" class="form-control" rows="3"><%= remark %></textarea>
        </div>
        <label class="form-label">备注</label>
        <div class="mb-3">
            <label class="form-label">标签（多个用逗号分隔，如：同学,朋友）</label>

            <input type="text" name="tags" class="form-control" value="<%= tags %>" placeholder="可选">
        </div>

        <div class="d-grid gap-2 d-md-flex justify-content-md-end">
            <a href="<%=request.getContextPath()%>/contact/list" class="btn btn-secondary me-md-2">取消</a>
            <button type="submit" class="btn btn-primary">保存联系人</button>
        </div>
    </form>
</div>
</body>
</html>