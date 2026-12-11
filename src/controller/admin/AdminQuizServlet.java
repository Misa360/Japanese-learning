package controller.admin;

import model.bean.Quiz;
import model.bo.AdminService;
import model.bo.AdminQuizService;
import util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;












@WebServlet(name = "AdminQuizServlet", urlPatterns = {"/admin/quizzes", "/admin/quizzes/*"})
public class AdminQuizServlet extends AdminBaseServlet {
    private final AdminService adminService = new AdminService();
    private final AdminQuizService adminQuizService = new AdminQuizService();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String type = req.getParameter("type");
        String nav;
        String title;
        if ("jlpt_mock".equals(type)) { nav = "admin-jlpt"; title = "Đề thi thử JLPT"; }
        else if ("practice".equals(type)) { nav = "admin-practice"; title = "Đề luyện đề"; }
        else { nav = "admin-courses"; title = "Bài tập của bài học"; }
        if ("practice".equals(type)) {
            String path=req.getPathInfo();
            try {
                if(path==null||path.isEmpty()||"/".equals(path)){
                    req.setAttribute("quizzes",adminQuizService.practiceQuizzes());
                    render(req,resp,title,nav,"admin/quiz_list.jsp");return;
                }
                req.setAttribute("levels",adminQuizService.levels());
                if("/new".equals(path)){
                    Quiz q=new Quiz();q.setQuizType("practice");q.setStatus("draft");q.setShowAnswerMode("immediate");
                    req.setAttribute("quiz",q);req.setAttribute("formAction","/admin/quizzes/new?type=practice");
                    render(req,resp,"Tạo đề luyện",nav,"admin/practice_quiz_form.jsp");return;
                }
                String[] pathParts=path.substring(1).split("/");long id=Long.parseLong(pathParts[0]);
                Quiz q=adminQuizService.practiceQuiz(id);req.setAttribute("quiz",q);
                if(pathParts.length==2&&"edit".equals(pathParts[1])){
                    req.setAttribute("formAction","/admin/quizzes/"+id+"/edit?type=practice");
                    render(req,resp,"Sửa đề luyện",nav,"admin/practice_quiz_form.jsp");return;
                }
                if(pathParts.length!=1){resp.sendError(HttpServletResponse.SC_NOT_FOUND);return;}
                req.setAttribute("sections",adminQuizService.practiceSections(id));
                req.setAttribute("questions",adminQuizService.practiceQuestions(id));
                render(req,resp,q.getTitle(),nav,"admin/practice_quiz_detail.jsp");return;
            }catch(NumberFormatException ex){resp.sendError(HttpServletResponse.SC_NOT_FOUND);return;}
        }
        if ("lesson".equals(type)) {
            try {
                long lessonId = Long.parseLong(req.getParameter("lesson_id"));
                req.setAttribute("lesson", adminService.lessonContext(lessonId));
                String path = req.getPathInfo();
                if (path != null && path.startsWith("/")) {
                    if ("/new".equals(path)) {
                        Quiz q = new Quiz();
                        q.setLessonId(lessonId);
                        q.setStatus("published");
                        req.setAttribute("quiz", q);
                        req.setAttribute("formAction", "/admin/quizzes/new?type=lesson&lesson_id=" + lessonId);
                    } else {
                        Quiz q = adminService.quiz(Long.parseLong(path.substring(1)));
                        if (q.getLessonId() == null || q.getLessonId() != lessonId) {
                            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                            return;
                        }
                        req.setAttribute("quiz", q);
                        req.setAttribute("questions", adminService.quizQuestions(q.getId()));
                        req.setAttribute("formAction", "/admin/quizzes/" + q.getId() + "?type=lesson&lesson_id=" + lessonId);
                    }
                    render(req, resp, "Biểu mẫu bài tập", nav, "admin/quiz_form.jsp");
                    return;
                }
                req.setAttribute("quizzes", adminService.lessonQuizzes(lessonId));
                render(req, resp, title, nav, "admin/quiz_list.jsp");
            } catch (NumberFormatException ex) {
                resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
            }
            return;
        }
        if (isForm(req)) {
            render(req, resp, "Biểu mẫu đề", nav, "admin/quiz_form.jsp");
        } else {
            render(req, resp, title, nav, "admin/quiz_list.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException,IOException {
        req.setCharacterEncoding("UTF-8");
        if("practice".equals(req.getParameter("type"))){
            Quiz q=new Quiz();try{
                String id=req.getParameter("id");if(id!=null&&!id.isEmpty())q.setId(Long.parseLong(id));
                q.setTitle(req.getParameter("title"));q.setDescription(req.getParameter("description"));q.setJlptLevelId(Long.parseLong(req.getParameter("jlpt_level_id")));
                String time=req.getParameter("time_limit_seconds");q.setTimeLimitSeconds(time==null||time.isEmpty()?null:Integer.valueOf(time));
                String passing=req.getParameter("passing_score");q.setPassingScore(passing==null||passing.isEmpty()?null:new java.math.BigDecimal(passing));
                String attempts=req.getParameter("max_attempts");q.setMaxAttempts(attempts==null||attempts.isEmpty()?null:Integer.valueOf(attempts));
                String order=req.getParameter("sort_order");q.setSortOrder(order==null||order.isEmpty()?0:Integer.parseInt(order));q.setShuffleQuestions("true".equals(req.getParameter("shuffle_questions")));q.setStatus(req.getParameter("status"));
                adminQuizService.savePracticeQuiz(q,WebUtil.userId(req));
                resp.sendRedirect(req.getContextPath()+"/admin/quizzes/"+q.getId()+"?type=practice");
            }catch(NumberFormatException ex){resp.sendError(HttpServletResponse.SC_BAD_REQUEST,"Vui lòng nhập đúng dữ liệu số");}return;
        }
        Quiz q = new Quiz();
        try {
            String id = req.getParameter("id");
            if (id != null && !id.isEmpty()) q.setId(Long.parseLong(id));
            q.setLessonId(Long.parseLong(req.getParameter("lesson_id")));
            q.setTitle(req.getParameter("title"));
            q.setStatus(req.getParameter("status"));

            java.util.List<model.bean.Question> questions = new java.util.ArrayList<>();
            String[] qContents = req.getParameterValues("q_content");
            String[] qExps = req.getParameterValues("q_exp");
            String[] qIds = req.getParameterValues("q_id");

            if (qContents != null) {
                for (int i = 0; i < qContents.length; i++) {
                    String content = qContents[i];
                    if (content == null || content.trim().isEmpty()) continue;
                    model.bean.Question quest = new model.bean.Question();
                    if (qIds != null && i < qIds.length && qIds[i] != null && !qIds[i].isEmpty()) {
                        quest.setId(Long.parseLong(qIds[i]));
                    }
                    quest.setContent(content.trim());
                    if (qExps != null && i < qExps.length) quest.setExplanation(qExps[i]);

                    String[] choices = req.getParameterValues("choice_" + i);
                    String correctIdxStr = req.getParameter("correct_" + i);
                    int correctIdx = correctIdxStr != null && !correctIdxStr.isEmpty() ? Integer.parseInt(correctIdxStr) : 0;

                    java.util.List<model.bean.Answer> ansList = new java.util.ArrayList<>();
                    if (choices != null) {
                        for (int j = 0; j < choices.length; j++) {
                            if (choices[j] != null && !choices[j].trim().isEmpty()) {
                                model.bean.Answer a = new model.bean.Answer();
                                a.setContent(choices[j].trim());
                                a.setCorrect(j == correctIdx);
                                a.setSortOrder(j + 1);
                                ansList.add(a);
                            }
                        }
                    }
                    quest.setAnswers(ansList);
                    questions.add(quest);
                }
            }

            adminService.saveLessonQuizWithQuestions(q, questions, WebUtil.userId(req));
            resp.sendRedirect(req.getContextPath() + "/admin/lessons/" + q.getLessonId());
        } catch (Exception ex) {
            req.setAttribute("formError", ex.getMessage() != null ? ex.getMessage() : "Dữ liệu không hợp lệ");
            resp.sendRedirect(req.getContextPath() + "/admin/lessons/" + q.getLessonId());
        }
    }
}
