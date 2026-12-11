package model.bo;

import model.dao.StudyLogDao;
import model.bean.HistoryPage;
import model.bean.Pager;
import util.DbUtil;


public class StudyStatsService {
    public static final int PAGE_SIZE = 20;
    private final StudyLogDao studyLogDao = new StudyLogDao();

    
    public HistoryPage history(long userId, int requestedPage) {
        return DbUtil.read(c -> {
            long total = studyLogDao.countHistory(c, userId);
            Pager pager = Pager.of(requestedPage, PAGE_SIZE, total);
            HistoryPage hp = new HistoryPage();
            hp.setPager(pager);
            hp.setItems(studyLogDao.history(c, userId, pager.getOffset(), pager.getSize()));
            return hp;
        });
    }

    
    public java.util.List<model.bean.HistoryItem> recentLessons(long userId, int limit) {
        return DbUtil.read(c -> studyLogDao.recentLessons(c, userId, limit));
    }
}
