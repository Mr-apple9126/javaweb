package cn.itcast.untitled1.request;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name="RequestLineServlet",urlPatterns = "/RequestLineServlet")
public class RequestLineServlet extends HttpServlet {
    public void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html;charset=utf-8");
        PrintWriter out = resp.getWriter();
        out.println("geMethod:"+req.getMethod()+"<br/>");
        out.println("getRequestURI:"+req.getRequestURI()+"<br/>");
        out.println("QueryString:"+req.getQueryString()+"<br/>");
        out.println("getProtocol:"+req.getProtocol()+"<br/>");
        out.println("getContextPath:"+req.getContextPath()+"<br/>");
        out.println("getProtocol"+req.getProtocol()+"<br/>");
        out.println("getContextPath:"+req.getContextPath()+"<br/>");
        out.println("getPathInfo:"+req.getPathInfo()+"<br/>");
        out.println("getTranslated:"+req.getPathTranslated()+"<br/>");
        out.println("getServletPath:"+req.getServletPath()+"<br/>");


    }

}
