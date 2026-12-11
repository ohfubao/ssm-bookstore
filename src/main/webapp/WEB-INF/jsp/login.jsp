<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>登录</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei", sans-serif;
        }
        body {
            background-color: #f5f7fa;
        }
        .header {
            background: #2385bb;
            color: #fff;
            padding: 16px 40px;
            font-size: 22px;
            font-weight: bold;
        }
        .container {
            width: 420px;
            margin: 80px auto;
            background: #fff;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }
        h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
            font-size: 24px;
        }
        .error-msg {
            color: red;
            text-align: center;
            margin-bottom: 15px;
        }
        .item {
            margin-bottom: 20px;
        }
        .item label {
            display: block;
            margin-bottom: 6px;
            color: #444;
        }
        .item input {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }
        .btn-login {
            width: 100%;
            padding: 11px;
            background-color: #2385bb;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-login:hover {
            background-color: #1c6d99;
        }
        .link-wrap {
            margin-top: 20px;
            text-align: center;
        }
        .link-wrap a {
            color: #2385bb;
            text-decoration: none;
            display: block;
            margin: 6px 0;
        }
        .link-wrap a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="header">图书网上书城</div>
<div class="container">
    <h3>图书商城登录</h3>
    <%-- 只有msg不为空才展示错误提示 --%>
    <c:if test="${not empty msg}">
        <div class="error-msg">${msg}</div>
    </c:if>
    <form action="${pageContext.request.contextPath}/user/login" method="post">
        <div class="item">
            <label>用户名</label>
            <input type="text" name="username" placeholder="请输入用户名">
        </div>
        <div class="item">
            <label>密码</label>
            <input type="password" name="password" placeholder="请输入密码">
        </div>
        <input class="btn-login" type="submit" value="登录">
    </form>
    <div class="link-wrap">
        <a href="${pageContext.request.contextPath}/user/toRegister">去注册</a>
        <a href="${pageContext.request.contextPath}/index">返回首页</a>
    </div>
</div>
</body>
</html>
