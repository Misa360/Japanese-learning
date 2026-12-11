package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;








@WebServlet(name = "AdminKanjiServlet", urlPatterns = {"/admin/kanji", "/admin/kanji/*"})
public class AdminKanjiServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, isForm(req) ? "Biểu mẫu Kanji" : "Kho Kanji", "admin-kanji", isForm(req) ? "admin/kanji_form.jsp" : "admin/kanji_list.jsp");
    }
}
