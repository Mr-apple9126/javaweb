import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name="Servlet01",urlPatterns = "/Servlet01")
public class Servlet01 extends HttpServlet {
    public void init(){
        System.out.println("已完成初始化");
    }
    public void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("执行service");
    }
    public void destroy(){
        System.out.println("已完成销毁");
    }
}
