package com.jlearn.controller;

import com.jlearn.model.Quiz;
import com.jlearn.model.QuizResult;
import com.jlearn.service.QuizService;
import com.jlearn.util.CsrfTokens;
import com.jlearn.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Enumeration;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Quản lý làm quiz / bài kiểm tra trắc nghiệm.
 * GET  /practice/quiz/{id}
 * POST /practice/quiz/{id}
 */
@WebServlet(name = "QuizServlet", urlPatterns = {"/practice/quiz", "/practice/quiz/*", "/quiz", "/quiz/*"})
public class QuizServlet extends BaseServlet {
    private final QuizService quizService = new QuizService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        requireUserId(req);
        long quizId = parseQuizId(req);
        if (quizId <= 0) {
            quizId = 1;
        }

        Quiz quiz = quizService.getQuizWithQuestions(quizId);
        req.setAttribute("quiz", quiz);
        req.setAttribute("csrfToken", CsrfTokens.getOrCreate(req.getSession()));
        forward(req, resp, "practice/quiz.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long userId = requireUserId(req);
        long quizId = parseQuizId(req);
        if (quizId <= 0) {
            String formQuizId = req.getParameter("quiz_id");
            if (formQuizId != null && formQuizId.matches("^\\d+$")) {
                quizId = Long.parseLong(formQuizId);
            } else {
                quizId = 1;
            }
        }

        Map<Long, Long> answers = new LinkedHashMap<>();
        Enumeration<String> paramNames = req.getParameterNames();
        while (paramNames.hasMoreElements()) {
            String name = paramNames.nextElement();
            if (name.startsWith("q_")) {
                try {
                    long questionId = Long.parseLong(name.substring(2));
                    String val = req.getParameter(name);
                    if (val != null && !val.isEmpty()) {
                        long answerId = Long.parseLong(val);
                        answers.put(questionId, answerId);
                    }
                } catch (NumberFormatException ignored) {}
            }
        }

        QuizResult result = quizService.submitQuiz(userId, quizId, answers);
        req.setAttribute("result", result);
        req.setAttribute("quiz", result.getQuiz());
        forward(req, resp, "practice/quiz_result.jsp");
    }

    private long parseQuizId(HttpServletRequest req) {
        String pathInfo = req.getPathInfo();
        if (pathInfo != null && pathInfo.length() > 1) {
            String raw = pathInfo.substring(1);
            int slash = raw.indexOf('/');
            if (slash >= 0) raw = raw.substring(0, slash);
            try {
                return Long.parseLong(raw);
            } catch (NumberFormatException ignored) {}
        }
        String idParam = req.getParameter("id");
        if (idParam != null && idParam.matches("^\\d+$")) {
            return Long.parseLong(idParam);
        }
        return 0;
    }
}
