<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List,com.inventory.model.Product,com.inventory.model.StockRecord"%>
<%
    List<Product> products = (List<Product>) request.getAttribute("products");
    List<StockRecord> records = (List<StockRecord>) request.getAttribute("records");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>库存出入库 - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
<div class="shell">
    <jsp:include page="/WEB-INF/jsp/nav.jsp" />
    <main class="content">
        <div class="page-title">
            <div>
                <h1>库存出入库</h1>
                <p>记录采购入库、销售出库、盘点调整，库存数量会自动同步。</p>
            </div>
        </div>
        <% if (request.getParameter("msg") != null) { %>
            <div class="alert success"><%=request.getParameter("msg")%></div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error"><%=request.getAttribute("error")%></div>
        <% } %>

        <section class="panel">
            <form class="stock-form" action="<%=request.getContextPath()%>/stock" method="post" onsubmit="return validateStock();">
                <input type="hidden" name="action" value="change">
                <select id="productId" name="productId">
                    <option value="">选择商品</option>
                    <% if (products != null) {
                        for (Product p : products) { %>
                        <option value="<%=p.getId()%>"><%=p.getProductNo()%> - <%=p.getName()%>，库存 <%=p.getStock()%></option>
                    <%  }
                    } %>
                </select>
                <select name="type">
                    <option value="入库">入库</option>
                    <option value="出库">出库</option>
                    <option value="盘点">盘点</option>
                </select>
                <input id="quantity" name="quantity" placeholder="数量">
                <input name="note" placeholder="备注，如采购单号或领用人">
                <button class="primary-btn" type="submit">提交</button>
            </form>
        </section>

        <section class="panel">
            <div class="panel-head"><h2>最近出入库记录</h2></div>
            <table>
                <thead>
                    <tr>
                        <th>时间</th>
                        <th>商品</th>
                        <th>类型</th>
                        <th>数量</th>
                        <th>经办人</th>
                        <th>备注</th>
                    </tr>
                </thead>
                <tbody>
                <% if (records == null || records.isEmpty()) { %>
                    <tr><td colspan="6" class="empty">暂无出入库记录</td></tr>
                <% } else {
                    for (StockRecord r : records) { %>
                    <tr>
                        <td><%=r.getCreateTime()%></td>
                        <td><%=r.getProductName()%></td>
                        <td><span class="badge <%= "出库".equals(r.getType()) ? "orange" : "blue"%>"><%=r.getType()%></span></td>
                        <td><%=r.getQuantity()%></td>
                        <td><%=r.getOperator()%></td>
                        <td><%=r.getNote()%></td>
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
