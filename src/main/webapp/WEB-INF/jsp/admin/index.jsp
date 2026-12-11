<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>后台管理首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei", sans-serif;
        }
        .top-bar {
            height: 50px;
            background: #2c3e50;
            color: #fff;
            line-height: 50px;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
        }
        .container {
            display: flex;
            min-height: calc(100vh - 50px);
        }
        .sidebar {
            width: 180px;
            background: #34495e;
        }
        .sidebar a {
            display: block;
            color: #fff;
            text-decoration: none;
            padding: 14px 20px;
            border-bottom: 1px solid #2c3e50;
        }
        .sidebar a:hover {
            background: #2980b9;
        }
        .main {
            flex: 1;
            padding: 30px;
            background: #f4f4f4;
        }
        .box {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px #00000015;
        }
        h2 {
            margin-bottom: 20px;
            color: #333;
        }
    </style>
</head>
<body>
<!-- 顶部导航，显示登录账号 -->
<div class="top-bar">
    <div>图书商城 · 管理员后台</div>
    <div>
        欢迎：${admin.username}
        <a href="${pageContext.request.contextPath}/user/logout" style="color:#ffb86c;text-decoration:none;margin-left:20px;">退出登录</a>
    </div>
</div>
<div class="container">
    <!-- 侧边菜单，链接完全沿用你原来的地址 -->
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/admin/book/list">图书管理</a>
        <a href="${pageContext.request.contextPath}/admin/order/list">订单管理</a>
    </div>
    <div class="main">
        <div class="box">
            <h2>管理员后台</h2>
            <p style="font-size:16px;color:#666;">请在左侧菜单选择功能进行操作</p>
        </div>
    </div>
</div>
</body>
</html>
