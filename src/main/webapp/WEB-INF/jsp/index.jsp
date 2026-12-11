<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>图书商城首页</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei", sans-serif;
        }
        body {
            padding: 20px 30px;
        }
        /* 顶部用户栏 */
        .top-bar {
            text-align: right;
            margin-bottom: 15px;
            font-size: 15px;
        }
        .top-bar a {
            text-decoration: none;
            color: #0066cc;
            margin-left: 12px;
        }
        .top-bar a:hover {
            text-decoration: underline;
        }
        .username-text {
            color: #c81623;
            font-weight: bold;
        }
        /* 分类导航（保留你原来的逻辑，微调样式） */
        .type-nav {
            margin: 20px 0;
        }
        .type-nav a {
            display: inline-block;
            padding: 8px 16px;
            margin: 0 5px;
            border: 1px solid #ccc;
            text-decoration: none;
            color: #333;
            border-radius: 4px;
        }
        .type-nav a:hover {
            background: #337ab7;
            color: white;
            border-color: #337ab7;
        }
        /* 图书卡片样式 */
        .book-item {
            float: left;
            margin: 10px;
            border: 1px solid #ccc;
            padding: 10px;
            width: 160px;
            text-align: center;
            transition: 0.2s;
        }
        .book-item:hover {
            box-shadow: 0 2px 8px #00000020;
        }
        .book-item img {
            width: 100px;
            height: 130px;
            object-fit: cover;
            margin-bottom: 6px;
        }
        .book-name {
            font-size: 14px;
            margin: 4px 0;
        }
        .price {
            color: #c81623;
            font-weight: bold;
            margin: 4px 0;
        }
        .tip-rec {
            color: red;
        }
        .book-item a {
            font-size: 13px;
            color: #0066cc;
            text-decoration: none;
            margin: 0 4px;
        }
        .book-item a:hover {
            text-decoration: underline;
        }
        .clearfix {
            clear: both;
        }
        h3 {
            margin: 20px 0 10px;
        }
    </style>
</head>
<body>
<%-- 顶部：登录用户信息，重点新增，不破坏下方代码 --%>
<div class="top-bar">
    <c:if test="${not empty sessionScope.loginUser}">
        <span class="username-text">您好，${sessionScope.loginUser.username}</span>
        <a href="${pageContext.request.contextPath}/cart/list">购物车</a>
        <a href="${pageContext.request.contextPath}/order/list">我的订单</a>
        <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
    </c:if>
    <c:if test="${empty sessionScope.loginUser}">
        <a href="${pageContext.request.contextPath}/cart/list">购物车</a>
        <a href="${pageContext.request.contextPath}/order/list">我的订单</a>
        <a href="${pageContext.request.contextPath}/user/toLogin">登录</a>
    </c:if>
</div>

<%-- 分类导航，完全保留你原来的循环逻辑 --%>
<div class="type-nav">
    <a href="${pageContext.request.contextPath}/index">首页</a>
    <c:forEach items="${typeList}" var="t">
        <a href="${pageContext.request.contextPath}/book/list?secondTypeId=${t.id}">
                ${t.name}
        </a>
    </c:forEach>
</div>

<%-- 🔥推荐图书 原有循环不变，只套样式 --%>
<h3>🔥推荐图书</h3>
<div>
    <c:forEach items="${recommendList}" var="book">
        <div class="book-item">
            <img src="${book.image}">
            <p class="book-name">${book.name}</p>
            <p class="price">价格：${book.price}</p>
            <span class="tip-rec">【推荐】</span>
            <br>
            <a href="${pageContext.request.contextPath}/book/detail?id=${book.id}">详情</a>
            <a href="${pageContext.request.contextPath}/cart/add?bookId=${book.id}">加入购物车</a>
        </div>
    </c:forEach>
</div>
<div class="clearfix"></div>

<%-- ✨最新上架 原有循环不变 --%>
<h3>✨最新上架</h3>
<div>
    <c:forEach items="${latestList}" var="book">
        <div class="book-item">
            <img src="${book.image}">
            <p class="book-name">${book.name}</p>
            <p class="price">价格：${book.price}</p>
            <a href="${pageContext.request.contextPath}/book/detail?id=${book.id}">详情</a>
            <a href="${pageContext.request.contextPath}/cart/add?bookId=${book.id}">加入购物车</a>
        </div>
    </c:forEach>
</div>
<div class="clearfix"></div>

</body>
</html>
