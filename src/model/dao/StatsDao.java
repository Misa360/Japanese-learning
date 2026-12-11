package model.dao;

import model.bean.MyCourseItem;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;


public class StatsDao {

    
    public int completedLessons(Connection c, long userId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM lesson_progress lp JOIN lessons l ON l.id = lp.lesson_id AND l.status = 'published' "
                + "JOIN chapters ch ON ch.id = l.chapter_id JOIN courses co ON co.id = ch.course_id AND co.status = 'published' "
                + "WHERE lp.user_id = ? AND lp.status = 'completed'";
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

    
    public List<MyCourseItem> enrolledCourses(Connection c, long userId) throws SQLException {
        String sql = "SELECT co.id, co.title, co.thumbnail_path, co.description, co.is_free AS free, co.unlock_coins, "
                + "pr.title AS required_course_title, lv.code AS level_code, e.enrolled_at "
                + "FROM enrollments e JOIN courses co ON co.id = e.course_id AND co.status = 'published' "
                + "LEFT JOIN courses pr ON pr.id = co.required_course_id LEFT JOIN levels lv ON lv.id = co.level_id "
                + "WHERE e.user_id = ? AND e.status = 'active' "
                + "ORDER BY e.enrolled_at DESC, e.id DESC";
        List<MyCourseItem> out = new ArrayList<>();
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    MyCourseItem it = new MyCourseItem();
                    it.setCourseId(rs.getLong("id"));
                    it.setTitle(rs.getString("title"));
                    it.setThumbnailPath(rs.getString("thumbnail_path"));
                    it.setDescription(rs.getString("description"));
                    it.setFree(rs.getBoolean("free"));
                    it.setCost(rs.getLong("unlock_coins"));
                    it.setRequiredCourseTitle(rs.getString("required_course_title"));
                    it.setLevelCode(rs.getString("level_code"));
                    Timestamp ts = rs.getTimestamp("enrolled_at");
                    it.setEnrolledAt(ts == null ? null : new java.util.Date(ts.getTime()));
                    out.add(it);
                }
            }
        }
        return out;
    }
}
