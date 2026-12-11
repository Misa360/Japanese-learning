package controller;

import exception.NotFoundException;
import model.bean.CourseDetail;
import model.bean.EnrollResult;
import model.bean.NextLesson;
import model.bo.CourseService;
import model.bo.EnrollmentService;
import model.bo.LessonService;
import util.Flash;
import util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;






@WebServlet(name = "CourseServlet", urlPatterns = {"/courses", "/courses/*"})
public class CourseServlet extends BaseServlet {
    private static final Pattern ROUTE = Pattern.compile("^/(\\d{1,18})(?:/(enroll|continue))?$");

    private final CourseService courseService = new CourseService();
    private final EnrollmentService enrollmentService = new EnrollmentService();
    private final LessonService lessonService = new LessonService();
    private final model.dao.LevelDao levelDao = new model.dao.LevelDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String info = req.getPathInfo();
        if (info == null || "/".equals(info) || info.isEmpty()) {
            req.setAttribute("courses", courseService.publishedCourses());
            req.setAttribute("levels", util.DbUtil.read(levelDao::findAll));
            req.setAttribute("activeNav", "courses");
            forward(req, resp, "course/catalog.jsp");
            return;
        }
        if ("/favorites".equals(info)) {
            req.setAttribute("activeNav", "favorites");
            forward(req, resp, "user/favorite_videos.jsp");
            return;
        }
        Matcher m = ROUTE.matcher(info);
        if (!m.matches()) throw new NotFoundException();
        long courseId = Long.parseLong(m.group(1));
        String action = m.group(2);

        if (action == null) {
            CourseDetail detail = courseService.getDetail(WebUtil.userId(req), WebUtil.isAdmin(req), courseId);
            req.setAttribute("detail", detail);
            forward(req, resp, "course/detail.jsp");
        } else if ("continue".equals(action)) {
            doContinue(req, resp, courseId);
        } else {
            resp.setHeader("Allow", "POST");
            resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Matcher m = ROUTE.matcher(req.getPathInfo() == null ? "" : req.getPathInfo());
        if (!m.matches() || !"enroll".equals(m.group(2))) throw new NotFoundException();
        long courseId = Long.parseLong(m.group(1));

        EnrollResult r = enrollmentService.enroll(requireUserId(req), courseId);
        if (EnrollResult.ENROLLED.equals(r.getStatus())) Flash.success(req, r.getMessage());
        else if (EnrollResult.ALREADY_ENROLLED.equals(r.getStatus())) Flash.info(req, r.getMessage());
        else Flash.error(req, r.getMessage());
        WebUtil.redirect(req, resp, "/courses/" + courseId);
    }

    private void doContinue(HttpServletRequest req, HttpServletResponse resp, long courseId) throws IOException {
        NextLesson next = lessonService.nextLesson(requireUserId(req), courseId);
        switch (next.getKind()) {
            case NextLesson.NOT_ENROLLED:
                Flash.error(req, "Bạn chưa đăng ký khóa học này");
                WebUtil.redirect(req, resp, "/courses/" + courseId);
                break;
            case NextLesson.NO_LESSONS:
                Flash.info(req, "Khóa học này chưa có bài học nào");
                WebUtil.redirect(req, resp, "/courses/" + courseId);
                break;
            case NextLesson.ALL_DONE:
                Flash.success(req, "Bạn đã hoàn thành khóa học");
                WebUtil.redirect(req, resp, "/learn/" + next.getLessonId());
                break;
            default:
                WebUtil.redirect(req, resp, "/learn/" + next.getLessonId());
        }
    }
}
