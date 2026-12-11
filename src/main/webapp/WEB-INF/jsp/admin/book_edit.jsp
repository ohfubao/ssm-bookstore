<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<html>
<head>
    <title>图书编辑</title>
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
            width: 550px;
        }
        h2 {
            margin-bottom: 24px;
            color: #333;
        }
        .form-item {
            margin-bottom: 16px;
        }
        label {
            display: block;
            margin-bottom: 6px;
            color: #444;
        }
        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 15px;
        }
        .radio-group {
            margin-top: 8px;
        }
        button {
            background: #2980b9;
            color: #fff;
            padding: 9px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
        }
        button:hover {
            background: #1f618d;
        }
        .back-link {
            display: inline-block;
            margin-top: 18px;
            color: #3498db;
            text-decoration: none;
        }
        .tip-text {
            color:#666;
            font-size:13px;
            margin-top:4px;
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
            <h2>
                <c:if test="${book == null}">新增图书</c:if>
                <c:if test="${book != null}">编辑图书</c:if>
            </h2>
            <form action="${pageContext.request.contextPath}/admin/book/save" method="post">
                <input type="hidden" name="id" value="${book.id}">
                <div class="form-item">
                    <label>书名：</label>
                    <input type="text" name="name" value="${book.name}" required>
                </div>

                <div class="form-item">
                    <label>选择已有作者：</label>
                    <select name="authorId" id="authorSel">
                        <option value="">请选择作者</option>
                        <c:if test="${not empty authorList}">
                            <c:forEach items="${authorList}" var="author">
                                <option value="${author.id}"
                                        <c:if test="${book.authorId == author.id}">selected</c:if>
                                >${author.name}</option>
                            </c:forEach>
                        </c:if>
                    </select>
                    <div class="tip-text">或者填写下方输入框添加新作者</div>
                </div>

                <div class="form-item">
                    <label>添加新作者（可选）：</label>
                    <input type="text" name="newAuthorName" id="newAuthorInput" placeholder="输入新作者名字，不需要则留空">
                    <div class="tip-text">填写后优先使用新作者，自动保存到作者表</div>
                </div>

                <div class="form-item">
                    <label>出版社：</label>
                    <select name="publishId" required>
                        <option value="">--请选择出版社--</option>
                        <c:forEach items="${publishList}" var="publish">
                            <option value="${publish.id}"
                                    <c:if test="${book.publishId == publish.id}">selected</c:if>
                            >${publish.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-item">
                    <label>价格：</label>
                    <input type="number" step="0.01" name="price" value="${book.price}" required>
                </div>
                <div class="form-item">
                    <label>库存：</label>
                    <input type="number" name="stock" value="${book.stock}" required>
                </div>
                <div class="form-item">
                    <label>图片地址：</label>
                    <input type="text" name="image" value="${book.image}">
                </div>
                <div class="form-item">
                    <label>二级分类：</label>
                    <select name="secondTypeId" required>
                        <option value="">--请选择分类--</option>
                        <c:forEach items="${secondTypeList}" var="st">
                            <option value="${st.id}"
                                    <c:if test="${book.secondTypeId == st.id}">selected</c:if>
                            >${st.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-item">
                    <label>是否推荐：</label>
                    <div class="radio-group">
                        <input type="radio" name="isRecommend" value="1" id="rec1"
                               <c:if test="${book.isRecommend ==1}">checked</c:if>>
                        <label for="rec1">推荐</label>

                        <input type="radio" name="isRecommend" value="0" id="rec0"
                               <c:if test="${book.isRecommend ==0 || book == null}">checked</c:if>>
                        <label for="rec0">不推荐</label>
                    </div>
                </div>
                <button type="submit">保存</button>
            </form>
            <a class="back-link" href="${pageContext.request.contextPath}/admin/book/list">返回图书列表</a>
        </div>
    </div>
</div>

<script>
    let sel = document.getElementById("authorSel");
    let input = document.getElementById("newAuthorInput");

    sel.onchange = function () {
        if (this.value) {
            input.value = "";
        }
    }
    input.oninput = function () {
        if (this.value.trim()) {
            sel.value = "";
        }
    }

    // 提交校验：两个都空就拦截
    document.querySelector("form").onsubmit = function(){
        if(!sel.value && input.value.trim() === ""){
            alert("请选择已有作者，或者填写新作者名称！");
            return false;
        }
        return true;
    }
</script>
</body>
</html>
