<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.addressbook.bean.Contact" %>
<html>
<head>

    <title>我的通讯录</title>

    <a href="<%=request.getContextPath()%>/jsp/external_search.jsp" class="btn btn-info">外部联系人搜索</a>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #e0eafc 0%, #cfdef3 100%); min-height: 100vh; }
        .container { margin-top: 50px; }
        .header { background: white; padding: 30px; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); margin-bottom: 40px; text-align: center; }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1 class="display-5 fw-bold mb-3">我的通讯录</h1>
        <h3>欢迎回来，${sessionScope.user.username}！</h3>
        <!-- 超级可爱生日提醒卡片！！！ -->
        <%
            java.util.List<com.addressbook.bean.Contact> birthdayList = (java.util.List<com.addressbook.bean.Contact>) request.getAttribute("birthdayList");
            if (birthdayList != null && !birthdayList.isEmpty()) {
        %>
        <div class="card border-warning shadow-lg mt-4 mb-5" style="border-radius: 20px; background: linear-gradient(135deg, #fffacd 0%, #fff5e6 100%);">
            <div class="card-body text-center py-4">
                <h4 class="card-title fw-bold text-danger mb-3">
                    🎂🎉 生日提醒 🎉🎂
                </h4>
                <p class="lead mb-4 text-dark">以下联系人即将生日哦～记得送上祝福！</p>
                <div class="row justify-content-center">
                    <%
                        for (com.addressbook.bean.Contact b : birthdayList) {
                            String birthdayStr = b.getBirthday() == null ? "" : b.getBirthday();
                            String monthDay = birthdayStr.length() >= 10 ? birthdayStr.substring(5, 10) : "";
                            String today = java.time.LocalDate.now().toString().substring(5, 10);
                    %>
                    <div class="col-md-4 mb-3">
                        <div class="card h-100 border-primary shadow-sm" style="border-radius: 15px;">
                            <div class="card-body py-3">
                                <h5 class="card-title text-primary"><%= b.getName() %></h5>
                                <p class="card-text">
                                    <strong>生日：</strong><%= birthdayStr %>
                                    <% if (monthDay.equals(today)) { %>
                                    <span class="badge bg-danger fs-6 ms-2">今天！！！🎊</span>
                                    <% } else { %>
                                    <span class="badge bg-warning text-dark fs-6 ms-2">即将到来～</span>
                                    <% } %>
                                </p>
                            </div>
                        </div>
                    </div>
                    <%
                        }
                    %>
                </div>
                <button type="button" class="btn-close position-absolute top-0 end-0 mt-3 me-3" data-bs-dismiss="alert"></button>
            </div>
        </div>
        <%
            }
        %>
        <!-- 超级可爱的重要提醒卡片！！！（会议、纪念日、自定义等） -->
        <%
            java.util.List<com.addressbook.bean.Remind> reminderList =
                    (java.util.List<com.addressbook.bean.Remind>) request.getAttribute("reminderList");
            if (reminderList != null && !reminderList.isEmpty()) {
        %>
        <div class="card border-warning shadow-lg mt-4 mb-5" style="border-radius: 20px; background: linear-gradient(135deg, #fffacd 0%, #fff5e6 100%);">
            <div class="card-body text-center py-4">
                <h4 class="card-title fw-bold text-danger mb-3">
                    🎉 重要提醒 🎉
                </h4>
                <p class="lead mb-4 text-dark">以下事项即将到来哦～记得准时处理！</p>
                <div class="row justify-content-center">
                    <%
                        for (com.addressbook.bean.Remind r : reminderList) {
                            String dateStr = r.getRemindDate() == null ? "" : r.getRemindDate().toString();
                            String timeStr = r.getRemindTime() == null ? "" : " " + r.getRemindTime().toString().substring(0,5);
                            String today = java.time.LocalDate.now().toString();
                            boolean isToday = dateStr.equals(today);

                            // 根据类型显示不同图标！！！超级可爱！！！
                            String typeIcon = "🎈";  // 默认
                            if ("birthday".equals(r.getType())) {
                                typeIcon = "🎂";
                            } else if ("meeting".equals(r.getType())) {
                                typeIcon = "📅";
                            } else if ("custom".equals(r.getType())) {
                                typeIcon = "📌";
                            }
                    %>
                    <div class="col-md-4 mb-3">
                        <div class="card h-100 border-primary shadow-sm" style="border-radius: 15px;">
                            <div class="card-body py-3">
                                <h5 class="card-title text-primary"><%= typeIcon %> <%= r.getTitle() %></h5>
                                <p class="card-text">
                                    <strong>时间：</strong><%= dateStr + timeStr %>
                                    <% if (isToday) { %>
                                    <span class="badge bg-danger fs-6 ms-2">今天！！！🎊</span>
                                    <% } else { %>
                                    <span class="badge bg-warning text-dark fs-6 ms-2">即将到来～</span>
                                    <% } %>
                                    <br>
                                    <small class="text-muted">类型：<%= r.getType() != null ? r.getType() : "自定义" %></small>
                                </p>
                            </div>
                        </div>
                    </div>
                    <%
                        }
                    %>
                </div>
                <button type="button" class="btn-close position-absolute top-0 end-0 mt-3 me-3" data-bs-dismiss="alert"></button>
            </div>
        </div>
        <%
            }
        %>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger mt-3">退出登录</a>
    </div>

    <div class="card shadow">
        <div class="card-header d-flex justify-content-between align-items-center bg-primary text-white">
            <h4 class="mb-0">联系人列表</h4>
            
            <div>
                <a href="<%=request.getContextPath()%>/contact/list" class="btn btn-light me-2">全部联系人</a>
                <a href="<%=request.getContextPath()%>/contact/recycle" class="btn btn-outline-light">回收站</a>
                <a href="<%=request.getContextPath()%>/jsp/contact_add.jsp" class="btn btn-light">+ 添加联系人</a>
            </div>
        </div>
            <div class="mb-4">
                <form action="<%=request.getContextPath()%>/contact/list" method="get" class="d-flex">
                    <input type="text" name="keyword" class="form-control me-2" placeholder="搜索姓名、电话、学校..." value="<%= request.getParameter("keyword") == null ? "" : request.getParameter("keyword") %>">
                    <button type="submit" class="btn btn-outline-primary">搜索</button>
                    <div class="mb-4">
                        <strong>按标签筛选：</strong>
                        <a href="<%=request.getContextPath()%>/contact/list" class="btn btn-sm btn-secondary">全部</a>
                        <a href="<%=request.getContextPath()%>/contact/list?tag=同学" class="btn btn-sm btn-primary">同学</a>
                        <a href="<%=request.getContextPath()%>/contact/list?tag=家人" class="btn btn-sm btn-danger">家人</a>
                        <a href="<%=request.getContextPath()%>/contact/list?tag=朋友" class="btn btn-sm btn-success">朋友</a>
                        <a href="<%=request.getContextPath()%>/contact/list?tag=同事" class="btn btn-sm btn-warning">同事</a>
                    </div>
                </form>
            </div>
            <a href="<%=request.getContextPath()%>/jsp/contact_add.jsp" class="btn btn-primary mb-3">+ 添加联系人</a>
        </div>
        <div class="card-body">
            <table class="table table-hover table-striped">
                <thead class="table-light">
                <tr>
                    <th>姓名</th>
                    <th>电话</th>
                    <th>邮箱</th>
                    <th>学校</th>
                    <th>标签</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<Contact> contacts = (List<Contact>) request.getAttribute("contacts");
                    if (contacts != null && !contacts.isEmpty()) {
                        for (Contact c : contacts) {
                %>
                <tr>
                    <td>
                        <a href="${pageContext.request.contextPath}/contact/detail?id=<%= c.getId() %>"
                           class="text-primary fw-bold text-decoration-none hover-underline">
                            <%= (c.getName() != null && !c.getName().trim().isEmpty()) ? c.getName() : "<span class='text-danger'>未填写姓名</span>" %>
                        </a>
                    </td>
                    <td><%= c.getPhone() == null ? "" : c.getPhone() %></td>
                    <td><%= c.getEmail() == null ? "" : c.getEmail() %></td>
                    <td><%= c.getSchool() == null ? "" : c.getSchool() %></td>
                    <td><%= c.getTags() == null ? "" : c.getTags() %></td>
                    <td>
                        <a href="<%=request.getContextPath()%>/contact/edit?id=<%= c.getId() %>" class="btn btn-sm btn-outline-warning">编辑</a>
                        <a href="<%=request.getContextPath()%>/contact/delete?id=<%= c.getId() %>"
                           class="btn btn-sm btn-outline-danger"
                           onclick="return confirm('确定删除【<%= c.getName() %>】吗？')">
                            删除
                        </a>
                    </td>
                </tr>
                <%
                    }
                } else {
                %>
                <tr>
                    <td colspan="5" class="text-center text-muted py-4">暂无联系人，快去添加吧～</td>
                </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>