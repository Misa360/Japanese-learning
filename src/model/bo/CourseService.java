package model.bo;

import model.dao.ContentDao;
import model.dao.CourseDao;
import model.dao.EnrollmentDao;
import model.dao.LessonDao;
import model.dao.LevelDao;
import exception.NotFoundException;
import model.bean.Chapter;
import model.bean.Course;
import model.bean.CourseDetail;
import model.bean.CourseProgress;
import model.bean.LessonOutlineItem;
import util.DbUtil;

import java.util.HashMap;
import java.util.List;
import java.util.Map;


public class CourseService {
    private final CourseDao courseDao = new CourseDao();
    private final LevelDao levelDao = new LevelDao();
    private final LessonDao lessonDao = new LessonDao();
    private final ContentDao contentDao = new ContentDao();
    private final EnrollmentDao enrollmentDao = new EnrollmentDao();
    private final RoadmapService roadmapService = new RoadmapService();

    
    public List<Course> publishedCourses() {
        return DbUtil.read(courseDao::findPublished);
    }

    
    public List<Course> suggestedCourses(long userId) {
        return DbUtil.read(c -> {
            java.util.Set<Long> enrolled = enrollmentDao.enrolledCourseIds(c, userId);
            List<Course> suggestions = new java.util.ArrayList<>();
            for (Course course : courseDao.findPublished(c)) {
                if (!enrolled.contains(course.getId())) suggestions.add(course);
            }
            return suggestions;
        });
    }

    




    public CourseDetail getDetail(Long userId, boolean admin, long courseId) {
        return DbUtil.read(c -> {
            Course course = courseDao.findById(c, courseId);
            if (course == null || (!course.isPublished() && !admin)) throw new NotFoundException("Khóa học không tồn tại");

            boolean logged = userId != null;
            long uid = logged ? userId : 0L;

            CourseDetail d = new CourseDetail();
            d.setCourse(course);
            d.setLevel(levelDao.findById(c, course.getLevelId()));
            d.setLoggedIn(logged);

            List<Chapter> chapters = lessonDao.chapters(c, courseId);
            Map<Long, Chapter> byId = new HashMap<>();
            for (Chapter ch : chapters) byId.put(ch.getId(), ch);
            List<LessonOutlineItem> outline = lessonDao.outline(c, uid, courseId);
            int done = 0;
            for (LessonOutlineItem it : outline) {
                Chapter ch = byId.get(it.getChapterId());
                if (ch != null) ch.getLessons().add(it);
                if (it.isCompleted()) done++;
            }
            d.setChapters(chapters);
            d.setLessonCount(outline.size());
            d.setProgress(CourseProgress.of(outline.size(), done));
            d.setMaterials(contentDao.summariesByCourse(c, courseId));

            if (logged) {
                d.setEnrolled(enrollmentDao.exists(c, uid, courseId));
                d.setEligibility(roadmapService.canEnroll(c, uid, course));
            }
            return d;
        });
    }
}
