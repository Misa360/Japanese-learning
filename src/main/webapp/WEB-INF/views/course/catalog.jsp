<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Danh mục Khóa học" scope="request"/>
<c:set var="activeNav" value="courses" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container" style="padding-top:24px;padding-bottom:54px;">
  <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>

  <%-- Hero Banner --%>
  <div style="background:#20bdb2;border:3px solid #103a3f;border-radius:26px;padding:30px 36px;color:#103a3f;position:relative;margin-bottom:28px;box-shadow:6px 8px 0 #103a3f;">
    <span style="font-size:0.75rem;font-weight:900;letter-spacing:0.12em;text-transform:uppercase;color:#134e4a;display:inline-block;margin-bottom:8px;">RIKI NIHONGO · KHOÁ HỌC</span>
    <h1 style="font-size:2.2rem;font-weight:900;margin:0 0 10px 0;line-height:1.2;">Khám phá các Khóa học tiếng Nhật</h1>
    <p style="margin:0;font-size:1rem;font-weight:700;color:#134e4a;max-width:650px;">
      Hệ thống khóa học bài bản từ sơ cấp N5 đến cao cấp N1. Học qua video, tài liệu và luyện thi JLPT sát thực tế.
    </p>
  </div>

  <%-- Filter & Search Toolbar --%>
  <div class="riki-catalog-toolbar" style="background:#fff;border:3px solid #103a3f;border-radius:20px;padding:20px;box-shadow:4px 6px 0 #103a3f;margin-bottom:30px;">
    <div style="display:grid;grid-template-columns:1fr auto;gap:16px;align-items:center;margin-bottom:16px;">
      <%-- Search Input --%>
      <div style="display:flex;align-items:center;background:#f8fafc;border:2px solid #cbd5e1;border-radius:12px;padding:8px 14px;gap:10px;">
        <span style="font-size:1.1rem;color:#64748b;">🔍</span>
        <input type="text" id="course-search-input" placeholder="Tìm kiếm theo tên khóa học hoặc nội dung..." style="border:none;background:transparent;outline:none;width:100%;font-size:0.95rem;font-family:inherit;font-weight:600;">
        <button type="button" id="course-search-clear" style="display:none;background:none;border:none;cursor:pointer;color:#94a3b8;font-size:1rem;" title="Xóa tìm kiếm">✕</button>
      </div>

      <%-- Sort Select --%>
      <div style="display:flex;align-items:center;gap:8px;">
        <label for="course-sort-select" style="font-weight:800;font-size:0.88rem;color:#334155;white-space:nowrap;">Sắp xếp:</label>
        <select id="course-sort-select" style="border:2px solid #cbd5e1;border-radius:12px;padding:8px 14px;font-size:0.88rem;font-weight:700;background:#fff;outline:none;cursor:pointer;">
          <option value="newest">Mới nhất</option>
          <option value="popular">Phổ biến nhất</option>
          <option value="price-asc">Số xu: Thấp → Cao</option>
          <option value="price-desc">Số xu: Cao → Thấp</option>
          <option value="name-asc">Tên khóa học A → Z</option>
        </select>
      </div>
    </div>

    <%-- Filter Pills --%>
    <div style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:14px;border-top:1px solid #f1f5f9;padding-top:14px;">
      <%-- Level Filter --%>
      <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
        <span style="font-size:0.85rem;font-weight:800;color:#64748b;">Trình độ:</span>
        <button type="button" class="riki-filter-btn is-active" data-filter="level" data-val="all">Tất cả</button>
        <c:forEach var="lv" items="${levels}">
          <button type="button" class="riki-filter-btn" data-filter="level" data-val="${lv.code}"><c:out value="${lv.code}"/></button>
        </c:forEach>
      </div>

      <%-- Pricing Filter --%>
      <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
        <span style="font-size:0.85rem;font-weight:800;color:#64748b;">Học phí:</span>
        <button type="button" class="riki-filter-btn is-active" data-filter="price" data-val="all">Tất cả</button>
        <button type="button" class="riki-filter-btn" data-filter="price" data-val="free">Miễn phí</button>
        <button type="button" class="riki-filter-btn" data-filter="price" data-val="coin">Dùng xu</button>
      </div>
    </div>
  </div>

  <%-- Result counter --%>
  <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;">
    <h2 style="font-size:1.3rem;font-weight:900;color:#0f172a;margin:0;">
      Danh sách khóa học (<span id="courses-count"><c:out value="${fn:length(courses)}"/></span>)
    </h2>
    <div id="filter-reset-wrap" style="display:none;">
      <button type="button" onclick="resetAllFilters()" style="background:none;border:none;color:#0d9488;font-weight:800;font-size:0.88rem;cursor:pointer;">
        ↺ Đặt lại bộ lọc
      </button>
    </div>
  </div>

  <%-- Courses Grid --%>
  <div class="jl-roadmap-course-grid" id="courses-catalog-grid">
    <c:forEach var="c" items="${courses}">
      <article class="jl-roadmap-course-card course-catalog-card"
               data-level="<c:out value='${c.levelCode}'/>"
               data-price="<c:out value='${c.free ? "free" : "coin"}'/>"
               data-coins="<c:out value='${c.cost}'/>"
               data-title="<c:out value='${fn:toLowerCase(c.title)}'/>"
               data-id="${c.id}">
        <a class="jl-roadmap-course-cover jl-roadmap-course-cover-${c.levelCode}" href="${ctx}/courses/${c.id}" aria-label="Xem chi tiết khóa học">
          <c:choose>
            <c:when test="${not empty c.thumbnailPath}">
              <img src="<c:out value='${c.thumbnailPath}'/>" alt="Ảnh bìa khóa <c:out value='${c.title}'/>" loading="lazy">
            </c:when>
            <c:otherwise>
              <span class="jl-roadmap-cover-kicker">KHÓA HỌC</span>
              <strong><c:out value="${c.levelCode}"/></strong>
              <span class="jl-roadmap-cover-caption">TIẾNG NHẬT</span>
            </c:otherwise>
          </c:choose>
          <span class="jl-roadmap-cover-mark" aria-hidden="true"><c:out value="${c.levelCode}"/></span>
        </a>

        <div class="jl-roadmap-course-body">
          <div class="jl-roadmap-course-badges">
            <span class="jl-roadmap-course-level"><c:out value="${c.levelCode}"/></span>
            <c:choose>
              <c:when test="${c.cost > 0}">
                <span class="jl-roadmap-course-cost">
                  <img src="${ctx}/assets/img/icons/dongxu.png" class="jl-coin-img-chip" alt="Xu">
                  <fmt:formatNumber value="${c.cost}" groupingUsed="true"/> xu
                </span>
              </c:when>
              <c:otherwise><span class="jl-roadmap-course-free">Miễn phí</span></c:otherwise>
            </c:choose>
          </div>

          <h3><a href="${ctx}/courses/${c.id}"><c:out value="${c.title}"/></a></h3>
          <c:if test="${not empty c.description}">
            <p class="jl-roadmap-course-description"><c:out value="${c.description}"/></p>
          </c:if>

          <c:if test="${not empty c.requiredCourseTitle}">
            <p class="jl-roadmap-prerequisite">Yêu cầu hoàn thành: <c:out value="${c.requiredCourseTitle}"/></p>
          </c:if>

          <div class="jl-roadmap-course-action" style="margin-top:auto;padding-top:16px;">
            <a href="${ctx}/courses/${c.id}" class="jl-roadmap-action-primary">
              Xem khóa học →
            </a>
          </div>
        </div>
      </article>
    </c:forEach>
  </div>

  <%-- Empty placeholder when no results match --%>
  <div id="no-courses-found" style="display:none;padding:50px 20px;text-align:center;background:#fff;border:3px dashed #cbd5e1;border-radius:22px;margin-top:20px;">
    <div style="font-size:3rem;margin-bottom:12px;">🔍</div>
    <h3 style="font-size:1.25rem;font-weight:900;color:#1e293b;margin:0 0 8px 0;">Không tìm thấy khóa học phù hợp</h3>
    <p style="color:#64748b;font-size:0.95rem;margin:0 0 18px 0;">Hãy thử thay đổi từ khóa tìm kiếm hoặc chọn lại cấp độ trong bộ lọc.</p>
    <button type="button" onclick="resetAllFilters()" class="jl-btn jl-btn-primary" style="padding:10px 22px;font-weight:800;">
      Xem tất cả khóa học
    </button>
  </div>
