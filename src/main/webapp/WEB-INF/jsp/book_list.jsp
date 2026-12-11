<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>分类图书</title>
    <style>
        .type-nav{
            margin:20px 0;
        }
        .type-nav a{
            display: inline-block;
            padding:8px 16px;
            margin:0 5px;
            border:1px solid #ccc;
            text-decoration: none;
            color:#333;
            border-radius:4px;
        }
        .type-nav a:hover{
            background:#337ab7;
            color:white;
            border-color:#337ab7;
        }
        .active{
            background:#337ab7;
            color:white !important;
            border-color:#337ab7;
        }
    </style>
</head>
<body>
<h3>分类图书列表</h3>

<!-- 新增分类导航 -->
<div class="type-nav">
    <a href="${pageContext.request.contextPath}/index">首页</a>
    <c:forEach items="${typeList}" var="t">
        <a class="${activeTypeId == t.id ? 'active' : ''}"
           href="${pageContext.request.contextPath}/book/list?secondTypeId=${t.id}">
                ${t.name}
        </a>
    </c:forEach>
</div>

<div>
    <c:forEach items="${bookList}" var="book">
        <div style="float:left;margin:10px;border:1px solid #ccc;padding:10px;width:180px;">
            <img src="${pageContext.request.contextPath}/${book.image}" width="100">
            <p>书名：${book.name}</p>
            <p>作者：${book.authorName}</p>
            <p>价格：${book.price}</p>
            <c:if test="${book.isRecommend == 1}">
                <span style="color:red">【推荐】</span>
            </c:if>
            <br>
            <a href="${pageContext.request.contextPath}/book/detail?id=${book.id}">查看详情</a>
            <a href="${pageContext.request.contextPath}/cart/add?bookId=${book.id}">加入购物车</a>
        </div>
    </c:forEach>
</div>
<div style="clear:both;margin-top:30px;">
    <a href="${pageContext.request.contextPath}/index">返回首页</a>
    <a href="${pageContext.request.contextPath}/cart/list">我的购物车</a>
</div>
</body>
</html>
