package controller;

import exception.AppException;
import exception.DataAccessException;
import model.bo.UserService;
import util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;


public abstract class BaseServlet extends HttpServlet {
    private static final Logger LOG = Logger.getLogger(BaseServlet.class.getName());
    private final UserService userService = new UserService();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            super.service(req, resp);
        } catch (AppException e) {
            if (e.getStatus() == HttpServletResponse.SC_UNAUTHORIZED) WebUtil.rejectUnauthenticated(req, resp);
            else WebUtil.reject(req, resp, e.getStatus(), e.getMessage());
        } catch (DataAccessException e) {
            LOG.log(Level.SEVERE, "Loi co so du lieu", e);
            WebUtil.reject(req, resp, HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Hệ thống đang gặp sự cố, vui lòng thử lại sau");
        }
    }

    protected void forward(HttpServletRequest req, HttpServletResponse resp, String view) throws ServletException, IOException {
        Long userId = WebUtil.userId(req);
        if (userId != null) {
            try {
                if (!WebUtil.isAdmin(req)) {
                    new model.bo.CheckinService().ensureCheckedInToday(userId);
                }
            } catch (Exception ignored) {
            }
            if (req.getAttribute("sidebarSummary") == null) {
                req.setAttribute("sidebarSummary", userService.sidebarSummary(userId));
            }
        }
        req.getRequestDispatcher("/WEB-INF/views/" + view).forward(req, resp);
    }

    protected long requireUserId(HttpServletRequest req) {
        Long uid = WebUtil.userId(req);       
        if (uid == null) throw new exception.UnauthorizedException();
        return uid;
    }
}
