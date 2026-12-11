package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;








@WebServlet(name = "AdminRewardServlet", urlPatterns = {"/admin/rewards", "/admin/rewards/*"})
public class AdminRewardServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, isForm(req) ? "Biểu mẫu phần thưởng" : "Quản lý phần thưởng", "admin-rewards", isForm(req) ? "admin/reward_form.jsp" : "admin/reward_list.jsp");
    }
}
