import java.text.SimpleDateFormat;
import java.util.Date;

public class d {
    Date date=new Date();
    SimpleDateFormat sdf=new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    String today= sdf.format(date);
}