</main>

<style>
  .riki-filter-btn {
    border: 1.5px solid #cbd5e1;
    background: #fff;
    border-radius: 999px;
    padding: 5px 14px;
    font-size: 0.82rem;
    font-weight: 800;
    color: #475569;
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .riki-filter-btn:hover {
    background: #f1f5f9;
    border-color: #94a3b8;
  }
  .riki-filter-btn.is-active {
    background: #0d9488;
    color: #fff;
    border-color: #0d9488;
    box-shadow: 0 2px 4px rgba(13,148,136,0.25);
  }
</style>

<script>
  var currentLevel = 'all';
  var currentPrice = 'all';
  var currentQuery = '';
  var currentSort = 'newest';

  function applyFiltersAndSort() {
    var cards = Array.from(document.querySelectorAll('.course-catalog-card'));
    var visibleCount = 0;

    cards.forEach(function(card) {
      var level = card.getAttribute('data-level') || '';
      var price = card.getAttribute('data-price') || '';
      var title = card.getAttribute('data-title') || '';

      var levelMatch = (currentLevel === 'all' || level.toUpperCase() === currentLevel.toUpperCase());
      var priceMatch = (currentPrice === 'all' || price === currentPrice);
      var queryMatch = (!currentQuery || title.includes(currentQuery));

      if (levelMatch && priceMatch && queryMatch) {
        card.style.display = 'flex';
        visibleCount++;
      } else {
        card.style.display = 'none';
      }
    });

    // Sắp xếp các card còn hiển thị
    var grid = document.getElementById('courses-catalog-grid');
    if (grid && cards.length > 0) {
      cards.sort(function(a, b) {
        var idA = parseInt(a.getAttribute('data-id') || '0', 10);
        var idB = parseInt(b.getAttribute('data-id') || '0', 10);
        var priceA = parseFloat(a.getAttribute('data-coins') || '0');
        var priceB = parseFloat(b.getAttribute('data-coins') || '0');
        var titleA = a.getAttribute('data-title') || '';
        var titleB = b.getAttribute('data-title') || '';

        switch(currentSort) {
          case 'newest': return idB - idA;
          case 'popular': return idA - idB;
          case 'price-asc': return priceA - priceB;
          case 'price-desc': return priceB - priceA;
          case 'name-asc': return titleA.localeCompare(titleB);
          default: return 0;
        }
      });
      cards.forEach(function(c) { grid.appendChild(c); });
    }

    // Cập nhật số lượng & thông báo
    var countElem = document.getElementById('courses-count');
    if (countElem) countElem.textContent = visibleCount;

    var noResult = document.getElementById('no-courses-found');
    if (noResult) noResult.style.display = visibleCount === 0 ? 'block' : 'none';

    var resetWrap = document.getElementById('filter-reset-wrap');
    if (resetWrap) {
      var hasFilter = currentLevel !== 'all' || currentPrice !== 'all' || currentQuery !== '' || currentSort !== 'newest';
      resetWrap.style.display = hasFilter ? 'block' : 'none';
    }
  }

  function resetAllFilters() {
    currentLevel = 'all';
    currentPrice = 'all';
    currentQuery = '';
    currentSort = 'newest';

    document.querySelectorAll('.riki-filter-btn').forEach(function(btn) {
      btn.classList.toggle('is-active', btn.getAttribute('data-val') === 'all');
    });

    var searchInput = document.getElementById('course-search-input');
    if (searchInput) searchInput.value = '';
    var clearBtn = document.getElementById('course-search-clear');
    if (clearBtn) clearBtn.style.display = 'none';

    var sortSelect = document.getElementById('course-sort-select');
    if (sortSelect) sortSelect.value = 'newest';

    applyFiltersAndSort();
  }

  document.addEventListener('DOMContentLoaded', function() {
    // Gắn sự kiện click các nút lọc
    document.querySelectorAll('.riki-filter-btn').forEach(function(btn) {
      btn.addEventListener('click', function() {
        var group = this.getAttribute('data-filter');
        var val = this.getAttribute('data-val');

        document.querySelectorAll('.riki-filter-btn[data-filter="' + group + '"]').forEach(function(b) {
          b.classList.remove('is-active');
        });
        this.classList.add('is-active');

        if (group === 'level') currentLevel = val;
        if (group === 'price') currentPrice = val;

        applyFiltersAndSort();
      });
    });

    // Ô tìm kiếm
    var searchInput = document.getElementById('course-search-input');
    var clearBtn = document.getElementById('course-search-clear');
    if (searchInput) {
      searchInput.addEventListener('input', function() {
        currentQuery = this.value.trim().toLowerCase();
        if (clearBtn) clearBtn.style.display = currentQuery ? 'block' : 'none';
        applyFiltersAndSort();
      });
    }
    if (clearBtn) {
      clearBtn.addEventListener('click', function() {
        if (searchInput) searchInput.value = '';
        currentQuery = '';
        this.style.display = 'none';
        applyFiltersAndSort();
      });
    }

    // Chọn sắp xếp
    var sortSelect = document.getElementById('course-sort-select');
    if (sortSelect) {
      sortSelect.addEventListener('change', function() {
        currentSort = this.value;
        applyFiltersAndSort();
      });
    }

    applyFiltersAndSort();
  });
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
