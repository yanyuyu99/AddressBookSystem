<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/29
  Time: 下午6:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>注册账号</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .register-card {
            background: white;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            max-width: 450px;
            width: 100%;
        }
        .btn-register {
            background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            border: none;
            color: #333;
            font-weight: bold;
        }
    </style>
</head>
<body>
<div class="register-card">
    <h2 class="text-center mb-4 fw-bold">注册新账号</h2>
    <form action="<%=request.getContextPath()%>/register" method="post">
        <div class="mb-3">
            <input type="text" name="username" class="form-control" placeholder="用户名（必填）" required>
        </div>
        <div class="mb-3">
            <input type="password" name="password" class="form-control" placeholder="密码（必填）" required>
        </div>
        <div class="mb-3">
            <input type="text" name="phone" class="form-control" placeholder="电话号码（必填）" required>
        </div>
        <div class="mb-3">
            <input type="email" name="email" class="form-control" placeholder="邮箱（可选）">
        </div>
        <div class="mb-3">
            <input type="text" name="school" class="form-control" placeholder="学校（可选）">
        </div>
        <button type="submit" class="btn btn-primary w-100 btn-register py-3">立即注册</button>
        <div class="text-center mt-3">
            <a href="<%=request.getContextPath()%>/jsp/login.jsp">已有账号？返回登录</a>
        </div>
        <% if (request.getAttribute("msg") != null) { %>
        <div class="alert <%= request.getAttribute("success") != null ? "alert-success" : "alert-danger" %> mt-3">
            <%= request.getAttribute("msg") %>
        </div>
        <% } %>
    </form>
</div>
</body>
</html>