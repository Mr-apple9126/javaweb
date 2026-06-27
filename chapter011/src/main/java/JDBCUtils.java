

import java.sql.*;

/**
 * JDBC 工具类
 * 功能：封装数据库连接获取、资源释放的公共方法，避免重复代码
 */
public class JDBCUtils {
    // 加载驱动，并建立数据库连接
    public static Connection getConnection() throws SQLException,
            ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String url = "jdbc:mysql://localhost:3306/jdbc?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai";
        String username = "root";
        String password = "Liumingyang001!";
        //获取数据库连接
        Connection conn = DriverManager.getConnection(url, username,
                password);
        return conn;
    }
    // 关闭 Statement 和 Connection 资源（没有结果集的情况）
    public static void release(Statement stmt, Connection conn) {
        if (stmt != null) {
            try {
                stmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            stmt = null;
        }
        if (conn != null) {
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            conn = null;
        }
    }
    //关闭 ResultSet、Statement、Connection 资源（有结果集的情况）
    public static void release(ResultSet rs, Statement stmt,
                               Connection conn){
        if (rs != null) {
            try {
                rs.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            rs = null;
        }
        // 调用已有的方法关闭 stmt 和 conn
        release(stmt, conn);
    }
}