package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;








@WebServlet(name = "AdminAuditServlet", urlPatterns = {"/admin/audit", "/admin/audit/*"})
public class AdminAuditServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, "Nhật ký hệ thống", "admin-audit", "admin/audit_log.jsp");
    }
}
