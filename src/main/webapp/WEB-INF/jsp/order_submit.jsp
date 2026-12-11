<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>订单结算</title>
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
        table {
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 1px 6px rgba(0,0,0,0.12);
            background: #fff;
            margin-bottom: 20px;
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
        .total-row {
            font-size: 19px;
            margin-bottom: 20px;
        }
        .total-price {
            color: red;
            font-weight: bold;
            font-size: 21px;
        }
        .addr-area {
            margin-bottom: 20px;
            font-size:16px;
        }
        .addr-area input {
            width: 420px;
            padding: 8px 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size:16px;
        }
        .submit-btn {
            padding: 9px 20px;
            background: #e63946;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size:16px;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #0066cc;
            text-decoration: none;
        }
        .empty-tip {
            padding:40px;
            text-align:center;
            color:#888;
        }
    </style>
</head>
<body>
<div class="container">
    <%-- 登录用户栏，和购物车页面统一 --%>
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

    <h3>订单结算</h3>

    <c:if test="${empty cartList}">
        <div class="empty-tip">没有商品可以结算，请先去购物车添加图书</div>
        <a class="back-link" href="${pageContext.request.contextPath}/cart/list">返回购物车</a>
    </c:if>

    <c:if test="${not empty cartList}">
        <table>
            <tr>
                <th>图书名称</th>
                <th>单价</th>
                <th>购买数量</th>
                <th>小计</th>
            </tr>
            <c:forEach items="${cartList}" var="item">
                <tr>
                    <td>${item.book.name}</td>
                    <td>¥${item.book.price}</td>
                    <td>${item.count}</td>
                    <td>¥${item.book.price * item.count}</td>
                </tr>
            </c:forEach>
        </table>

        <div class="total-row">
            订单总金额：<span class="total-price">¥${totalMoney}</span>
        </div>

        <form action="${pageContext.request.contextPath}/order/submit" method="post">
            <div class="addr-area">
                <label>收货地址：</label>
                <input type="text" name="receiveAddress" required placeholder="请填写详细收货地址">
            </div>
            <input class="submit-btn" type="submit" value="确认提交订单">
        </form>

        <a class="back-link" href="${pageContext.request.contextPath}/cart/list">返回购物车</a>
    </c:if>
</div>
</body>
</html>
