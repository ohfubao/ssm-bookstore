<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>图书详情</title>
</head>
<body>
<h3>图书详情</h3>
<div style="display:flex;gap:30px;">
    <div>
        <img src="${pageContext.request.contextPath}/${book.image}" width="200">
    </div>
    <div>
        <p>书名：${book.name}</p>
        <p>作者：${book.authorName}</p>
        <p>出版社：${book.publishName}</p>
        <p>分类：${book.secondTypeName}</p>
        <p>价格：${book.price}</p>
        <p>库存：${book.stock}</p>
        <c:if test="${book.isRecommend == 1}">
            <p style="color:red">这是推荐图书</p>
        </c:if>
        <br>
        <a href="${pageContext.request.contextPath}/cart/add?bookId=${book.id}">加入购物车</a>
        <br><br>
        <a href="${pageContext.request.contextPath}/index">返回首页</a>
    </div>
</div>
</body>
</html>

