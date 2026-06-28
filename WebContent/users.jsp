<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.inventory.model.User"%>
<%
    List<User> users = (List<User>) request.getAttribute("users");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>用户管理 - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
<div class="shell">
    <jsp:include page="/WEB-INF/jsp/nav.jsp" />
    <main class="content">
        <div class="page-title">
            <div>
                <h1>用户管理</h1>
                <p>系统包含管理员和仓库人员两类用户，满足作业的多角色要求。</p>
            </div>
        </div>
        <% if (request.getParameter("msg") != null) { %>
            <div class="alert success"><%=request.getParameter("msg")%></div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error"><%=request.getAttribute("error")%></div>
        <% } %>

        <section class="panel">
            <form class="stock-form" action="<%=request.getContextPath()%>/users" method="post" onsubmit="return validateUser();">
                <input type="hidden" name="action" value="add">
                <input id="newUsername" name="username" placeholder="用户名">
                <input id="newPassword" name="password" type="password" placeholder="初始密码">
                <input id="realName" name="realName" placeholder="姓名">
                <select name="role">
                    <option value="staff">仓库人员</option>
                    <option value="admin">管理员</option>
                </select>
                <button class="primary-btn" type="submit">新增用户</button>
            </form>
        </section>

        <section class="panel">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>用户名</th>
                        <th>姓名</th>
                        <th>角色</th>
                        <th>状态</th>
                        <th>创建时间</th>
                    </tr>
                </thead>
                <tbody>
                <% if (users == null || users.isEmpty()) { %>
                    <tr><td colspan="6" class="empty">暂无用户</td></tr>
                <% } else {
                    for (User u : users) { %>
                    <tr>
                        <td><%=u.getId()%></td>
                        <td><%=u.getUsername()%></td>
                        <td><%=u.getRealName()%></td>
                        <td><%=u.getRoleText()%></td>
                        <td><%=u.getStatus() == 1 ? "启用" : "停用"%></td>
                        <td><%=u.getCreateTime()%></td>
                    </tr>
                <%  }
                } %>
                </tbody>
            </table>
        </section>
    </main>
</div>
<script src="<%=request.getContextPath()%>/assets/js/app.js"></script>
</body>
</html>
