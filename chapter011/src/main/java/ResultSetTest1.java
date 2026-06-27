import org.apache.commons.dbutils.handlers.BeanHandler;

public class ResultSetTest1 {
    public static void testBeanHandler() throws Exception{
        String sql = "select * from user where id = ?";
        User user = (User) BaseDao.query(sql, new BeanHandler<>(User.class), 1);

        System.out.print("id为1的User对象的name值为："+user.getName());
    }

    public static void main(String[] args) throws Exception {
        testBeanHandler();
    }
}