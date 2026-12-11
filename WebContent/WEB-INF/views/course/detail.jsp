<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="isAdmin" value="${fn:toLowerCase(sessionScope.role) == 'admin'}"/>
<c:set var="course" value="${detail.course}"/>
<c:set var="pageTitle" value="${course.title}" scope="request"/>
<c:set var="activeNav" value="courses" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-course-detail-page">
  <nav class="jl-course-breadcrumb" aria-label="Đường dẫn">
    <a href="${ctx}/courses">Khóa học</a>
    <span aria-hidden="true">›</span>
    <c:if test="${not empty detail.level}"><span><c:out value="${detail.level.code}"/></span><span aria-hidden="true">›</span></c:if>
    <span class="is-current"><c:out value="${course.title}"/></span>
  </nav>

  <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>

  <c:if test="${course.status != 'published'}">
    <p class="jl-flash jl-flash-info">Khóa học chưa công khai (chỉ quản trị viên xem được).</p>
  </c:if>

  <section class="jl-roadmap-hero" aria-labelledby="course-title">
    <div class="jl-roadmap-hero-copy">
      <span class="jl-roadmap-eyebrow">JLEARN NIHONGO · KHÓA HỌC<c:if test="${not empty detail.level}"> · <c:out value="${detail.level.code}"/></c:if></span>
      <h1 id="course-title"><c:out value="${course.title}"/></h1>
      <p><c:choose><c:when test="${not empty course.description}"><c:out value="${course.description}"/></c:when><c:otherwise>Khám phá nội dung học tập và bắt đầu chinh phục cấp độ tiếng Nhật tiếp theo.</c:otherwise></c:choose></p>
      <a class="jl-roadmap-hero-link" href="#course-curriculum">Xem chương trình học <span aria-hidden="true">↓</span></a>
    </div>
    <div class="jl-roadmap-hero-art" aria-hidden="true">
      <span class="jl-roadmap-orbit jl-roadmap-orbit-one"></span>
      <span class="jl-roadmap-orbit jl-roadmap-orbit-two"></span>
      <span class="jl-roadmap-japanese">日本語</span>
      <span class="jl-roadmap-book"><span>あ</span><small>HỌC TỪNG BƯỚC</small></span>
    </div>
  </section>

  <div class="jl-course-detail-grid">
    <section class="jl-course-curriculum" id="course-curriculum" aria-labelledby="curriculum-title">
      <header class="jl-course-section-heading">
        <div>
          <span class="jl-course-section-kicker">NỘI DUNG HỌC</span>
          <h2 id="curriculum-title">Chương trình khóa học</h2>
        </div>
        <span class="jl-course-section-count"><c:out value="${detail.lessonCount}"/> bài</span>
      </header>

      <c:choose>
        <c:when test="${empty detail.chapters}">
          <div class="jl-course-empty"><span aria-hidden="true">▤</span><strong>Khóa học đang được chuẩn bị</strong><p>Chương trình học sẽ sớm được cập nhật.</p></div>
        </c:when>
        <c:otherwise>
          <div class="jl-course-chapter-list">
            <c:forEach var="ch" items="${detail.chapters}" varStatus="chapterStatus">
              <article class="jl-course-chapter">
                <header class="jl-course-chapter-heading">
                  <span class="jl-course-chapter-number"><fmt:formatNumber value="${chapterStatus.count}" minIntegerDigits="2"/></span>
                  <div class="jl-course-chapter-copy">
                    <h3><c:out value="${ch.title}"/></h3>
                    <c:if test="${not empty ch.description}"><p><c:out value="${ch.description}"/></p></c:if>
                  </div>
                  <span class="jl-course-chapter-count"><c:out value="${fn:length(ch.lessons)}"/> bài</span>
                </header>

                <c:choose>
                  <c:when test="${empty ch.lessons}"><p class="jl-course-no-lessons">Chưa có bài học trong chương này.</p></c:when>
                  <c:otherwise>
                    <ul class="jl-course-lesson-list">
                      <c:forEach var="ls" items="${ch.lessons}">
                        <li class="jl-course-lesson ${ls.status == 'completed' ? 'is-completed' : ''} ${ls.status == 'in_progress' ? 'is-in-progress' : ''}">
                          <span class="jl-course-lesson-icon" aria-hidden="true"><c:choose><c:when test="${ls.status == 'completed'}">✓</c:when><c:when test="${ls.lessonType == 'quiz'}">✎</c:when><c:otherwise>▶</c:otherwise></c:choose></span>
                          <div class="jl-course-lesson-main">
                            <c:choose>
                              <c:when test="${detail.enrolled or ls.preview or isAdmin}"><a class="jl-course-lesson-title" href="${ctx}/learn/${ls.id}"><c:out value="${ls.title}"/></a></c:when>
                              <c:otherwise><span class="jl-course-lesson-title"><c:out value="${ls.title}"/></span></c:otherwise>
                            </c:choose>
                            <span class="jl-course-lesson-meta">
                              <c:choose><c:when test="${ls.lessonType == 'quiz'}">Bài kiểm tra</c:when><c:otherwise>Bài học video</c:otherwise></c:choose>
                              <c:if test="${ls.durationSeconds > 0}"> · <fmt:formatNumber value="${ls.durationSeconds / 60}" maxFractionDigits="0"/> phút</c:if>
                            </span>
                          </div>
                          <div class="jl-course-lesson-state">
                            <c:choose>
                              <c:when test="${ls.status == 'completed'}"><span class="jl-course-state-done">Đã học</span></c:when>
                              <c:when test="${ls.preview}"><span class="jl-course-state-preview">Học thử</span></c:when>
                              <c:when test="${detail.enrolled and ls.status == 'in_progress'}"><span class="jl-course-state-active">Đang học</span></c:when>
                              <c:when test="${detail.enrolled or isAdmin}"><span class="jl-course-lesson-arrow" aria-hidden="true">→</span></c:when>
                              <c:otherwise><span class="jl-course-lesson-lock" aria-label="Cần đăng ký">⌑</span></c:otherwise>
                            </c:choose>
                          </div>
                        </li>
                      </c:forEach>
                    </ul>
                  </c:otherwise>
                </c:choose>
              </article>
            </c:forEach>
          </div>
        </c:otherwise>
      </c:choose>
    </section>

    <aside class="jl-course-enroll-card" aria-label="Thông tin đăng ký khóa học">
      <div class="jl-course-enroll-top">
        <span class="jl-course-enroll-icon" aria-hidden="true">あ</span>
        <div><span class="jl-course-section-kicker">SẴN SÀNG BẮT ĐẦU?</span><h2>Học cùng JLearn Nihongo</h2></div>
      </div>
      <div class="jl-course-enroll-price">
        <span>Học phí</span>
        <strong><c:choose><c:when test="${course.cost > 0}"><img src="${ctx}/assets/img/icons/dongxu.png" alt=""><fmt:formatNumber value="${course.cost}" groupingUsed="true"/> xu</c:when><c:otherwise>Miễn phí</c:otherwise></c:choose></strong>
      </div>

      <c:choose>
        <c:when test="${detail.enrolled}">
          <div class="jl-course-progress-box">
            <div class="jl-course-progress-label"><span>Tiến độ của bạn</span><strong><c:out value="${detail.progress.percent}"/>%</strong></div>
            <div class="jl-course-progress-track" role="progressbar" aria-valuemin="0" aria-valuemax="100" aria-valuenow="${detail.progress.percent}"><span style="width:<c:out value='${detail.progress.percent}'/>%"></span></div>
            <small><c:out value="${detail.progress.completedLessons}"/> / <c:out value="${detail.progress.totalLessons}"/> bài đã hoàn thành</small>
          </div>
          <a class="jl-course-primary-action" href="${ctx}/courses/${course.id}/continue">Tiếp tục học <span aria-hidden="true">→</span></a>
        </c:when>
        <c:when test="${not detail.loggedIn}">
          <a class="jl-course-primary-action" href="${ctx}/login">Đăng nhập để đăng ký <span aria-hidden="true">→</span></a>
          <p class="jl-course-action-note">Đăng nhập để lưu tiến độ học tập của bạn.</p>
        </c:when>
        <c:when test="${detail.eligibility.ok}">
          <form method="post" action="${ctx}/courses/${course.id}/enroll">
            <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
            <button type="submit" class="jl-course-primary-action"><c:choose><c:when test="${detail.eligibility.cost > 0}">Mở khóa khóa học</c:when><c:otherwise>Đăng ký học miễn phí</c:otherwise></c:choose><span aria-hidden="true">→</span></button>
          </form>
          <p class="jl-course-action-note">Bắt đầu học ngay và theo dõi tiến độ tại trang cá nhân.</p>
        </c:when>
        <c:otherwise>
          <div class="jl-course-locked-notice"><span aria-hidden="true">▣</span><c:out value="${detail.eligibility.reason}"/></div>
          <a class="jl-course-secondary-action" href="${ctx}/courses">Xem khóa học khác</a>
        </c:otherwise>
      </c:choose>

      <ul class="jl-course-includes">
        <li><span aria-hidden="true">✓</span><c:out value="${detail.lessonCount}"/> bài học theo cấp độ</li>
        <li><span aria-hidden="true">✓</span>Theo dõi tiến độ học tập</li>
        <li><span aria-hidden="true">✓</span>Tài liệu học kèm theo</li>
      </ul>
    </aside>
  </div>

  <c:if test="${not empty detail.materials}">
    <section class="jl-course-materials" aria-labelledby="materials-title">
      <header class="jl-course-section-heading">
        <div><span class="jl-course-section-kicker">HỌC LIỆU ĐI KÈM</span><h2 id="materials-title">Tài liệu khóa học</h2></div>
        <span class="jl-course-section-count"><c:out value="${fn:length(detail.materials)}"/> tài liệu</span>
      </header>
      <p class="jl-course-materials-note">Tài liệu sẽ mở trong bài học sau khi bạn đăng ký khóa học.</p>
      <div class="jl-course-material-grid">
        <c:forEach var="mt" items="${detail.materials}">
          <article class="jl-course-material-card">
            <span class="jl-course-material-icon" aria-hidden="true"><c:choose><c:when test="${mt.type == 'video'}">▶</c:when><c:when test="${mt.type == 'document'}">▤</c:when><c:otherwise>あ</c:otherwise></c:choose></span>
            <div><strong><c:out value="${mt.title}"/></strong><span><c:out value="${mt.lessonTitle}"/> · <c:out value="${mt.type}"/></span></div>
          </article>
        </c:forEach>
      </div>
    </section>
  </c:if>
</main>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
