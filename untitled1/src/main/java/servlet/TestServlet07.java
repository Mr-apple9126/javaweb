package servlet;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.util.Properties;
@WebServlet(name="TestServlet07",urlPatterns = "/TestServlet07")
public class TestServlet07 extends HttpServlet {
    public void  doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        ServletContext context=this.getServletContext();
        PrintWriter out = response.getWriter();
        InputStream in = getClass().getClassLoader().getResourceAsStream("itcast.properties");
        Properties pros=new Properties();
        pros.load(in);
        out.println("Company"+pros.getProperty("Company")+"<br />");
        out.println("address"+pros.getProperty("Address")+"<br />");
            }
            public void  doPost(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
                doGet(request,response);
                }
}
