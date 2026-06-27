package servlet;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet(name = "TestServlet02", urlPatterns = "/TestServlet02", loadOnStartup = 1)
public class TestServlet02 extends GenericServlet {
    public void init (ServletConfig config)throws ServletException{
        System.out.println("init method is called");
    }
    public void service(ServletRequest req, ServletResponse res) throws ServletException{
        System.out.println("HELLO WORLD");
    }
    public void destroy(){
        System.out.println("destroy method is called");
    }
}
