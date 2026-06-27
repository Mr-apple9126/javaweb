package servlet;

import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Enumeration;

public class TestServlet04 {
    @WebServlet(name="TestServlet04",urlPatterns = "/TestServlet04")
    public static class TestServlet04Servlet extends HttpServlet {
        public void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            resp.setContentType("text/html;charset=UTF-8");
            PrintWriter out = resp.getWriter();
            ServletContext context=this.getServletContext();
            Enumeration<String> paramNames=context.getInitParameterNames();
            out.println("all the paramNames and paramValue are following:");
            while (paramNames.hasMoreElements()) {
                String paramName=paramNames.nextElement();
                String value=context.getInitParameter(paramName);
                out.println(paramName+"="+value);
                out.println("<br />");
            }
        }
        public void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            this.doGet(req,resp);
        }
    }
}
