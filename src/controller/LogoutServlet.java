package controller;

import util.Flash;
import util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;


@WebServlet(name = "LogoutServlet", urlPatterns = "/logout")
public class LogoutServlet extends BaseServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession old = req.getSession(false);
        if (old != null) old.invalidate();                      
        Flash.success(req, "Bạn đã đăng xuất");                 
        WebUtil.redirect(req, resp, "/login");
    }
}
