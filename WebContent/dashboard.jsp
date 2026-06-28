<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.inventory.model.User,java.util.List,com.inventory.model.Product"%>
<%
    User currentUser = (User) session.getAttribute("loginUser");
    List<Product> lowProducts = (List<Product>) request.getAttribute("lowProducts");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>系统首页 - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
<div class="shell">
    <jsp:include page="/WEB-INF/jsp/nav.jsp" />
    <main class="content">
        <div class="page-title">
            <div>
                <h1>库存总览</h1>
                <p>欢迎，<%=currentUser.getRealName()%>。今天可以从这里快速查看商品与库存状态。</p>
            </div>
            <a class="ghost-btn" href="<%=request.getContextPath()%>/stock">办理出入库</a>
        </div>

        <div class="stats-grid">
            <div class="stat-card"><span>商品总数</span><strong><%=request.getAttribute("productCount")%></strong></div>
            <div class="stat-card"><span>在售商品</span><strong><%=request.getAttribute("activeCount")%></strong></div>
            <div class="stat-card"><span>库存总量</span><strong><%=request.getAttribute("stockTotal")%></strong></div>
            <div class="stat-card danger"><span>低库存预警</span><strong><%=request.getAttribute("lowCount")%></strong></div>
        </div>

        <section class="panel">
            <div class="panel-head">
                <h2>低库存商品</h2>
                <a href="<%=request.getContextPath()%>/products?onlyLow=1">查看全部</a>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>商品编号</th>
                        <th>商品名称</th>
                        <th>类别</th>
                        <th>当前库存</th>
                        <th>安全库存</th>
                        <th>供应商</th>
                    </tr>
                </thead>
                <tbody>
                <% if (lowProducts == null || lowProducts.isEmpty()) { %>
                    <tr><td colspan="6" class="empty">暂无低库存商品</td></tr>
                <% } else {
                    for (Product p : lowProducts) { %>
                    <tr>
                        <td><%=p.getProductNo()%></td>
                        <td><%=p.getName()%></td>
                        <td><%=p.getCategory()%></td>
                        <td><span class="badge red"><%=p.getStock()%></span></td>
                        <td><%=p.getSafetyStock()%></td>
                        <td><%=p.getSupplier()%></td>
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
