<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>购物车</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei", sans-serif;
        }
        .container {
            width: 1000px;
            margin: 30px auto;
        }
        .user-bar {
            text-align: right;
            margin-bottom: 18px;
            font-size: 16px;
        }
        .user-bar a {
            margin-left: 12px;
            text-decoration: none;
            color: #0066cc;
        }
        h3 {
            margin-bottom: 15px;
            font-size: 24px;
            color: #222;
        }
        .msg {
            color: red;
            margin-bottom:12px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 1px 6px rgba(0,0,0,0.12);
            background: #fff;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 13px;
            text-align: center;
        }
        th {
            background-color: #f4f4f4;
            color: #333;
        }
        .count-link a {
            text-decoration: none;
            display: inline-block;
            width: 26px;
            height: 26px;
            line-height: 26px;
            background: #eee;
            border-radius: 3px;
            color: #333;
        }
        .del-link {
            color: #e63946;
            text-decoration: none;
        }
        .btn-wrap {
            margin-top: 20px;
        }
        .btn {
            display: inline-block;
            padding: 8px 16px;
            text-decoration: none;
            border-radius: 4px;
            margin-right: 10px;
        }
        .btn-settle {
            background-color: #e63946;
            color: white;
        }
        .btn-index {
            background-color: #666;
            color: white;
        }
        .empty-tip {
            padding: 40px;
            text-align: center;
            color: #888;
        }
    </style>
</head>
<body>
<div class="container">
    <%-- 登录账号展示，不改动你的购物车逻辑 --%>
    <div class="user-bar">
        <c:if test="${empty loginUser}">
            <a href="${pageContext.request.contextPath}/user/toLogin">登录</a>
            <a href="${pageContext.request.contextPath}/user/toRegister">注册</a>
        </c:if>
        <c:if test="${not empty loginUser}">
            您好，${loginUser.username}
            <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
        </c:if>
        <a href="${pageContext.request.contextPath}/index">首页</a>
    </div>

    <h3>我的购物车</h3>
    <c:if test="${not empty msg}">
        <p class="msg">${msg}</p>
    </c:if>

    <c:if test="${empty cart.values()}">
        <div class="empty-tip">购物车暂无商品，快去挑选图书吧</div>
        <div class="btn-wrap">
            <a class="btn btn-index" href="${pageContext.request.contextPath}/index">继续购物</a>
        </div>
    </c:if>

    <c:if test="${not empty cart.values()}">
        <table>
            <tr>
                <th>书名</th>
                <th>单价</th>
                <th>数量</th>
                <th>小计</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${cart.values()}" var="item">
                <tr>
                    <td>${item.book.name}</td>
                    <td>¥${item.book.price}</td>
                    <td class="count-link">
                        <a href="${pageContext.request.contextPath}/cart/update?bookId=${item.book.id}&count=${item.count-1}">-</a>
                        &nbsp;${item.count}&nbsp;
                        <a href="${pageContext.request.contextPath}/cart/update?bookId=${item.book.id}&count=${item.count+1}">+</a>
                    </td>
                    <td>¥${item.book.price * item.count}</td>
                    <td>
                        <a class="del-link" href="${pageContext.request.contextPath}/cart/remove?bookId=${item.book.id}">删除</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
        <div class="btn-wrap">
            <a class="btn btn-settle" href="${pageContext.request.contextPath}/cart/toSettle">去结算</a>
            <a class="btn btn-index" href="${pageContext.request.contextPath}/index">继续购物</a>
        </div>
    </c:if>
</div>
</body>
</html>
