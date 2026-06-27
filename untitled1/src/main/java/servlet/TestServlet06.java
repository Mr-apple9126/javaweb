package servlet;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name="TestServlet06",urlPatterns = "/TestServlet06")
public class TestServlet06 extends HttpServlet {
    public  void doGet(HttpServletRequest req, HttpServletResponse resp)
    throws ServletException, IOException {
        PrintWriter out = resp.getWriter();
        ServletContext context = this.getServletContext();
        String data = (String)context.getAttribute("data");
        out.println(data);
    }
    public void doPost(HttpServletRequest req, HttpServletResponse resp)
    throws ServletException, IOException {
        this.doGet(req, resp);
    }
}
