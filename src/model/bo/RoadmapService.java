package model.bo;

import model.dao.CourseDao;
import model.dao.EnrollmentDao;
import model.dao.LevelDao;
import model.bean.Course;
import model.bean.CourseCard;
import model.bean.CourseProgress;
import model.bean.EligibilityResult;
import model.bean.Level;
import model.bean.LevelBlock;
import util.DbUtil;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;


public class RoadmapService {
    private final LevelDao levelDao = new LevelDao();
    private final CourseDao courseDao = new CourseDao();
    private final EnrollmentDao enrollmentDao = new EnrollmentDao();
    private final ProgressService progressService = new ProgressService();
    private final CoinService coinService = new CoinService();

    
    public List<LevelBlock> buildRoadmap(Long userId) {
        return DbUtil.read(c -> {
            boolean logged = userId != null;
            long uid = logged ? userId : 0L;

            List<Level> levels = levelDao.findAll(c);
            List<Course> courses = courseDao.findPublished(c);
            Set<Long> enrolled = logged ? enrollmentDao.enrolledCourseIds(c, uid) : Collections.<Long>emptySet();
            long balance = logged ? coinService.getBalance(c, uid) : 0L;

            Set<Long> ids = new LinkedHashSet<>();           
            for (Course co : courses) {
                ids.add(co.getId());
                if (co.getRequiredCourseId() != null) ids.add(co.getRequiredCourseId());
            }
            Map<Long, CourseProgress> progress = progressService.progressForCourses(c, uid, ids);

            Map<Long, LevelBlock> byLevel = new HashMap<>();
            List<LevelBlock> blocks = new ArrayList<>();
            for (Level lv : levels) {
                LevelBlock b = new LevelBlock();
                b.setLevel(lv);
                byLevel.put(lv.getId(), b);
                blocks.add(b);
            }
            for (Course co : courses) {
                LevelBlock b = byLevel.get(co.getLevelId());
                if (b == null) continue;
                CourseCard card = new CourseCard();
                card.setCourse(co);
                card.setProgress(progress.get(co.getId()));
                if (logged) {
                    boolean isEnrolled = enrolled.contains(co.getId());
                    card.setEnrolled(isEnrolled);
                    boolean requiredDone = requiredDone(co, progress);
                    card.setEligibility(evaluate(co, isEnrolled, requiredDone, balance));
                }
                b.getCourses().add(card);
            }
            return blocks;
        });
    }

    private static boolean requiredDone(Course co, Map<Long, CourseProgress> progress) {
        if (co.getRequiredCourseId() == null) return true;
        CourseProgress p = progress.get(co.getRequiredCourseId());
        return p != null && p.isCompleted();
    }

    
    public EligibilityResult canEnroll(Connection c, long userId, Course course) throws SQLException {
        boolean enrolled = enrollmentDao.exists(c, userId, course.getId());
        boolean requiredDone = course.getRequiredCourseId() == null
                || progressService.courseProgress(c, userId, course.getRequiredCourseId()).isCompleted();
        long balance = course.getCost() > 0 ? coinService.getBalance(c, userId) : 0L;
        return evaluate(course, enrolled, requiredDone, balance);
    }

    
    public static EligibilityResult evaluate(Course course, boolean enrolled, boolean requiredDone, long balance) {
        long cost = course.getCost();
        if (!course.isPublished()) {
            return EligibilityResult.of(false, EligibilityResult.NOT_AVAILABLE, "Khóa học chưa mở", cost);
        }
        if (enrolled) {
            return EligibilityResult.of(false, EligibilityResult.ALREADY_ENROLLED, "Bạn đã đăng ký khóa học này", cost);
        }
        if (!requiredDone) {
            String name = course.getRequiredCourseTitle() == null ? "tiên quyết" : "«" + course.getRequiredCourseTitle() + "»";
            return EligibilityResult.of(false, EligibilityResult.REQUIRED_COURSE,
                    "Cần hoàn thành khóa " + name + " trước", cost);
        }
        if (cost > 0 && balance < cost) {
            return EligibilityResult.of(false, EligibilityResult.NOT_ENOUGH_COINS,
                    "Cần " + cost + " xu để mở khóa (bạn đang có " + balance + " xu)", cost);
        }
        return EligibilityResult.of(true, EligibilityResult.OK, "", cost);
    }
}
