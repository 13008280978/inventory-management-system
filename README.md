# 商品库存管理系统

这是一个用于 JSP 程序设计大作业的商品库存管理系统，采用 JSP + Servlet + JavaBean + JDBC 的 MVC 分层结构，代码兼容 Java 8，可直接作为 Eclipse Dynamic Web Project 导入。

## 功能模块

- 登录与退出：支持管理员、仓库人员两类用户。
- 商品管理：商品新增、编辑、下架、按名称/编号/类别/状态/低库存查询。
- 库存管理：入库、出库、盘点调整，自动写入出入库记录。
- 库存预警：首页统计低库存商品，商品列表用颜色标识库存状态。
- 用户管理：管理员可新增管理员或仓库人员。
- 页面美化与校验：统一 CSS 风格，使用 JavaScript 抵御空值、非法数字等误输入。

## 默认账号

- 管理员：admin / admin123
- 仓库人员：staff / staff123

## Eclipse 导入步骤

1. 打开 Eclipse，选择 `File -> Import -> Existing Projects into Workspace`。
2. 选择当前目录 `JSP程序设计--大作业要求与评分标准(1)`，导入项目 `InventoryManagementSystem`。
3. 配置 Apache Tomcat 8.5 或 9。若 Eclipse 提示找不到运行时，在项目属性 `Targeted Runtimes` 中重新勾选本机 Tomcat。
4. 将 MySQL 驱动 jar 放入 `WebContent/WEB-INF/lib`。
5. 在 MySQL 中执行 `database/inventory_db.sql`。
6. 如本机 MySQL 密码不是 `123456`，修改 `src/com/inventory/util/DBUtil.java` 中的 `USERNAME` 和 `PASSWORD`。
7. 右键项目，选择 `Run As -> Run on Server`。

## 数据库文件

数据库脚本位于：

`database/inventory_db.sql`

脚本会创建：

- `users` 用户表
- `products` 商品表
- `stock_records` 出入库记录表

## 项目结构

```text
src/com/inventory/model      JavaBean 实体
src/com/inventory/dao        JDBC 数据访问层
src/com/inventory/servlet    Servlet 控制层
src/com/inventory/filter     登录过滤器
src/com/inventory/util       数据库和请求工具
WebContent                   JSP、CSS、JS、WEB-INF
database                     MySQL 初始化脚本
```

## 作业要求对应说明

- JSP 页面数量超过 3 个：登录、首页、商品管理、商品表单、出入库、用户管理、错误页。
- 数据库表数量超过 1 张：用户表、商品表、出入库记录表。
- 至少两种用户：管理员和仓库人员。
- 使用 JSP 表单提交、超链接、request、session、转发、重定向、Servlet、JavaBean、JDBC。
- 使用 MVC 三层架构：Servlet 控制请求，DAO 操作数据库，JavaBean 封装数据，JSP 展示页面。
