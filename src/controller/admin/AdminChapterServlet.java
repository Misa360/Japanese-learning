package controller.admin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;









@WebServlet(name = "AdminChapterServlet", urlPatterns = {"/admin/chapters", "/admin/chapters/*"})
public class AdminChapterServlet extends AdminBaseServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, isForm(req) ? "Biểu mẫu chương" : "Chương của khóa học", "admin-courses", isForm(req) ? "admin/chapter_form.jsp" : "admin/chapter_list.jsp");
    }
}
