请将 MySQL JDBC 驱动 jar 放到本目录，例如：

mysql-connector-java-5.1.49.jar

如果使用 MySQL Connector/J 8，也可以放入 mysql-connector-j-8.x.x.jar。
项目代码兼容 Java 8，DBUtil 会优先加载 com.mysql.cj.jdbc.Driver，找不到时自动尝试 com.mysql.jdbc.Driver。
