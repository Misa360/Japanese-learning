<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Lịch sử học tập" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>
<main class="jl-container jl-user-layout jl-history-page">
  <section class="jl-history-content" aria-labelledby="history-title">
    <header class="jl-history-heading">
      <span class="jl-history-heading-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24"><path d="M4 5.5h16M4 10h16M4 14.5h10M4 19h10"/><path d="M3 3.5h18v17H3z"/></svg>
      </span>
      <div>
        <h1 id="history-title">Lịch sử học tập</h1>
        <p>Theo dõi các bài học bạn đã học</p>
      </div>
    </header>

    <section class="jl-history-records" aria-label="Danh sách lịch sử">
      <c:if test="${historyTab == 'lesson'}">
        <div class="jl-history-filters">
          <label class="jl-history-search" for="history-search">
            <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7.5"/><path d="m16.5 16.5 4 4"/></svg>
            <input id="history-search" type="search" placeholder="Tìm theo tên bài học hoặc khóa học" autocomplete="off">
          </label>
          <label class="jl-history-level" for="history-level">
            <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 5h16l-6.5 7.5v5l-3 1v-6L4 5Z"/></svg>
            <select id="history-level">
              <option value="all">Tất cả cấp độ</option>
              <option value="N5">N5</option><option value="N4">N4</option><option value="N3">N3</option><option value="N2">N2</option><option value="N1">N1</option>
            </select>
          </label>
        </div>
      </c:if>

      <div class="jl-history-table-wrap">
        <c:choose>
          <c:when test="${historyTab == 'lesson' and not empty history.items}">
            <div class="jl-scroll">
              <table class="jl-history-table" id="history-table">
                <thead><tr><th scope="col">STT</th><th scope="col">Tên bài học</th><th scope="col">Khóa học</th><th scope="col">Cấp độ</th><th scope="col">Thời lượng</th><th scope="col">Ngày học</th></tr></thead>
                <tbody>
                  <c:forEach var="h" items="${history.items}" varStatus="loop">
                    <tr class="jl-history-row" data-level="<c:out value='${h.levelCode}'/>" data-search="<c:out value='${h.lessonTitle} ${h.courseTitle}'/>">
                      <td><c:out value="${(history.pager.page - 1) * history.pager.size + loop.index + 1}"/></td>
                      <td><a href="${ctx}/learn/${h.lessonId}"><c:out value="${h.lessonTitle}"/></a></td>
                      <td><a href="${ctx}/courses/${h.courseId}"><c:out value="${h.courseTitle}"/></a></td>
                      <td><span class="jl-history-level-tag"><c:out value="${empty h.levelCode ? '—' : h.levelCode}"/></span></td>
                      <td><fmt:formatNumber value="${h.durationSeconds / 60}" maxFractionDigits="0"/> phút</td>
                      <td><fmt:formatDate value="${h.loggedAt}" pattern="dd/MM/yyyy HH:mm"/></td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
            <div class="jl-history-empty" id="history-filter-empty" hidden>
              <span class="jl-history-empty-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4zM8 9h8M8 13h5"/></svg></span>
              <p>Không tìm thấy bài học phù hợp</p>
            </div>
            <jsp:include page="/WEB-INF/views/partials/pagination.jsp"/>
          </c:when>
          <c:when test="${historyTab == 'lesson'}">
            <div class="jl-history-empty" role="status">
              <span class="jl-history-empty-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4zM8 9h8M8 13h5"/></svg></span>
              <h2>Bạn chưa học bài nào</h2>
              <p>Lịch sử học sẽ xuất hiện ở đây sau khi bạn bắt đầu một bài học.</p>
              <a href="${ctx}/courses" class="jl-history-start">Khám phá khóa học</a>
            </div>
          </c:when>
          <c:otherwise>
            <div class="jl-history-empty" role="status">
              <span class="jl-history-empty-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 5h16v14H4zM8 9h8M8 13h5"/></svg></span>
              <h2>Chưa có lịch sử ở mục này</h2>
              <p>Khi bạn hoàn thành bài làm, kết quả sẽ được lưu tại đây.</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </section>
  </section>
</main>
<script>
(() => {
  const search = document.getElementById('history-search');
  const level = document.getElementById('history-level');
  if (!search || !level) return;
  const rows = [...document.querySelectorAll('.jl-history-row')];
  const empty = document.getElementById('history-filter-empty');
  const filter = () => {
    const query = search.value.trim().toLocaleLowerCase('vi');
    let visible = 0;
    rows.forEach(row => {
      const matches = (!query || row.dataset.search.toLocaleLowerCase('vi').includes(query)) &&
        (level.value === 'all' || row.dataset.level === level.value);
      row.hidden = !matches;
      if (matches) visible++;
    });
    empty.hidden = visible > 0;
  };
  search.addEventListener('input', filter);
  level.addEventListener('change', filter);
})();
</script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
