# AddressBookSystem

一个基于 `JSP + Servlet + JDBC + MySQL` 的通讯录系统，使用 Maven 打包为 `WAR` 部署到 Tomcat 10。

## 1. 环境要求

- JDK 11
- Maven 3.9+
- MySQL 8.x
- Tomcat 10.x

## 2. 初始化数据库

先在 MySQL 中执行：

```sql
CREATE DATABASE IF NOT EXISTS addressbook
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;
```

然后执行项目内的初始化脚本：

- `database/init.sql`

## 3. 修改数据库连接

编辑 `src/com/addressbook/util/DBUtil.java`：

- `URL`
- `USERNAME`
- `PASSWORD`

确保和你本机 MySQL 配置一致。

## 4. 构建项目

在项目根目录执行：

```bash
mvn clean package
```

构建成功后会生成：

- `target/AddressBookSystem-1.0-SNAPSHOT.war`

## 5. 部署与启动

将上面的 `war` 包部署到 Tomcat 10，启动后访问：

- `http://localhost:8080/AddressBookSystem-1.0-SNAPSHOT/`

默认欢迎页会跳到登录页面。

## 6. 常见问题

- **`mvn` 不是内部或外部命令**  
  说明 Maven 未安装或未加入 PATH，先修复环境变量。

- **`com.mysql.cj.jdbc.Driver` 找不到**  
  通常是依赖未下载成功，重新执行 `mvn clean package`。

- **数据库连接失败**  
  检查 MySQL 是否启动、数据库名是否为 `addressbook`、账号密码是否与 `DBUtil` 一致。

- **Tomcat 启动后 404**  
  检查部署的上下文路径是否为 `AddressBookSystem-1.0-SNAPSHOT`，以及是否使用 Tomcat 10。
