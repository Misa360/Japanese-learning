package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;








@WebServlet(name = "AdminGrammarServlet", urlPatterns = {"/admin/grammar", "/admin/grammar/*"})
public class AdminGrammarServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, isForm(req) ? "Biểu mẫu ngữ pháp" : "Kho ngữ pháp", "admin-grammar", isForm(req) ? "admin/grammar_form.jsp" : "admin/grammar_list.jsp");
    }
}
