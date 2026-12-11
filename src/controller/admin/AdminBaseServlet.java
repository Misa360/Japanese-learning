package controller.admin;

import controller.BaseServlet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;





public abstract class AdminBaseServlet extends BaseServlet {

    protected void render(HttpServletRequest req, HttpServletResponse resp, String pageTitle, String activeNav, String view)
            throws ServletException, IOException {
        req.setAttribute("pageTitle", pageTitle);
        req.setAttribute("activeNav", activeNav);
        req.getRequestDispatcher("/WEB-INF/views/" + view).forward(req, resp);   
    }

    
    protected static boolean isForm(HttpServletRequest req) {
        String p = req.getPathInfo();
        return p != null && !p.isEmpty() && !"/".equals(p);
    }
}
