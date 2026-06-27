import org.apache.commons.dbcp2.BasicDataSource;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DatabaseMetaData;

public class example01 {
    public static DataSource ds=null;
static {
    BasicDataSource bds = new BasicDataSource();
    bds.setDriverClassName("com.mysql.jdbc.Driver");
    bds.setUrl("jdbc:mysql://localhost:3306/team_collaboration?useUnicode=true&characterEncoding=utf-8&useSSL=false&serverTimezone=Asia/Shanghai");
    bds.setUsername("root");
    bds.setPassword("Liumingyang001!");
    bds.setInitialSize(5);
    ds = bds;
}
public static void main(String[] args) {
    Connection conn=ds.getConnection();
    DatabaseMetaData metaData=conn.getMetaData();
    System.out.println(metaData.getURL()+",UnerName="+metaData.getUserName()+","+metaData.getDriverName());

}
}
