package model.bo;

import model.dao.EnrollmentDao;
import model.dao.LessonDao;
import model.dao.ProgressDao;
import model.dao.UserDao;
import exception.ForbiddenException;
import exception.NotFoundException;
import model.bean.CompletionResult;
import model.bean.CourseProgress;
import model.bean.LessonContext;
import util.DbUtil;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;


public class ProgressService {
    
    public static final long LESSON_COMPLETE_COINS = 5L;

    private final ProgressDao progressDao = new ProgressDao();
    private final LessonDao lessonDao = new LessonDao();
    private final EnrollmentDao enrollmentDao = new EnrollmentDao();
    private final UserDao userDao = new UserDao();
    private final CoinService coinService = new CoinService();

    

    
    public Map<Long, CourseProgress> progressForCourses(Connection c, long userId, Collection<Long> courseIds)
            throws SQLException {
        Map<Long, int[]> totals = progressDao.totalsByCourse(c, userId, courseIds);
        Map<Long, CourseProgress> out = new HashMap<>();
        for (Long id : courseIds) {
            int[] t = totals.get(id);
            out.put(id, t == null ? CourseProgress.of(0, 0) : CourseProgress.of(t[0], t[1]));
        }
        return out;
    }

    public CourseProgress courseProgress(Connection c, long userId, long courseId) throws SQLException {
        return progressForCourses(c, userId, Collections.singletonList(courseId)).get(courseId);
    }

    public CourseProgress courseProgress(long userId, long courseId) {
        return DbUtil.read(c -> courseProgress(c, userId, courseId));
    }

    

    




    public CompletionResult completeLesson(long userId, long lessonId) {
        return DbUtil.tx(c -> {
            if (!userDao.lockForUpdate(c, userId)) throw new NotFoundException("Không tìm thấy tài khoản");   
            LessonContext lc = lessonDao.findContext(c, lessonId);
            if (lc == null || !lc.isPublished()) throw new NotFoundException("Không tìm thấy bài học");
            if (!enrollmentDao.exists(c, userId, lc.getCourseId())) {
                throw new ForbiddenException("Bạn cần đăng ký khóa học trước khi hoàn thành bài này");
            }

            progressDao.ensureRow(c, userId, lessonId);
            String status = progressDao.lockStatus(c, userId, lessonId);

            CompletionResult res = new CompletionResult();
            if (CourseProgress.LESSON_COMPLETED.equals(status)) {
                res.setAlreadyCompleted(true);
                res.setCoinsAwarded(0);
                res.setProgress(courseProgress(c, userId, lc.getCourseId()));
                return res;
            }

            progressDao.markCompleted(c, userId, lessonId);

            int[] streakInfo = new model.dao.CheckinDao().streak(c, userId);
            int streakDays = streakInfo[0];
            int multiplier = CheckinService.getCoinMultiplier(streakDays);
            long coinsToAward = LESSON_COMPLETE_COINS * multiplier;

            long coins = coinService.award(c, userId, coinsToAward, "lesson_complete", "lesson", lessonId,
                    "lesson_complete:" + lessonId, "Hoàn thành bài học (Thưởng nhân " + multiplier + "x từ Day Streak " + streakDays + " ngày)");

            CourseProgress cp = courseProgress(c, userId, lc.getCourseId());
            if (cp.isCompleted()) enrollmentDao.markCompletedIfNeeded(c, userId, lc.getCourseId());

            

            res.setAlreadyCompleted(false);
            res.setCoinsAwarded(coins);
            res.setMultiplier(multiplier);
            res.setProgress(cp);
            return res;
        });
    }
}
