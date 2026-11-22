<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<footer class="jl-footer"><div class="jl-container riki-footer-inner"><a class="jl-logo-brand" href="${ctx}/"><span class="jl-logo-badge">り</span><span class="jl-logo-text">RIKI<span class="riki-brand-sub">日本語</span></span></a><span>Học tiếng Nhật vững vàng, chinh phục mục tiêu JLPT.</span><small>© Riki Nihongo</small></div></footer>

<c:if test="${not empty sessionScope.userId}">
  <!-- Streak Modal (Khớp hình ảnh số 5 & Lịch chi tiết) -->
  <div id="riki-streak-modal" class="riki-modal-backdrop" aria-hidden="true" style="display:none;" data-ctx="${ctx}">
    <div class="riki-streak-dialog" role="dialog" aria-modal="true">
      <button type="button" class="riki-modal-close" id="riki-streak-close" aria-label="Đóng">✕</button>
      <div class="riki-streak-header">
        <div class="riki-streak-flower-big" style="width:62px;height:62px;display:inline-block;">
          <svg viewBox="0 0 100 100" class="riki-sakura-svg" width="62" height="62" style="width:62px;height:62px;">
            <path d="M50 18 C58 4 74 12 70 28 C86 24 94 40 80 50 C94 60 86 76 70 72 C74 88 58 96 50 82 C42 96 26 88 30 72 C14 76 6 60 20 50 C6 40 14 24 30 28 C26 12 42 4 50 18 Z" fill="#20c2b2"/>
            <circle cx="50" cy="50" r="16" fill="#7be1d8" opacity="0.8"/>
            <circle cx="43" cy="45" r="5" fill="#a4ede5"/>
            <circle cx="57" cy="45" r="5" fill="#a4ede5"/>
            <circle cx="43" cy="55" r="5" fill="#a4ede5"/>
            <circle cx="57" cy="55" r="5" fill="#a4ede5"/>
          </svg>
        </div>
        <div class="riki-streak-title">
          <span class="riki-streak-count" id="riki-modal-streak-count"><c:out value="${sidebarSummary.streakDays > 0 ? sidebarSummary.streakDays : 1}"/></span> ngày streak !
        </div>
      </div>

      <div class="riki-streak-card">
        <div class="riki-streak-week" id="riki-streak-week-days">
          <!-- 7 ngày tuần hoàn tự sinh bằng JS -->
        </div>
        <div class="riki-streak-congrats" id="riki-streak-msg">
          Chúc mừng! Bạn đã duy trì Day Streak thành công!
        </div>
      </div>

      <%-- Lịch chi tiết theo tháng (Study Calendar) --%>
      <div class="riki-calendar-card">
        <div class="riki-calendar-nav">
          <button type="button" class="riki-cal-btn" id="riki-cal-prev" title="Tháng trước">◀</button>
          <span class="riki-cal-month-title" id="riki-cal-title">Tháng 11 / 2026</span>
          <button type="button" class="riki-cal-btn" id="riki-cal-next" title="Tháng sau">▶</button>
        </div>
        <div class="riki-calendar-week-header">
          <span>CN</span><span>T2</span><span>T3</span><span>T4</span><span>T5</span><span>T6</span><span>T7</span>
        </div>
        <div class="riki-calendar-grid" id="riki-calendar-days">
          <!-- Các ngày trong tháng tự động render -->
        </div>
        <div class="riki-cal-legend">
          <span class="riki-legend-item"><span class="riki-legend-dot is-checked"></span> Đã học</span>
          <span class="riki-legend-item"><span class="riki-legend-dot is-today"></span> Hôm nay</span>
          <span class="riki-legend-item"><span class="riki-legend-dot is-empty"></span> Chưa học</span>
        </div>
      </div>

      <div class="riki-streak-footer">
        <div class="riki-streak-coin-badge" style="background:#fef3c7;border:2px solid #f59e0b;padding:8px 14px;border-radius:14px;display:flex;align-items:center;gap:10px;">
          <img src="${ctx}/assets/img/icons/dongxu.png" class="riki-streak-coin-img" alt="Đồng xu" width="34" height="34">
          <span class="riki-streak-coin-text" id="riki-streak-multiplier-text" style="color:#b45309;font-weight:800;font-size:0.95rem;">🔥 Ưu đãi hôm nay: Nhân x2 xu khi học bài!</span>
        </div>
        <a href="${ctx}/reward/coins" class="riki-streak-detail-btn">Xem chi tiết xu</a>
      </div>
    </div>
  </div>
</c:if>

<script src="${ctx}/assets/js/common.js?v=riki-20261118-v13"></script>
</body>
</html>
