package com.jlearn.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.LinkedHashSet;
import java.util.Set;

/**
 * TOI THIEU cho dashboard (F06): chi DOC chuoi ngay diem danh. Ghi diem danh + cong xu la F28 (CheckinService) - nguoi phu trach F28 mo rong.
 * Ngay tinh theo mui gio cua session DB (Asia/Ho_Chi_Minh): CURDATE().
 */
public class CheckinDao {
    /** Ngày người học đã điểm danh trong khoảng 7 ngày gần nhất (theo ngày DB). */
    public Set<LocalDate> recentDates(Connection c, long userId) throws SQLException {
        String sql = "SELECT checkin_date FROM checkins WHERE user_id = ? "
                + "AND checkin_date BETWEEN DATE_SUB(CURDATE(), INTERVAL 6 DAY) AND CURDATE()";
        Set<LocalDate> dates = new LinkedHashSet<>();
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) dates.add(rs.getDate("checkin_date").toLocalDate());
            }
        }
        return dates;
    }

    /** Lấy tất cả ngày điểm danh trong một tháng cụ thể. */
    public Set<Integer> monthCheckedDays(Connection c, long userId, int year, int month) throws SQLException {
        String sql = "SELECT DAY(checkin_date) AS day_num FROM checkins WHERE user_id = ? "
                + "AND YEAR(checkin_date) = ? AND MONTH(checkin_date) = ?";
        Set<Integer> days = new LinkedHashSet<>();
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            ps.setInt(2, year);
            ps.setInt(3, month);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) days.add(rs.getInt("day_num"));
            }
        }
        return days;
    }

    /** Lấy tất cả các ngày đã điểm danh gần đây (tối đa 90 ngày). */
    public Set<LocalDate> recentDatesExtended(Connection c, long userId, int daysBack) throws SQLException {
        String sql = "SELECT checkin_date FROM checkins WHERE user_id = ? "
                + "AND checkin_date >= DATE_SUB(CURDATE(), INTERVAL ? DAY) ORDER BY checkin_date ASC";
        Set<LocalDate> dates = new LinkedHashSet<>();
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            ps.setInt(2, daysBack);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) dates.add(rs.getDate("checkin_date").toLocalDate());
            }
        }
        return dates;
    }

    /**
     * Ghi nhận điểm danh hôm nay nếu chưa có.
     * @return int[]{streakDays, coinsEarned, alreadyCheckedIn(1/0)}
     */
    public int[] recordCheckin(Connection c, long userId, int baseCoins) throws SQLException {
        // Kiểm tra xem hôm nay đã điểm danh chưa
        String checkSql = "SELECT streak_day, coins_earned FROM checkins WHERE user_id = ? AND checkin_date = CURDATE()";
        try (PreparedStatement ps = c.prepareStatement(checkSql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new int[]{rs.getInt("streak_day"), 0, 1}; // đã điểm danh rồi
                }
            }
        }

        // Lấy lần điểm danh gần nhất để tính streak tiếp nối
        int newStreak = 1;
        String prevSql = "SELECT streak_day, DATEDIFF(CURDATE(), checkin_date) AS days_ago FROM checkins "
                + "WHERE user_id = ? ORDER BY checkin_date DESC LIMIT 1";
        try (PreparedStatement ps = c.prepareStatement(prevSql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int daysAgo = rs.getInt("days_ago");
                    if (daysAgo == 1) {
                        newStreak = rs.getInt("streak_day") + 1;
                    }
                }
            }
        }

        int coins = baseCoins;
        // Thưởng thêm nếu đạt mốc 7 ngày, 14 ngày, 30 ngày
        if (newStreak % 7 == 0) {
            coins += 5;
        }

        String insertSql = "INSERT INTO checkins (user_id, checkin_date, coins_earned, streak_day) VALUES (?, CURDATE(), ?, ?)";
        try (PreparedStatement ps = c.prepareStatement(insertSql)) {
            ps.setLong(1, userId);
            ps.setInt(2, coins);
            ps.setInt(3, newStreak);
            ps.executeUpdate();
        }

        return new int[]{newStreak, coins, 0};
    }

    /** @return {streakDays, checkedInToday(0/1)}. Chuoi con "song" neu lan diem danh cuoi la hom nay hoac hom qua. */
    public int[] streak(Connection c, long userId) throws SQLException {
        String sql = "SELECT streak_day, DATEDIFF(CURDATE(), checkin_date) AS days_ago FROM checkins "
                + "WHERE user_id = ? ORDER BY checkin_date DESC LIMIT 1";
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setLong(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return new int[]{0, 0};
                int daysAgo = rs.getInt("days_ago");
                if (daysAgo == 0) return new int[]{rs.getInt("streak_day"), 1};
                if (daysAgo == 1) return new int[]{rs.getInt("streak_day"), 0};
                return new int[]{0, 0};
            }
        }
    }
}
