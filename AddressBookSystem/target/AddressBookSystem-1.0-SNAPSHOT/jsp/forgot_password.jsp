<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/30
  Time: 下午4:00
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>找回密码</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #a1c4fd 0%, #c2e9fb 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .forgot-card {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            max-width: 500px;
            width: 100%;
        }
    </style>
</head>
<body>
<div class="forgot-card">
    <h2 class="text-center mb-4">找回密码</h2>
    <form action="<%=request.getContextPath()%>/forgotPassword" method="post">
        <div class="mb-3">
            <label class="form-label">用户名</label>
            <input type="text" name="username" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">注册时填写的电话号码</label>
            <input type="text" name="phone" class="form-control" required>
        </div>
        <div class="d-grid mb-3">
            <button type="submit" class="btn btn-primary">验证并重设密码</button>
        </div>
        <div class="text-center">
            <a href="<%=request.getContextPath()%>/jsp/login.jsp">返回登录</a>
        </div>
        <% if (request.getAttribute("msg") != null) { %>
        <div class="alert alert-info mt-3"><%= request.getAttribute("msg") %></div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger mt-3"><%= request.getAttribute("error") %></div>
        <% } %>
    </form>

    <!-- 重设密码表单（验证通过后显示） -->
    <%
        if (request.getAttribute("allowReset") != null && (Boolean) request.getAttribute("allowReset")) {
    %>
    <hr>
    <h4 class="text-center mb-4">设置新密码</h4>
    <form action="<%=request.getContextPath()%>/resetPassword" method="post">
        <input type="hidden" name="username" value="<%= request.getAttribute("username") %>">
        <div class="mb-3">
            <label class="form-label">新密码</label>
            <input type="password" name="newPassword" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">确认新密码</label>
            <input type="password" name="confirmPassword" class="form-control" required>
        </div>
        <div class="d-grid">
            <button type="submit" class="btn btn-success">确认重设</button>
        </div>
    </form>
    <%
        }
    %>
</div>
</body>
</html>
