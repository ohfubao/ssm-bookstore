# 📚 网上书城销售系统 (Online Bookstore)

这是一个基于 **SSM (Spring + SpringMVC + MyBatis)** 架构开发的网上书城实战项目。项目包含完整的前台商城展示与购物流程，以及后台的图书与订单管理功能。

## 🛠️ 技术栈
- **后端框架**：Spring 5.3.x、SpringMVC 5.3.x、MyBatis 3.5.x
- **数据库**：MySQL 8.0
- **连接池**：Druid
- **运行环境**：JDK 1.8、Tomcat 8.5/9.0、Maven 3.6+
- **前端技术**：JSP、JSTL、原生 CSS/JS

## ✨ 功能模块

### 👤 前台系统（面向普通用户）
- **用户模块**：用户注册、登录、注销。
- **图书展示**：首页新品推荐、按一级/二级分类浏览图书、查看图书详情。
- **购物车模块**：添加图书到购物车、修改购买数量、移除商品。
- **订单模块**：提交订单、查看我的订单、模拟扣减库存。

### 💻 后台系统（面向管理员）
- **权限控制**：基于 Session 的登录拦截，非管理员无法访问后台。
- **图书管理**：图书列表展示、新增图书、修改图书信息、删除图书。
- **订单管理**：查看所有用户订单、处理订单状态（发货/完成等）。

## 🗄️ 数据库设计
> **提示**：该项目共设计了 7 张核心数据表，包含用户、分类、图书、订单等。
> 核心表结构如下（可自行截图替换）：
> - `t_user`：用户表
> - `t_book`：图书表
> - `t_order`：订单主表
> - `t_order_detail`：订单详情表

## 🚀 快速开始 (How to Run)

### 1. 导入数据库
1. 打开 MySQL 客户端。
2. 创建数据库：`CREATE DATABASE bookstore DEFAULT CHARACTER SET utf8mb4;`
3. 导入项目 `docs/` 目录下的 `bookstore.sql` 文件，完成建表及初始数据插入。

### 2. 配置本地环境
1. 将项目克隆到本地：
   ```bash
   git clone https://github.com/你的用户名/你的仓库名.git

项目结构
bookstore
├── src/main/java
│   └── com.bookstore
│       ├── controller    # 控制层
│       ├── service       # 业务逻辑层
│       ├── mapper        # 持久层接口
│       └── pojo          # 实体类
├── src/main/resources
│   ├── mapper            # MyBatis SQL 映射文件
│   ├── applicationContext.xml # Spring 核心配置
│   ├── spring-mvc.xml    # SpringMVC 配置
│   └── jdbc.properties   # 数据库配置（已忽略）
├── src/main/webapp
│   ├── WEB-INF/jsp       # JSP 页面
│   ├── css / js / images # 静态资源
│   └── WEB-INF/web.xml   # Web 核心配置
└── pom.xml               # Maven 依赖配置

 
