package model.bo;

import model.dao.CourseDao;
import model.dao.EnrollmentDao;
import model.dao.UserDao;
import exception.BusinessRuleException;
import exception.NotFoundException;
import model.bean.Course;
import model.bean.EligibilityResult;
import model.bean.EnrollResult;
import util.DbUtil;


public class EnrollmentService {
    private final CourseDao courseDao = new CourseDao();
    private final EnrollmentDao enrollmentDao = new EnrollmentDao();
    private final UserDao userDao = new UserDao();
    private final RoadmapService roadmapService = new RoadmapService();
    private final CoinService coinService = new CoinService();

    




    public EnrollResult enroll(long userId, long courseId) {
        try {
            return DbUtil.tx(c -> {
                if (!userDao.lockForUpdate(c, userId)) throw new NotFoundException("Không tìm thấy tài khoản");   
                Course course = courseDao.findById(c, courseId);
                if (course == null || !course.isPublished()) throw new NotFoundException("Khóa học không tồn tại hoặc chưa mở");

                if (enrollmentDao.exists(c, userId, courseId)) {
                    return EnrollResult.of(EnrollResult.ALREADY_ENROLLED, "Bạn đã đăng ký khóa học này rồi");
                }
                EligibilityResult check = roadmapService.canEnroll(c, userId, course);
                if (!check.isOk()) {
                    return EnrollResult.of(EnrollResult.BLOCKED, check.getReason());
                }
                if (!enrollmentDao.insert(c, userId, courseId)) {          
                    return EnrollResult.of(EnrollResult.ALREADY_ENROLLED, "Bạn đã đăng ký khóa học này rồi");
                }
                long cost = course.getCost();
                if (cost > 0) {
                    coinService.spend(c, userId, cost, "course_unlock", "course", courseId,
                            "course_unlock:" + courseId, "Mở khóa học: " + course.getTitle());
                }
                return EnrollResult.of(EnrollResult.ENROLLED, cost > 0
                        ? "Đã mở khóa và đăng ký khóa học (−" + cost + " xu)"
                        : "Đăng ký khóa học thành công");
            });
        } catch (BusinessRuleException e) {
            return EnrollResult.of(EnrollResult.BLOCKED, e.getMessage());   
        }
    }
}
