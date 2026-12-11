<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>下单成功</title>
</head>
<body>
<h3>✅下单成功！订单号：${orderId}</h3>
<p>收货地址：${receiveAddress}</p>
<a href="${pageContext.request.contextPath}/order/list">查看我的订单</a>
<a href="${pageContext.request.contextPath}/index">返回首页</a>
</body>
</html>
