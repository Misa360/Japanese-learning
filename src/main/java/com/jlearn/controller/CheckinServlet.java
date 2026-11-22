package com.jlearn.controller;

import com.jlearn.service.CheckinService;
import com.jlearn.service.UserService;
import com.jlearn.util.Flash;
import com.jlearn.util.WebUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/**
 * F28: Điểm danh và lấy dữ liệu lịch Day Streak.
 * GET  /checkin, /reward/checkin, /api/streak-calendar
 * POST /checkin, /reward/checkin
 */
@WebServlet(name = "CheckinServlet", urlPatterns = {"/checkin", "/reward/checkin", "/api/streak-calendar"})
public class CheckinServlet extends BaseServlet {
    private final CheckinService checkinService = new CheckinService();
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long userId = requireUserId(req);
        String path = req.getServletPath();

        if ("/api/streak-calendar".equals(path) || WebUtil.wantsJson(req)) {
            LocalDate today = LocalDate.now(ZoneId.of("Asia/Ho_Chi_Minh"));
            int year = today.getYear();
            int month = today.getMonthValue();

            String yParam = req.getParameter("year");
            String mParam = req.getParameter("month");
            if (yParam != null && yParam.matches("^\\d{4}$")) {
                year = Integer.parseInt(yParam);
            }
            if (mParam != null && mParam.matches("^\\d{1,2}$")) {
                month = Integer.parseInt(mParam);
            }

            int[] streak = checkinService.streak(userId);
            Set<Integer> checkedDays = checkinService.monthCheckedDays(userId, year, month);

            Map<String, Object> res = new LinkedHashMap<>();
            res.put("ok", true);
            res.put("streakDays", streak[0]);
            res.put("checkedInToday", streak[1] == 1);
            res.put("year", year);
            res.put("month", month);
            res.put("todayDay", (year == today.getYear() && month == today.getMonthValue()) ? today.getDayOfMonth() : -1);
            res.put("checkedDays", checkedDays);

            WebUtil.writeJson(resp, 200, res);
            return;
        }

        // Forward to checkin view
        req.setAttribute("dashboard", userService.dashboard(userId));
        forward(req, resp, "reward/checkin.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        long userId = requireUserId(req);
        int[] result = checkinService.checkIn(userId);
        int streak = result[0];
        int coins = result[1];
        boolean already = result[2] == 1;

        if (WebUtil.wantsJson(req)) {
            Map<String, Object> body = new LinkedHashMap<>();
            body.put("ok", true);
            body.put("streakDays", streak);
            body.put("coinsEarned", coins);
            body.put("alreadyCheckedIn", already);
            WebUtil.writeJson(resp, 200, body);
            return;
        }

        if (already) {
            Flash.info(req, "Bạn đã điểm danh hôm nay rồi! Chuỗi học hiện tại: " + streak + " ngày.");
        } else {
            Flash.success(req, "Điểm danh thành công! Chuỗi " + streak + " ngày liên tiếp (+" + coins + " xu).");
        }
        WebUtil.redirect(req, resp, "/reward/coins");
    }
}
