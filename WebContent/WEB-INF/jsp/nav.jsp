<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.inventory.model.User"%>
<%
    User navUser = (User) session.getAttribute("loginUser");
    String uri = request.getRequestURI();
%>
<aside class="sidebar">
    <div class="logo">
        <div class="logo-mark">库</div>
        <div>
            <strong>库存管理</strong>
            <span><%=navUser == null ? "" : navUser.getRoleText()%></span>
        </div>
    </div>
    <nav>
        <a class="<%=uri.contains("dashboard") ? "active" : ""%>" href="<%=request.getContextPath()%>/dashboard">首页总览</a>
        <a class="<%=uri.contains("products") || uri.contains("product-form") ? "active" : ""%>" href="<%=request.getContextPath()%>/products">商品管理</a>
        <a class="<%=uri.contains("stock") ? "active" : ""%>" href="<%=request.getContextPath()%>/stock">库存出入库</a>
        <% if (navUser != null && "admin".equals(navUser.getRole())) { %>
            <a class="<%=uri.contains("users") ? "active" : ""%>" href="<%=request.getContextPath()%>/users">用户管理</a>
        <% } %>
    </nav>
    <div class="user-box">
        <span><%=navUser == null ? "" : navUser.getRealName()%></span>
        <a href="<%=request.getContextPath()%>/auth?action=logout">退出登录</a>
    </div>
</aside>
