import javax.servlet.Servlet;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet(name="Servlet01", urlPatterns = "/servlet01")
public class HelloWorldServlet implements Servlet {
    // 保存ServletConfig对象，避免getServletConfig返回null
    private ServletConfig config;

    @Override
    public void init(ServletConfig config) throws ServletException {
        this.config = config; // 关键：保存config对象
        System.out.println("Servlet01 init");
    }

    @Override
    public ServletConfig getServletConfig() {
        return this.config; // 不能返回null
    }

    @Override
    public void service(ServletRequest req, ServletResponse res) throws ServletException, IOException {
        System.out.println("Servlet01 service（处理客户端请求）");
    }

    @Override
    public String getServletInfo() {
        return "HelloWorldServlet 生命周期演示";
    }

    @Override
    public void destroy() {
        System.out.println("Servlet01 destroy");
    }
}