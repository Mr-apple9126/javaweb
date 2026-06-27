import java.sql.*;

public class Example01 {
    public static void main(String[] args) throws SQLException {
        Statement statement = null;
        ResultSet rs = null;
        Connection conn=null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url="jdbc:mysql://localhost:3306/team_collaboration?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai";
            String user="root";
            String password="Liumingyang001!";
            conn= DriverManager.getConnection(url,user,password);
            statement = conn.createStatement();
            String sql="select * from user";
            rs=statement.executeQuery(sql);
            System.out.println("id | name | password | email | birthday");
            while(rs.next()){
                int id=rs.getInt("id");
                String name=rs.getString("name");
                String pass=rs.getString("password");
                String email=rs.getString("email");
                Date birthday=rs.getDate("birthday");
                System.out.println(id+","+name+","+pass+","+email+","+birthday);
            }
        }catch (ClassNotFoundException e){
            e.printStackTrace();
        }finally {
            if(rs != null){
                try {
                    rs.close();
                } catch (SQLException e) {
                   e.printStackTrace();
                }
                rs = null;
            }
            if(statement != null){
                try {
                    statement.close();
                }catch (SQLException e){
                    e.printStackTrace();
                }
                statement = null;
            }
            if(conn != null){
                try {
                    conn.close();
                }catch (SQLException e){
                    e.printStackTrace();
                }
                conn = null;
            }
        }
    }
}
