<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>后台订单管理</title>
    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei",sans-serif;
        }
        .container{
            width: 94%;
            margin: 40px auto;
        }
        h2{
            text-align: center;
            margin-bottom: 30px;
            color: #222;
        }
        table{
            width: 100%;
            border-collapse: collapse;
            box-shadow: 0 2px 10px #e2e2e2;
        }
        th,td{
            border: 1px solid #ccc;
            padding: 14px 8px;
            text-align: center;
        }
        th{
            background-color: #2f3542;
            color: #fff;
        }
        tr:nth-child(even){
            background-color: #f6f7f9;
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
            padding: 50px;
            color: #888;
            font-size:16px;
        }
        .btn-edit{
            padding: 5px 10px;
            background: #4096ff;
            color:white;
            text-decoration: none;
            border-radius: 3px;
            font-size:14px;
        }
        .btn-edit:hover{
            background:#2b7cd3;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>后台订单管理（全部订单）</h2>
    <c:if test="${empty orderList}">
        <div class="empty-tip">暂无订单数据</div>
    </c:if>
    <c:if test="${not empty orderList}">
        <table>
            <tr>
                <th>订单编号</th>
                <th>用户ID</th>
                <th>订单总金额</th>
                <th>订单状态</th>
                <th>收货地址</th>
                <th>下单时间</th>
                <th>订单详情</th>
                <th>操作</th>
            </tr>
            <c:forEach items="${orderList}" var="order">
                <tr>
                    <td>${order.id}</td>
                    <td>${order.userId}</td>
                    <td>¥${order.total}</td>
                    <td>${order.status}</td>
                    <td>${order.receiveAddress}</td>
                    <td><fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/></td>
                    <td>
                        <c:forEach items="${order.orderDetailList}" var="detail">
                            图书：${detail.bookName}，数量：${detail.count}，单价：${detail.price}<br/>
                        </c:forEach>
                    </td>
                    <td>
                        <a class="btn-edit" href="${pageContext.request.contextPath}/admin/order/toEdit?id=${order.id}">修改状态</a>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:if>
    <a href="${pageContext.request.contextPath}/admin/toIndex">返回后台首页</a>
</div>
</body>
</html>
