import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/LoginCheck") // 访问路径和form的action一致
public class LoginCheck extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 0. 处理中文乱码
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // 1. 用 request.getParameter() 获取页面用户名、密码（重点）
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 简单判空
        if (username == null || password == null) {
            out.println("参数为空！");
            return;
        }

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // 2. JDBC 连接数据库
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/jdbc?useSSL=false&serverTimezone=UTC";
            conn = DriverManager.getConnection(url, "root", "Liumingyang001!");

            // 3. 先查用户名是否存在
            String sql1 = "SELECT * FROM tb_user WHERE username = ?";
            pstmt = conn.prepareStatement(sql1);
            pstmt.setString(1, username);
            rs = pstmt.executeQuery();

            if (!rs.next()) {
                // 不存在该用户名
                out.println("用户名不存在，程序结束");
                return;
            }

            // 4. 存在用户名，再对比密码
            String dbPwd = rs.getString("password");
            if (password.equals(dbPwd)) {
                out.println("登录成功！");
            } else {
                out.println("密码错误！");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("系统出错：" + e.getMessage());
        } finally {
            // 关闭资源
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}