import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/product")
public class ProductServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String productName = "智能音响";
        int price = 299;
        boolean onSale = true;
        request.setAttribute("productName", productName);
        request.setAttribute("price", price);
        request.setAttribute("onSale", onSale);
        request.getRequestDispatcher("product.jsp").forward(request, response);
    }
}
