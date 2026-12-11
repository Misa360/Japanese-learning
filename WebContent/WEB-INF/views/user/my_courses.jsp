<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Khóa học của tôi" scope="request"/>
<c:set var="activeNav" value="my-courses" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-user-layout jl-my-courses-layout">
  <aside>
    <jsp:include page="/WEB-INF/views/partials/sidebar_user.jsp"/>
  </aside>

  <section class="jl-my-courses-page">
    <nav class="jl-my-courses-breadcrumb" aria-label="Đường dẫn">
      <a href="${ctx}/dashboard">Trang chủ</a><span>/</span><strong>Khóa học của tôi</strong>
    </nav>

    <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>

    
    <section class="riki-recent-section">
      <h2 class="riki-section-heading">Đã xem gần đây</h2>
      <div class="riki-recent-wrapper">
        <button type="button" class="riki-carousel-arrow-btn is-prev" id="recent-scroll-prev" aria-label="Xem lại" disabled>
          ‹
        </button>
        <div class="riki-recent-track" id="recent-track">
          <c:choose>
            <c:when test="${not empty recentLessons}">
              <c:forEach var="r" items="${recentLessons}">
                <a href="${ctx}/learn/${r.lessonId}" class="riki-recent-card" data-load="true">
                  <div class="riki-recent-icon-box">
                    <svg viewBox="0 0 24 24" class="riki-video-play-svg">
                      <rect x="2" y="4" width="20" height="16" rx="4" fill="#ff4d6d"/>
                      <polygon points="10,8 16,12 10,16" fill="#ffffff"/>
                    </svg>
                  </div>
                  <div class="riki-recent-info">
                    <h4 class="riki-recent-lesson-title" title="<c:out value='${r.lessonTitle}'/>"><c:out value="${r.lessonTitle}"/></h4>
                    <p class="riki-recent-course-path" title="<c:out value='${r.courseTitle}'/>"><c:out value="${r.courseTitle}"/> &gt; Bài học</p>
                    <span class="riki-recent-status is-studying">Đang học</span>
                  </div>
                </a>
              </c:forEach>
            </c:when>
            <c:otherwise><div class="jl-my-courses-empty-message">Bạn chưa xem bài học nào gần đây.</div></c:otherwise>
          </c:choose>
        </div>
        <button type="button" class="riki-carousel-arrow-btn" id="recent-scroll-next" aria-label="Xem tiếp">
          ›
        </button>
      </div>
    </section>

    
    <section class="riki-mycourses-section">
      <h2 class="riki-section-heading">Khóa học của tôi</h2>

      
      <div class="riki-toolbar-row" style="position: relative;">
        <div class="riki-search-pill">
          <span class="riki-search-ico" aria-hidden="true">⌕</span>
          <input type="text" id="course-filter-input" placeholder="Tìm kiếm khóa học" class="riki-search-input-field" autocomplete="off">
        </div>

        <div class="riki-sort-pill">
          <span class="riki-sort-ico" aria-hidden="true">⇅</span>
          <select class="riki-sort-select-field" id="course-sort-select" aria-label="Sắp xếp khóa học">
            <option value="default">Mặc định</option>
            <option value="latest">Mới nhất</option>
            <option value="name">Tên A-Z</option>
            <option value="level">Cấp độ (N5 → N1)</option>
          </select>
          <span class="riki-caret-ico">▾</span>
        </div>

        <div class="riki-filter-wrap" style="position: relative; margin-left: auto;">
          <div class="riki-filter-pill-btn" id="course-filter-toggle-btn" role="button" tabindex="0" title="Lọc khóa học" onclick="window.toggleCourseFilter(event)">
            <span class="riki-funnel-ico">ϟ</span>
            <span>Lọc</span>
            <span class="riki-caret-ico" id="filter-caret">▾</span>
          </div>

          
          <div id="course-filter-dropdown" class="riki-course-filter-dropdown" style="display:none;" onclick="event.stopPropagation()">
            <div class="riki-cf-header">
              <strong>Bộ lọc khóa học</strong>
              <button type="button" class="riki-cf-close" id="course-filter-close-btn" onclick="window.closeCourseFilter()">&times;</button>
            </div>
            
            <div class="riki-cf-section">
              <div class="riki-cf-label">Cấp độ JLPT:</div>
              <div class="riki-cf-pills" id="cf-level-pills">
                <button type="button" class="riki-cf-pill is-active" data-level="all" onclick="window.selectFilterLevel('all', this)">Tất cả</button>
                <button type="button" class="riki-cf-pill" data-level="N5" onclick="window.selectFilterLevel('N5', this)">N5</button>
                <button type="button" class="riki-cf-pill" data-level="N4" onclick="window.selectFilterLevel('N4', this)">N4</button>
                <button type="button" class="riki-cf-pill" data-level="N3" onclick="window.selectFilterLevel('N3', this)">N3</button>
                <button type="button" class="riki-cf-pill" data-level="N2" onclick="window.selectFilterLevel('N2', this)">N2</button>
                <button type="button" class="riki-cf-pill" data-level="N1" onclick="window.selectFilterLevel('N1', this)">N1</button>
              </div>
            </div>

            <div class="riki-cf-section">
              <div class="riki-cf-label">Phân loại:</div>
              <div class="riki-cf-pills" id="cf-type-pills">
                <button type="button" class="riki-cf-pill is-active" data-type="all" onclick="window.selectFilterType('all', this)">Tất cả</button>
                <button type="button" class="riki-cf-pill" data-type="gift" onclick="window.selectFilterType('gift', this)">Khóa tặng</button>
                <button type="button" class="riki-cf-pill" data-type="vip" onclick="window.selectFilterType('vip', this)">♕ VIP+</button>
              </div>
            </div>

            <div class="riki-cf-footer">
              <button type="button" class="riki-cf-reset-btn" id="cf-reset-btn" onclick="window.resetCourseFilters()">Đặt lại</button>
              <button type="button" class="riki-cf-apply-btn" id="cf-apply-btn" onclick="window.applyCourseFiltersAndClose()">Áp dụng</button>
            </div>
          </div>
        </div>
      </div>

      
      <div class="jl-roadmap-course-grid jl-my-enrolled-courses-grid" id="mycourses-list">
        <c:choose>
          <c:when test="${not empty courses}">
            <c:forEach var="co" items="${courses}">
              <article class="jl-roadmap-course-card mycourse-roadmap-card" data-title="<c:out value='${co.title}'/>" data-level="<c:out value='${co.levelCode}'/>" data-id="${co.courseId}" data-gift="${co.free}" data-vip="${co.levelCode == 'N1' || co.levelCode == 'N2' || co.levelCode == 'N3'}">
                <a class="jl-roadmap-course-cover jl-roadmap-course-cover-${co.levelCode}" href="${ctx}/courses/${co.courseId}/continue" data-load="true" aria-label="Tiếp tục khóa học">
                  <c:if test="${not empty co.thumbnailPath}"><img src="<c:out value='${co.thumbnailPath}'/>" alt="Ảnh bìa khóa <c:out value='${co.title}'/>" loading="lazy" onerror="this.style.display='none'"></c:if>
                  <span class="jl-roadmap-cover-kicker">KHÓA HỌC</span><strong><c:out value="${co.levelCode}"/></strong><span class="jl-roadmap-cover-caption">TIẾNG NHẬT</span>
                  <span class="jl-roadmap-cover-mark" aria-hidden="true"><c:out value="${co.levelCode}"/></span>
                </a>
                <div class="jl-roadmap-course-body">
                  <div class="jl-roadmap-course-badges"><span class="jl-roadmap-course-level"><c:out value="${co.levelCode}"/></span><c:choose><c:when test="${co.cost > 0}"><span class="jl-roadmap-course-cost"><img src="${ctx}/assets/img/icons/dongxu.png" class="jl-coin-img-chip" alt="Xu"><fmt:formatNumber value="${co.cost}" groupingUsed="true"/> xu</span></c:when><c:otherwise><span class="jl-roadmap-course-free">Miễn phí</span></c:otherwise></c:choose></div>
                  <h3><a href="${ctx}/courses/${co.courseId}/continue" data-load="true"><c:out value="${co.title}"/></a></h3>
                  <c:if test="${not empty co.description}"><p class="jl-roadmap-course-description"><c:out value="${co.description}"/></p></c:if>
                  <c:if test="${not empty co.requiredCourseTitle}"><p class="jl-roadmap-prerequisite">Yêu cầu hoàn thành: <c:out value="${co.requiredCourseTitle}"/></p></c:if>
                  <div class="jl-roadmap-course-action"><a href="${ctx}/courses/${co.courseId}/continue" class="jl-roadmap-action-primary" data-load="true">Tiếp tục học →</a>
                  </div>
                </div>
              </article>
            </c:forEach>
          </c:when>
          <c:otherwise>
            
            <c:forEach var="sug" items="${suggestedCourses}">
              <article class="jl-roadmap-course-card mycourse-roadmap-card" data-title="<c:out value='${sug.title}'/>" data-level="<c:out value='${sug.levelCode}'/>" data-id="${sug.id}" data-gift="${sug.free}" data-vip="${sug.levelCode == 'N1' || sug.levelCode == 'N2' || sug.levelCode == 'N3'}">
                <a class="jl-roadmap-course-cover jl-roadmap-course-cover-${sug.levelCode}" href="${ctx}/courses/${sug.id}" data-load="true" aria-label="Xem khóa học">
                  <c:if test="${not empty sug.thumbnailPath}"><img src="<c:out value='${sug.thumbnailPath}'/>" alt="Ảnh bìa khóa <c:out value='${sug.title}'/>" loading="lazy" onerror="this.style.display='none'"></c:if>
                  <span class="jl-roadmap-cover-kicker">KHÓA HỌC</span><strong><c:out value="${sug.levelCode}"/></strong><span class="jl-roadmap-cover-caption">TIẾNG NHẬT</span>
                  <span class="jl-roadmap-cover-mark" aria-hidden="true"><c:out value="${sug.levelCode}"/></span>
                </a>
                <div class="jl-roadmap-course-body">
                  <div class="jl-roadmap-course-badges"><span class="jl-roadmap-course-level"><c:out value="${sug.levelCode}"/></span><c:choose><c:when test="${sug.cost > 0}"><span class="jl-roadmap-course-cost"><img src="${ctx}/assets/img/icons/dongxu.png" class="jl-coin-img-chip" alt="Xu"><fmt:formatNumber value="${sug.cost}" groupingUsed="true"/> xu</span></c:when><c:otherwise><span class="jl-roadmap-course-free">Miễn phí</span></c:otherwise></c:choose></div>
                  <h3><a href="${ctx}/courses/${sug.id}" data-load="true"><c:out value="${sug.title}"/></a></h3>
                  <c:if test="${not empty sug.description}"><p class="jl-roadmap-course-description"><c:out value="${sug.description}"/></p></c:if>
                  <c:if test="${not empty sug.requiredCourseTitle}"><p class="jl-roadmap-prerequisite">Yêu cầu hoàn thành: <c:out value="${sug.requiredCourseTitle}"/></p></c:if>
                  <div class="jl-roadmap-course-action"><a href="${ctx}/courses/${sug.id}" class="jl-roadmap-action-primary" data-load="true">Xem khóa học →</a>
                  </div>
                </div>
              </article>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>
    </section>

  </section>
