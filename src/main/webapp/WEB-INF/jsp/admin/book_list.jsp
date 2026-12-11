<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>图书管理</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Microsoft Yahei", sans-serif;
        }
        .top-bar {
            height: 50px;
            background: #2c3e50;
            color: #fff;
            line-height: 50px;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
        }
        .container {
            display: flex;
            min-height: calc(100vh - 50px);
        }
        .sidebar {
            width: 180px;
            background: #34495e;
        }
        .sidebar a {
            display: block;
            color: #fff;
            text-decoration: none;
            padding: 14px 20px;
            border-bottom: 1px solid #2c3e50;
        }
        .sidebar a:hover {
            background: #2980b9;
        }
        .main {
            flex: 1;
            padding: 30px;
            background: #f4f4f4;
        }
        .box {
            background: #fff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px #00000015;
        }
        h2 {
            margin-bottom: 20px;
            color: #333;
        }
        .add-btn {
            display: inline-block;
            background: #27ae60;
            color: white;
            padding: 8px 16px;
            text-decoration: none;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        th {
            background: #ecf0f1;
            color: #333;
        }
        .operate a {
            color: #3498db;
            text-decoration: none;
            margin: 0 6px;
        }
        .back-link {
            display: inline-block;
            margin-top: 18px;
            color: #3498db;
            text-decoration: none;
        }
    </style>
</head>
<body>
<div class="top-bar">
    <div>图书商城 · 管理员后台</div>
    <div>
        欢迎：${admin.username}
        <a href="${pageContext.request.contextPath}/user/logout" style="color:#ffb86c;text-decoration:none;margin-left:20px;">退出登录</a>
    </div>
</div>
<div class="container">
    <div class="sidebar">
        <a href="${pageContext.request.contextPath}/admin/book/list">图书管理</a>
        <a href="${pageContext.request.contextPath}/admin/order/list">订单管理</a>
    </div>
    <div class="main">
        <div class="box">
            <h2>后台 - 图书列表</h2>
            <%-- 新增图书，地址完全沿用你原来的 --%>
            <a class="add-btn" href="${pageContext.request.contextPath}/admin/book/toEdit">新增图书</a>

            <table>
                <tr>
                    <th>ID</th>
                    <th>书名</th>
                    <th>价格</th>
                    <th>库存</th>
                    <th>是否推荐</th>
                    <th>操作</th>
                </tr>
                <c:forEach items="${bookList}" var="book">
                    <tr>
                        <td>${book.id}</td>
                        <td>${book.name}</td>
                        <td>${book.price}</td>
                        <td>${book.stock}</td>
                        <td>
                            <c:if test="${book.isRecommend ==1}">是</c:if>
                            <c:if test="${book.isRecommend ==0}">否</c:if>
                        </td>
                        <td class="operate">
                            <a href="${pageContext.request.contextPath}/admin/book/toEdit?id=${book.id}">编辑</a>
                            <a href="${pageContext.request.contextPath}/admin/book/delete?id=${book.id}" onclick="return confirm('确定删除？')">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
            <a class="back-link" href="${pageContext.request.contextPath}/admin/toIndex">返回后台首页</a>
        </div>
    </div>
</div>
</body>
</html>
