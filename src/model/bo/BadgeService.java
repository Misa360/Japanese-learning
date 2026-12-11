package model.bo;

import model.dao.BadgeDao;
import model.bean.BadgeSummary;

import java.sql.Connection;
import java.sql.SQLException;





public class BadgeService {
    private final BadgeDao badgeDao = new BadgeDao();

    public BadgeSummary latest(Connection c, long userId) throws SQLException {
        return badgeDao.latest(c, userId);
    }
}