</main>

<style>
  
  .riki-course-filter-dropdown {
    position: absolute;
    top: calc(100% + 8px);
    right: 0;
    width: 320px;
    background: #ffffff;
    border: 1.5px solid #e2e8f0;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
    z-index: 50;
    padding: 16px;
    box-sizing: border-box;
  }
  .riki-cf-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 10px;
    border-bottom: 1px solid #f1f5f9;
    margin-bottom: 12px;
    font-size: 0.95rem;
    color: #1e293b;
  }
  .riki-cf-close {
    background: none;
    border: none;
    font-size: 20px;
    color: #94a3b8;
    cursor: pointer;
    line-height: 1;
    padding: 0;
  }
  .riki-cf-close:hover {
    color: #334155;
  }
  .riki-cf-section {
    margin-bottom: 14px;
  }
  .riki-cf-label {
    font-size: 0.82rem;
    font-weight: 700;
    color: #64748b;
    margin-bottom: 8px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
  }
  .riki-cf-pills {
    display: flex;
    flex-wrap: wrap;
    gap: 8px;
  }
  .riki-cf-pill {
    background: #f8fafc;
    border: 1.5px solid #e2e8f0;
    border-radius: 999px;
    padding: 6px 14px;
    font-size: 0.84rem;
    font-weight: 600;
    color: #475569;
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .riki-cf-pill:hover {
    border-color: #cbd5e1;
    background: #f1f5f9;
  }
  .riki-cf-pill.is-active {
    background: #f0fdfa;
    border-color: #20bdb2;
    color: #0d9488;
    font-weight: 700;
  }
  .riki-cf-footer {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    gap: 8px;
    padding-top: 10px;
    border-top: 1px solid #f1f5f9;
  }
  .riki-cf-reset-btn {
    background: none;
    border: 1px solid #e2e8f0;
    border-radius: 8px;
    padding: 6px 14px;
    font-size: 0.84rem;
    font-weight: 600;
    color: #64748b;
    cursor: pointer;
  }
  .riki-cf-reset-btn:hover {
    background: #f1f5f9;
    color: #334155;
  }
  .riki-cf-apply-btn {
    background: #20bdb2;
    border: none;
    border-radius: 8px;
    padding: 6px 16px;
    font-size: 0.84rem;
    font-weight: 700;
    color: #ffffff;
    cursor: pointer;
  }
  .riki-cf-apply-btn:hover {
    background: #0d9488;
  }
  .riki-filter-pill-btn.is-active {
    border-color: #20bdb2;
    background: #f0fdfa;
    color: #0d9488;
  }
  .riki-no-courses {
    grid-column: 1 / -1;
    text-align: center;
    padding: 48px 16px;
    color: #64748b;
    background: #ffffff;
    border-radius: 16px;
    border: 1.5px dashed #cbd5e1;
  }
</style>

<script>
  var selectedCourseLevel = 'all';
  var selectedCourseType = 'all';

  function toggleCourseFilter(e) {
    if (e) e.stopPropagation();
    var dropdown = document.getElementById('course-filter-dropdown');
    if (!dropdown) return;
    var isOpen = dropdown.style.display === 'block';
    dropdown.style.display = isOpen ? 'none' : 'block';
  }
  window.toggleCourseFilter = toggleCourseFilter;

  function closeCourseFilter() {
    var dropdown = document.getElementById('course-filter-dropdown');
    if (dropdown) dropdown.style.display = 'none';
  }
  window.closeCourseFilter = closeCourseFilter;

  function selectFilterLevel(level, btn) {
    selectedCourseLevel = level;
    var pills = document.querySelectorAll('#cf-level-pills .riki-cf-pill');
    pills.forEach(function(p) { p.classList.remove('is-active'); });
    if (btn) btn.classList.add('is-active');
    applyFiltering();
  }
  window.selectFilterLevel = selectFilterLevel;

  function selectFilterType(type, btn) {
    selectedCourseType = type;
    var pills = document.querySelectorAll('#cf-type-pills .riki-cf-pill');
    pills.forEach(function(p) { p.classList.remove('is-active'); });
    if (btn) btn.classList.add('is-active');
    applyFiltering();
  }
  window.selectFilterType = selectFilterType;

  function resetCourseFilters() {
    selectedCourseLevel = 'all';
    selectedCourseType = 'all';

    var levelPills = document.querySelectorAll('#cf-level-pills .riki-cf-pill');
    levelPills.forEach(function(p) { p.classList.remove('is-active'); });
    var defLevel = document.querySelector('#cf-level-pills [data-level="all"]');
    if (defLevel) defLevel.classList.add('is-active');

    var typePills = document.querySelectorAll('#cf-type-pills .riki-cf-pill');
    typePills.forEach(function(p) { p.classList.remove('is-active'); });
    var defType = document.querySelector('#cf-type-pills [data-type="all"]');
    if (defType) defType.classList.add('is-active');

    var searchInput = document.getElementById('course-filter-input');
    if (searchInput) searchInput.value = '';

    var sortSelect = document.getElementById('course-sort-select');
    if (sortSelect) sortSelect.value = 'default';

    applyFiltering();
    closeCourseFilter();
  }
  window.resetCourseFilters = resetCourseFilters;

  function applyCourseFiltersAndClose() {
    applyFiltering();
    closeCourseFilter();
  }
  window.applyCourseFiltersAndClose = applyCourseFiltersAndClose;

  function applyFiltering() {
    var searchInput = document.getElementById('course-filter-input');
    var filterBtn = document.getElementById('course-filter-toggle-btn');
    var grid = document.getElementById('mycourses-list');
    var query = searchInput ? searchInput.value.trim().toLowerCase() : '';
    var cards = document.querySelectorAll('#mycourses-list .mycourse-roadmap-card');
    var visibleCount = 0;

    if (filterBtn) {
      if (selectedCourseLevel !== 'all' || selectedCourseType !== 'all') {
        filterBtn.classList.add('is-active');
      } else {
        filterBtn.classList.remove('is-active');
      }
    }

    cards.forEach(function(card) {
      var title = (card.getAttribute('data-title') || '').toLowerCase();
      var level = (card.getAttribute('data-level') || '').trim();
      var isVip = card.getAttribute('data-vip') === 'true';
      var isGift = card.getAttribute('data-gift') === 'true';

      var matchesQuery = !query || title.includes(query) || level.toLowerCase().includes(query);
      var matchesLevel = (selectedCourseLevel === 'all') || (level.toUpperCase() === selectedCourseLevel.toUpperCase());
      var matchesType = true;
      if (selectedCourseType === 'gift') matchesType = isGift;
      else if (selectedCourseType === 'vip') matchesType = isVip;

      if (matchesQuery && matchesLevel && matchesType) {
        card.style.display = 'flex';
        visibleCount++;
      } else {
        card.style.display = 'none';
      }
    });

    var existingEmpty = document.getElementById('riki-no-courses-empty');
    if (visibleCount === 0) {
      if (!existingEmpty && grid) {
        var emptyDiv = document.createElement('div');
        emptyDiv.id = 'riki-no-courses-empty';
        emptyDiv.className = 'riki-no-courses';
        emptyDiv.innerHTML = '<p style="font-size:1.1rem;font-weight:700;margin:0 0 6px 0;">⌕ Không tìm thấy khóa học nào phù hợp</p><p style="margin:0;font-size:0.88rem;">Vui lòng thử tìm với từ khóa khác hoặc bấm "Đặt lại" bộ lọc.</p>';
        grid.appendChild(emptyDiv);
      }
    } else {
      if (existingEmpty) existingEmpty.remove();
    }
  }
  window.applyFiltering = applyFiltering;

  function applySorting(sortMode) {
    var grid = document.getElementById('mycourses-list');
    if (!grid) return;
    var cards = Array.from(document.querySelectorAll('#mycourses-list .mycourse-roadmap-card'));

    cards.sort(function(a, b) {
      var titleA = (a.getAttribute('data-title') || '').toLowerCase();
      var titleB = (b.getAttribute('data-title') || '').toLowerCase();
      var idA = parseInt(a.getAttribute('data-id') || '0', 10);
      var idB = parseInt(b.getAttribute('data-id') || '0', 10);
      var levelA = (a.getAttribute('data-level') || '').toUpperCase();
      var levelB = (b.getAttribute('data-level') || '').toUpperCase();

      if (sortMode === 'latest') {
        return idB - idA;
      } else if (sortMode === 'name') {
        return titleA.localeCompare(titleB, 'vi');
      } else if (sortMode === 'level') {
        var levelOrder = { 'N5': 1, 'N4': 2, 'N3': 3, 'N2': 4, 'N1': 5 };
        var ordA = levelOrder[levelA] || 99;
        var ordB = levelOrder[levelB] || 99;
        return ordA - ordB;
      }
      return 0;
    });

    cards.forEach(function(card) {
      grid.appendChild(card);
    });
  }
  window.applySorting = applySorting;

  function initMyCourses() {
    var searchInput = document.getElementById('course-filter-input');
    if (searchInput) {
      searchInput.oninput = function() { applyFiltering(); };
    }

    var sortSelect = document.getElementById('course-sort-select');
    if (sortSelect) {
      sortSelect.onchange = function() { applySorting(this.value); };
    }

    var nextBtn = document.getElementById('recent-scroll-next');
    var prevBtn = document.getElementById('recent-scroll-prev');
    var track = document.getElementById('recent-track');
    if (nextBtn && track) {
      nextBtn.onclick = function() {
        track.scrollBy({ left: 260, behavior: 'smooth' });
      };
    }
    if (prevBtn && track) {
      prevBtn.onclick = function() {
        track.scrollBy({ left: -260, behavior: 'smooth' });
      };
    }
    if (track && (nextBtn || prevBtn)) {
      var updateRecentArrows = function() {
        var maxScroll = Math.max(0, track.scrollWidth - track.clientWidth);
        if (prevBtn) prevBtn.disabled = track.scrollLeft <= 2;
        if (nextBtn) nextBtn.disabled = track.scrollLeft >= maxScroll - 2;
      };
      track.addEventListener('scroll', updateRecentArrows, { passive: true });
      window.addEventListener('resize', updateRecentArrows);
      requestAnimationFrame(updateRecentArrows);
    }

    document.addEventListener('click', function(e) {
      var dropdown = document.getElementById('course-filter-dropdown');
      var btn = document.getElementById('course-filter-toggle-btn');
      if (dropdown && dropdown.style.display === 'block') {
        if (!dropdown.contains(e.target) && !btn.contains(e.target)) {
          dropdown.style.display = 'none';
        }
      }
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initMyCourses);
  } else {
    initMyCourses();
  }
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
