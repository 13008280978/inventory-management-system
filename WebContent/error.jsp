<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>页面出错 - 商品库存管理系统</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/assets/css/style.css">
</head>
<body class="login-body">
    <div class="login-panel">
        <div class="brand-mark">!</div>
        <h1>页面暂时无法访问</h1>
        <p class="muted">请返回系统首页，或检查服务器和数据库是否已经正确启动。</p>
        <a class="primary-link full" href="<%=request.getContextPath()%>/dashboard">返回首页</a>
    </div>
</body>
</html>
