package com.jlearn.controller.admin;

import com.jlearn.model.Course;
import com.jlearn.model.LessonContext;
import com.jlearn.service.AdminService;
import com.jlearn.service.MediaService;
import com.jlearn.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;

/**
 * F35: Quản lý bài học trong khóa học.
 */
@WebServlet(name = "AdminLessonServlet", urlPatterns = {"/admin/lessons", "/admin/lessons/*"})
@MultipartConfig(maxFileSize = 250L * 1024 * 1024, maxRequestSize = 260L * 1024 * 1024, fileSizeThreshold = 1024 * 1024)
public class AdminLessonServlet extends AdminBaseServlet {
    private final AdminService adminService = new AdminService();
    private final MediaService mediaService = new MediaService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/new".equals(path)) {
            String courseIdStr = req.getParameter("course_id");
            long courseId = courseIdStr != null && !courseIdStr.isEmpty() ? Long.parseLong(courseIdStr) : 1L;
            Course course = adminService.course(courseId);
            req.setAttribute("course", course);
            req.setAttribute("chapters", adminService.courseChapters(courseId));
            LessonContext lc = new LessonContext();
            lc.setCourseId(courseId);
            req.setAttribute("lesson", lc);
            req.setAttribute("formAction", "/admin/lessons/new");
            render(req, resp, "Thêm bài học mới", "admin-courses", "admin/lesson_form.jsp");
            return;
        }

        if (path != null && !path.equals("/") && !path.isEmpty()) {
            boolean edit = path.endsWith("/edit");
            String idPart = path.substring(1, edit ? path.length() - 5 : path.length());
            try {
                long id = Long.parseLong(idPart);
                LessonContext lc = adminService.lessonContext(id);
                if (edit) {
                    req.setAttribute("lesson", lc);
                    req.setAttribute("chapters", adminService.courseChapters(lc.getCourseId()));
                    req.setAttribute("formAction", "/admin/lessons/" + id + "/edit");
                    render(req, resp, "Sửa bài học", "admin-courses", "admin/lesson_form.jsp");
                    return;
                }
                req.setAttribute("lesson", lc);
                req.setAttribute("materials", adminService.lessonMaterials(id));
                req.setAttribute("quizzes", adminService.lessonQuizzes(id));
                render(req, resp, lc.getTitle(), "admin-courses", "admin/lesson_detail.jsp");
                return;
            } catch (NumberFormatException ex) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
        }

        String courseIdParam = req.getParameter("course_id");
        if (courseIdParam != null && !courseIdParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/admin/courses/" + courseIdParam);
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/admin/courses");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getPathInfo();
        LessonContext lc = new LessonContext();

        try {
            if (path != null && !path.equals("/") && !path.isEmpty() && !"/new".equals(path)) {
                String idPart = path.endsWith("/edit") ? path.substring(1, path.length() - 5) : path.substring(1);
                lc.setLessonId(Long.parseLong(idPart));
            }

            lc.setTitle(req.getParameter("title"));
            String courseIdStr = req.getParameter("course_id");
            if (courseIdStr != null && !courseIdStr.isEmpty()) lc.setCourseId(Long.parseLong(courseIdStr));
            String chapterIdStr = req.getParameter("chapter_id");
            if (chapterIdStr != null && !chapterIdStr.isEmpty()) lc.setChapterId(Long.parseLong(chapterIdStr));
            String duration = req.getParameter("duration_seconds");
            lc.setDurationSeconds(duration == null || duration.isEmpty() ? 600 : Integer.parseInt(duration));
            lc.setPreview("true".equals(req.getParameter("is_preview")));
            lc.setLessonStatus(req.getParameter("status"));
            String lessonType = req.getParameter("lesson_type");
            lc.setLessonType(lessonType != null && !lessonType.trim().isEmpty() ? lessonType.trim() : "video");

            String videoUrl = req.getParameter("video_url");
            Part videoPart = null;
            try { videoPart = req.getPart("video_file"); } catch (Exception ignore) {}
            if (videoPart != null && videoPart.getSize() > 0) {
                try (InputStream in = videoPart.getInputStream()) {
                    String filename = mediaService.storeVideo(in, videoPart.getSubmittedFileName());
                    videoUrl = "/media/video/" + filename;
                }
            }

            String thumbnailUrl = null;
            Part thumbPart = null;
            try { thumbPart = req.getPart("thumbnail_file"); } catch (Exception ignore) {}
            if (thumbPart != null && thumbPart.getSize() > 0) {
                try (InputStream in = thumbPart.getInputStream()) {
                    String filename = mediaService.storeImage(in, thumbPart.getSubmittedFileName());
                    thumbnailUrl = "/media/thumbnail/" + filename;
                }
            }

            String customSlug = req.getParameter("slug");

            long lessonId = adminService.saveLesson(lc, videoUrl, thumbnailUrl, customSlug, WebUtil.userId(req));
            resp.sendRedirect(req.getContextPath() + "/admin/lessons/" + lessonId);
        } catch (Exception ex) {
            req.setAttribute("formError", ex.getMessage() != null ? ex.getMessage() : "Lỗi lưu bài học.");
            req.setAttribute("lesson", lc);
            if (lc.getCourseId() > 0) {
                req.setAttribute("chapters", adminService.courseChapters(lc.getCourseId()));
            }
            req.setAttribute("formAction", lc.getLessonId() > 0 ? "/admin/lessons/" + lc.getLessonId() + "/edit" : "/admin/lessons/new");
            render(req, resp, "Biểu mẫu bài học", "admin-courses", "admin/lesson_form.jsp");
        }
    }
}
