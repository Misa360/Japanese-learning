package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;








@WebServlet(name = "AdminVocabularyServlet", urlPatterns = {"/admin/vocabulary", "/admin/vocabulary/*"})
public class AdminVocabularyServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, isForm(req) ? "Biểu mẫu từ vựng" : "Kho từ vựng", "admin-vocabulary", isForm(req) ? "admin/vocabulary_form.jsp" : "admin/vocabulary_list.jsp");
    }
}
