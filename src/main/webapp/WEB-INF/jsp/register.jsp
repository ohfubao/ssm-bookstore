<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>注册</title>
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
        .btn-reg {
            width: 100%;
            padding: 11px;
            background-color: #2385bb;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
        }
        .btn-reg:hover {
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
    <h3>用户注册</h3>
    <div class="error-msg">${msg}</div>
    <form action="${pageContext.request.contextPath}/user/register" method="post">
        <div class="item">
            <label>用户名</label>
            <input type="text" name="username">
        </div>
        <div class="item">
            <label>密码</label>
            <input type="password" name="password">
        </div>
        <input class="btn-reg" type="submit" value="注册">
    </form>
    <div class="link-wrap">
        <a href="${pageContext.request.contextPath}/user/toLogin">返回登录</a>
        <a href="${pageContext.request.contextPath}/">返回首页</a>
    </div>
</div>
</body>
</html>
