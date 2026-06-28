<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品库存管理系统 - 登录</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body class="login-body">
    <div class="login-panel">
        <div class="brand-mark">库</div>
        <h1>商品库存管理系统</h1>
        <p class="muted">管理员与仓库人员协同管理商品、库存和出入库记录</p>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error"><%=request.getAttribute("error")%></div>
        <% } %>
        <% if (request.getParameter("timeout") != null) { %>
            <div class="alert warning">请先登录后再访问系统。</div>
        <% } %>
        <form action="<%=request.getContextPath()%>/auth" method="post" onsubmit="return validateLogin();">
            <input type="hidden" name="action" value="login">
            <label>用户名</label>
            <input id="username" name="username" type="text" placeholder="admin 或 staff">
            <label>密码</label>
            <input id="password" name="password" type="password" placeholder="请输入密码">
            <button class="primary-btn" type="submit">登录系统</button>
        </form>
        <div class="login-tip">测试账号：admin/admin123，staff/staff123</div>
    </div>
    <script src="<%=request.getContextPath()%>/assets/js/app.js"></script>
</body>
</html>
