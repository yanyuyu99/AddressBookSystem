<%--
  Created by IntelliJ IDEA.
  User: 15188
  Date: 2025/12/31
  Time: 上午12:04
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.addressbook.bean.Contact" %>
<html>
<head>
    <title>联系人详情</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #e0eafc 0%, #cfdef3 100%);
            min-height: 100vh;
            padding: 40px 0;
        }
        .detail-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
            padding: 40px;
            max-width: 800px;
            margin: 0 auto;
        }
        .info-label { font-weight: bold; color: #495057; }
    </style>
</head>
<body>
<div class="container">
    <div class="detail-card">
        <%
            Contact contact = (Contact) request.getAttribute("contact");
            if (contact == null) {
                out.print("<h3 class='text-danger text-center'>联系人信息加载失败！</h3>");
                return;
            }
        %>
        <h1 class="text-center mb-5 fw-bold text-primary">
            <%= contact.getName() != null ? contact.getName() : "未填写姓名" %> 的详细信息
        </h1>

        <div class="row g-4">
            <div class="col-lg-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title text-info mb-4">📋 基本信息</h5>
                        <p class="mb-3"><span class="info-label">姓名：</span> <%= contact.getName() != null ? contact.getName() : "未填写" %></p>
                        <p class="mb-3"><span class="info-label">电话：</span> <%= contact.getPhone() != null ? contact.getPhone() : "未填写" %></p>
                        <p class="mb-3"><span class="info-label">邮箱：</span> <%= contact.getEmail() != null ? contact.getEmail() : "未填写" %></p>
                        <p class="mb-3"><span class="info-label">学校：</span> <%= contact.getSchool() != null ? contact.getSchool() : "未填写" %></p>
                        <p class="mb-3"><span class="info-label">标签：</span> <%= contact.getTags() != null ? contact.getTags() : "无标签" %></p>
                    </div>
                </div>
            </div>

            <div class="col-lg-6">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body">
                        <h5 class="card-title text-success mb-4">🎂 生日信息</h5>
                        <%
                            String birthday = contact.getBirthday() != null ? contact.getBirthday() : "未填写";
                        %>
                        <p class="mb-3"><span class="info-label">生日：</span> <%= birthday %></p>
                        <% if (!birthday.equals("未填写")) { %>
                        <p class="text-muted fst-italic">记得在生日当天送上祝福哦～ 🎉</p>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mt-5">
            <a href="<%= request.getContextPath() %>/contact/edit?id=<%= contact.getId() %>"
               class="btn btn-warning btn-lg me-4 px-5">✏️ 编辑联系人</a>
            <a href="<%= request.getContextPath() %>/contact/list"
               class="btn btn-primary btn-lg px-5">↩️ 返回列表</a>
        </div>
    </div>
</div>
</body>
</html>