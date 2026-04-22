<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.addressbook.bean.Contact" %>
<%@ page import="com.addressbook.dao.ContactDao" %>
<html>
<head>
    <title>编辑联系人</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .edit-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 20px 40px rgba(0,0,0,0.2); max-width: 600px; width: 100%; }
        .btn-save { background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 100%); border: none; color: #333; font-weight: bold; }
    </style>
</head>
<body>
<div class="edit-card">
    <h2 class="text-center mb-4">编辑联系人</h2>
    <%
        String idStr = request.getParameter("id");
        if (idStr == null) {
            out.print("<p class='text-danger text-center'>无效ID</p>");
            return;
        }
        int id = Integer.parseInt(idStr);
        ContactDao dao = new ContactDao();
        Contact c = dao.getContactById(id);
        if (c == null) {
            out.print("<p class='text-danger text-center'>联系人不存在</p>");
            return;
        }
    %>
    <form action="<%=request.getContextPath()%>/contact/update" method="post">
        <input type="hidden" name="id" value="<%= c.getId() %>">
        <div class="row">
            <div class="col-md-6 mb-3">
                <label>姓名 <span class="text-danger">*</span></label>
                <input type="text" name="name" class="form-control" value="<%= c.getName() %>" required>
            </div>
            <div class="col-md-6 mb-3">
                <label>电话 <span class="text-danger">*</span></label>
                <input type="text" name="phone" class="form-control" value="<%= c.getPhone() == null ? "" : c.getPhone() %>" required>
            </div>
        </div>
        <div class="row">
            <div class="col-md-6 mb-3">
                <label>邮箱</label>
                <input type="email" name="email" class="form-control" value="<%= c.getEmail() == null ? "" : c.getEmail() %>">
            </div>
            <div class="col-md-6 mb-3">
                <label>学校</label>
                <input type="text" name="school" class="form-control" value="<%= c.getSchool() == null ? "" : c.getSchool() %>">
            </div>
        </div>
        <div class="row">
            <div class="col-md-6 mb-3">
                <label>微信</label>
                <input type="text" name="wechat" class="form-control" value="<%= c.getWechat() == null ? "" : c.getWechat() %>">
            </div>
            <div class="col-md-6 mb-3">
                <label>QQ</label>
                <input type="text" name="qq" class="form-control" value="<%= c.getQq() == null ? "" : c.getQq() %>">
            </div>
        </div>
        <div class="mb-3">
            <label>生日</label>
            <input type="date" name="birthday" class="form-control" value="<%= c.getBirthday() == null ? "" : c.getBirthday() %>">
        </div>
        <div class="mb-3">
            <label>住址</label>
            <input type="text" name="address" class="form-control" value="<%= c.getAddress() == null ? "" : c.getAddress() %>">
        </div>
        <div class="mb-3">
            <div class="mb-3">
                <label class="form-label">标签（多个用逗号分隔）</label>
                <input type="text" name="tags" class="form-control" value="<%= c.getTags() == null ? "" : c.getTags() %>">
            </div>
            <label>备注</label>
            <textarea name="remark" class="form-control" rows="3"><%= c.getRemark() == null ? "" : c.getRemark() %></textarea>
        </div>
        <div class="d-grid">
            <button type="submit" class="btn btn-save py-3">保存修改</button>
        </div>
        <div class="text-center mt-3">
            <a href="<%=request.getContextPath()%>/contact/list">返回列表</a>
        </div>
    </form>
</div>
</body>
</html>