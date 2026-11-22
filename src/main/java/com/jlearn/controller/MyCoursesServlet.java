package com.jlearn.controller;

import com.jlearn.service.CourseService;
import com.jlearn.service.StudyStatsService;
import com.jlearn.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/** F07: GET /my-courses?status=not_started|in_progress|completed */
@WebServlet(name = "MyCoursesServlet", urlPatterns = "/my-courses")
public class MyCoursesServlet extends BaseServlet {
    private final UserService userService = new UserService();
    private final CourseService courseService = new CourseService();
    private final StudyStatsService statsService = new StudyStatsService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long uid = requireUserId(req);
        String status = UserService.normalizeFilter(req.getParameter("status"));
        req.setAttribute("courses", userService.myCourses(uid, status));
        req.setAttribute("suggestedCourses", courseService.suggestedCourses(uid));
        req.setAttribute("recentLessons", statsService.history(uid, 1).getItems());
        req.setAttribute("filter", status);
        req.setAttribute("activeNav", "my-courses");
        forward(req, resp, "user/my_courses.jsp");
    }
}
