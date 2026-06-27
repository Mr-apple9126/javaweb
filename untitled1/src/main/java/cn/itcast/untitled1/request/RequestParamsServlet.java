package cn.itcast.untitled1.request;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name="RequestParamsServlet",urlPatterns = "/RequestParamsServlet")

public class RequestParamsServlet extends HttpServlet {
    public void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("utf-8");
        String name = req.getParameter("username");
        String password = req.getParameter("password");
        System.out.println("用户名" + name);
        System.out.println("密码" + password);
        String[] hobbies = req.getParameterValues("hobby");
        System.out.println("爱好");
        if (hobbies != null) {
            for (int i = 0; i < hobbies.length; i++) {
                System.out.print(hobbies[i] + "\t");
            }
        }
    }
    public void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
