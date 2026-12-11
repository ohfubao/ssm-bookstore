<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改订单状态</title>
    <style>
        *{
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei",sans-serif;
        }
        .container{
            width: 500px;
            margin: 60px auto;
        }
        h2{
            text-align: center;
            margin-bottom: 30px;
            color: #222;
        }
        .form-item{
            margin:20px 0;
            font-size:16px;
        }
        label{
            display: inline-block;
            width:120px;
        }
        select{
            padding:6px 10px;
            width:220px;
            font-size:16px;
        }
        .btn{
            padding:8px 20px;
            background-color:#2f3542;
            color:#fff;
            border:none;
            border-radius:4px;
            cursor:pointer;
        }
        .btn:hover{
            background:#444;
        }
        .back{
            display:inline-block;
            margin-left:20px;
            color:#4096ff;
            text-decoration:none;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>修改订单状态</h2>
    <form action="${pageContext.request.contextPath}/admin/order/doEdit" method="post">
        <input type="hidden" name="id" value="${order.id}">
        <div class="form-item">
            <label>订单编号：</label>
            <span>${order.id}</span>
        </div>
        <div class="form-item">
            <label>订单金额：</label>
            <span>¥${order.total}</span>
        </div>
        <div class="form-item">
            <label>选择状态：</label>
            <select name="status">
                <option value="0" ${order.status==0?'selected':''}>待付款</option>
                <option value="1" ${order.status==1?'selected':''}>已付款</option>
                <option value="2" ${order.status==2?'selected':''}>已发货</option>
                <option value="3" ${order.status==3?'selected':''}>已完成</option>
            </select>
        </div>
        <div class="form-item">
            <button class="btn" type="submit">提交修改</button>
            <a class="back" href="${pageContext.request.contextPath}/admin/order/list">返回列表</a>
        </div>
    </form>
</div>
</body>
</html>

