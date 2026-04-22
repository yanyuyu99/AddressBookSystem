<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/29
  Time: 下午5:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>通讯录管理系统 - 登录</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            max-width: 420px;
            width: 100%;
        }
        .btn-login {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            height: 50px;
            font-size: 18px;
        }
    </style>
</head>
<body>
<div class="login-card">
    <h2 class="text-center mb-4 fw-bold">通讯录管理系统</h2>
    <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="mb-3">
            <input type="text" name="username" class="form-control form-control-lg" placeholder="用户名" required>
        </div>
        <div class="mb-4">
            <input type="password" name="password" class="form-control form-control-lg" placeholder="密码" required>
        </div>
        <button type="submit" class="btn btn-primary w-100 btn-login">登录</button>
        <div class="text-center mt-3">
            <a href="<%=request.getContextPath()%>/jsp/forgot_password.jsp" class="text-decoration-none">忘记密码？</a>
        </div>

        <!-- 这里把注册链接放进白色框里！！！ -->
        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/jsp/register.jsp"
               class="text-decoration-none fw-bold text-primary">
                没有账号？立即注册
            </a>
        </div>

        <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger mt-3 text-center"><%= request.getAttribute("error") %></div>
        <% } %>
        <% if (request.getParameter("msg") != null) { %>
        <div class="alert alert-success text-center"><%= request.getParameter("msg") %></div>
        <% } %>
    </form>
</div>
</body>
</html>