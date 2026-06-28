<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.inventory.model.Product"%>
<%
    Product product = (Product) request.getAttribute("product");
    boolean edit = product != null;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%=edit ? "编辑商品" : "新增商品"%> - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body>
<div class="shell">
    <jsp:include page="/WEB-INF/jsp/nav.jsp" />
    <main class="content narrow">
        <div class="page-title">
            <div>
                <h1><%=edit ? "编辑商品" : "新增商品"%></h1>
                <p>维护商品基础资料和库存预警阈值。</p>
            </div>
        </div>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error"><%=request.getAttribute("error")%></div>
        <% } %>
        <form class="form-panel" action="<%=request.getContextPath()%>/products" method="post" onsubmit="return validateProduct();">
            <input type="hidden" name="action" value="<%=edit ? "edit" : "add"%>">
            <% if (edit) { %><input type="hidden" name="id" value="<%=product.getId()%>"><% } %>
            <div class="form-grid">
                <label>商品编号<input id="productNo" name="productNo" value="<%=edit ? product.getProductNo() : ""%>"></label>
                <label>商品名称<input id="name" name="name" value="<%=edit ? product.getName() : ""%>"></label>
                <label>商品类别<input id="category" name="category" value="<%=edit ? product.getCategory() : ""%>"></label>
                <label>规格型号<input name="spec" value="<%=edit ? product.getSpec() : ""%>"></label>
                <label>单位<input name="unit" value="<%=edit ? product.getUnit() : "件"%>"></label>
                <label>单价<input id="price" name="price" value="<%=edit ? product.getPrice() : "0.00"%>"></label>
                <label>当前库存<input id="stock" name="stock" value="<%=edit ? product.getStock() : "0"%>"></label>
                <label>安全库存<input id="safetyStock" name="safetyStock" value="<%=edit ? product.getSafetyStock() : "10"%>"></label>
                <label>供应商<input name="supplier" value="<%=edit ? product.getSupplier() : ""%>"></label>
                <label>状态
                    <select name="status">
                        <option value="在售" <%=edit && "在售".equals(product.getStatus()) ? "selected" : ""%>>在售</option>
                        <option value="下架" <%=edit && "下架".equals(product.getStatus()) ? "selected" : ""%>>下架</option>
                    </select>
                </label>
            </div>
            <label>备注<textarea name="remark"><%=edit ? product.getRemark() : ""%></textarea></label>
            <div class="form-actions">
                <button class="primary-btn" type="submit">保存</button>
                <a class="ghost-btn" href="<%=request.getContextPath()%>/products">返回</a>
            </div>
        </form>
    </main>
</div>
<script src="<%=request.getContextPath()%>/assets/js/app.js"></script>
</body>
</html>
