<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.inventory.model.Product,com.inventory.model.User"%>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    User currentUser = (User) session.getAttribute("loginUser");
    String keyword = request.getParameter("keyword") == null ? "" : request.getParameter("keyword");
    String category = request.getParameter("category") == null ? "" : request.getParameter("category");
    String status = request.getParameter("status") == null ? "" : request.getParameter("status");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品管理 - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
<div class="shell">
    <jsp:include page="/WEB-INF/jsp/nav.jsp" />
    <main class="content">
        <div class="page-title">
            <div>
                <h1>商品管理</h1>
                <p>支持按名称、编号、类别、状态和低库存条件组合查询。</p>
            </div>
            <% if ("admin".equals(currentUser.getRole())) { %>
                <a class="primary-link" href="<%=request.getContextPath()%>/products?action=toAdd">新增商品</a>
            <% } %>
        </div>

        <% if (request.getParameter("msg") != null) { %>
            <div class="alert success"><%=request.getParameter("msg")%></div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error"><%=request.getAttribute("error")%></div>
        <% } %>

        <form class="filter-bar" action="<%=request.getContextPath()%>/products" method="get">
            <input name="keyword" value="<%=keyword%>" placeholder="商品名称或编号">
            <input name="category" value="<%=category%>" placeholder="商品类别">
            <select name="status">
                <option value="">全部状态</option>
                <option value="在售" <%="在售".equals(status) ? "selected" : ""%>>在售</option>
                <option value="下架" <%="下架".equals(status) ? "selected" : ""%>>下架</option>
            </select>
            <label class="check-inline"><input type="checkbox" name="onlyLow" value="1" <%="1".equals(request.getParameter("onlyLow")) ? "checked" : ""%>> 低库存</label>
            <button class="ghost-btn" type="submit">查询</button>
            <a class="plain-link" href="<%=request.getContextPath()%>/products">重置</a>
        </form>

        <section class="panel">
            <table>
                <thead>
                    <tr>
                        <th>编号</th>
                        <th>名称</th>
                        <th>类别</th>
                        <th>规格</th>
                        <th>单位</th>
                        <th>单价</th>
                        <th>库存</th>
                        <th>安全库存</th>
                        <th>状态</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                <% if (products == null || products.isEmpty()) { %>
                    <tr><td colspan="10" class="empty">没有查询到商品</td></tr>
                <% } else {
                    for (Product p : products) { %>
                    <tr>
                        <td><%=p.getProductNo()%></td>
                        <td><%=p.getName()%></td>
                        <td><%=p.getCategory()%></td>
                        <td><%=p.getSpec()%></td>
                        <td><%=p.getUnit()%></td>
                        <td><%=p.getPrice()%></td>
                        <td><span class="badge <%=p.getStock() <= p.getSafetyStock() ? "red" : "green"%>"><%=p.getStock()%></span></td>
                        <td><%=p.getSafetyStock()%></td>
                        <td><%=p.getStatus()%></td>
                        <td class="actions">
                            <% if ("admin".equals(currentUser.getRole())) { %>
                                <a href="<%=request.getContextPath()%>/products?action=toEdit&id=<%=p.getId()%>">编辑</a>
                                <a class="danger-link" href="<%=request.getContextPath()%>/products?action=delete&id=<%=p.getId()%>" onclick="return confirmDelete('确定下架该商品吗？');">下架</a>
                            <% } else { %>
                                <span class="muted">仅查看</span>
                            <% } %>
                        </td>
                    </tr>
                <%  }
                } %>
                </tbody>
            </table>
        </section>
    </main>
</div>
</body>
</html>
