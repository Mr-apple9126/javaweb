import org.apache.commons.dbcp2.BasicDataSourceFactory;

import javax.sql.DataSource;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.util.Properties;

public class example02 {
    public static DataSource ds = null;
    static {
        Properties prop = new Properties();
        try {
            InputStream in = example02.class.getClassLoader().getResourceAsStream("dbcpconfig.properties");
prop.load(in);
ds= BasicDataSourceFactory.createDataSource(prop);
        }catch(Exception e){
            throw new ExceptionInInitializerError(e);
        }
    }
    public static void main(String[] args) throws Exception {
        Connection conn = ds.getConnection();
        DatabaseMetaData metaData = conn.getMetaData();
        System.out.println(metaData.getURL()+",UserName="+metaData.getUserName()+","+metaData.getDriverName()+","+metaData.getDriverName());
    }
}
