<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>我的订单</title>
    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei",sans-serif;
        }
        .container{
            width: 90%;
            margin: 40px auto;
        }
        h2{
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        table{
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 2px 8px #eee;
        }
        th,td{
            border: 1px solid #ccc;
            padding: 14px 10px;
            text-align: center;
        }
        th{
            background-color: #4096ff;
            color: white;
        }
        tr:nth-child(even){
            background-color: #f8fafc;
        }
        a{
            display: inline-block;
            margin-top: 30px;
            color: #4096ff;
            text-decoration: none;
            font-size: 16px;
        }
        a:hover{
            text-decoration: underline;
        }
        .empty-tip{
            text-align: center;
            padding: 40px;
            color: #888;
            font-size:16px;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>我的订单</h2>
    <c:if test="${empty orderList}">
        <div class="empty-tip">暂无订单</div>
    </c:if>
    <c:if test="${not empty orderList}">
        <table>
            <tr>
                <th>订单编号</th>
                <th>订单总金额</th>
                <th>订单状态</th>
                <th>收货地址</th>
                <th>下单时间</th>
            </tr>
            <c:forEach items="${orderList}" var="order">
                <tr>
                    <td>${order.id}</td>
                    <td>¥${order.total}</td>
                    <td>
                        <c:choose>
                            <c:when test="${order.status == 0}">待付款</c:when>
                            <c:when test="${order.status == 1}">已付款</c:when>
                            <c:when test="${order.status == 2}">已发货</c:when>
                            <c:when test="${order.status == 3}">已完成</c:when>
                            <c:otherwise>未知</c:otherwise>
                        </c:choose>
                    </td>
                    <td>${order.receiveAddress}</td>
                    <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
    <a href="${pageContext.request.contextPath}/">← 返回首页</a>
</div>
</body>
</html>
