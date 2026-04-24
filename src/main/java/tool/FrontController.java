package tool;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("*.action")
public class FrontController extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, java.io.IOException {

        try {
            String path = request.getServletPath().substring(1);
            String name = path.replace(".action", "Action");

            String className = "scoremanager.main." + name;

            Action action = (Action)Class.forName(className).getDeclaredConstructor().newInstance();

            String forward = action.execute(request, response);

            request.getRequestDispatcher(forward).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, java.io.IOException {
        doGet(request, response);
    }
}