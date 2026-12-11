package model.bo;

import model.dao.CheckinDao;
import util.DbUtil;

import java.sql.Connection;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Set;




public class CheckinService {
    private final CheckinDao checkinDao = new CheckinDao();
    private final CoinService coinService = new CoinService();
    public static final int DAILY_CHECKIN_COINS = 0; 

    




    public static int getCoinMultiplier(int streakDays) {
        if (streakDays >= 3) return 3;
        if (streakDays >= 1) return 2;
        return 1;
    }

    
    public int[] streak(Connection c, long userId) throws SQLException {
        return checkinDao.streak(c, userId);
    }

    public int[] streak(long userId) {
        return DbUtil.read(c -> streak(c, userId));
    }

    public Set<LocalDate> recentDates(Connection c, long userId) throws SQLException {
        return checkinDao.recentDates(c, userId);
    }

    public Set<Integer> monthCheckedDays(long userId, int year, int month) {
        return DbUtil.read(c -> checkinDao.monthCheckedDays(c, userId, year, month));
    }

    public Set<LocalDate> recentDatesExtended(long userId, int daysBack) {
        return DbUtil.read(c -> checkinDao.recentDatesExtended(c, userId, daysBack));
    }

    



    public int[] ensureCheckedInToday(long userId) {
        return checkIn(userId);
    }

    



    public int[] checkIn(long userId) {
        return DbUtil.tx(c -> checkIn(c, userId));
    }

    public int[] checkIn(Connection c, long userId) throws SQLException {
        int[] res = checkinDao.recordCheckin(c, userId, DAILY_CHECKIN_COINS);
        int streak = res[0];
        int coins = res[1];
        int alreadyChecked = res[2];

        if (alreadyChecked == 0 && coins > 0) {
            LocalDate today = LocalDate.now(ZoneId.of("Asia/Ho_Chi_Minh"));
            String idKey = "checkin:" + userId + ":" + today;
            coinService.award(c, userId, coins, "checkin", "checkin", null, idKey,
                    "Điểm danh duy trì Day Streak (" + streak + " ngày liên tiếp)");
        }
        return res;
    }
}
