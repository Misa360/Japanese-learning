<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="loggedIn" value="${not empty sessionScope.userId}"/>
<c:set var="navAdmin" value="${fn:toLowerCase(sessionScope.role) == 'admin'}"/>
<c:set var="navCsrf" value="${empty requestScope.csrfToken ? sessionScope.csrfToken : requestScope.csrfToken}"/>

<header class="jl-navbar riki-navbar">
  <div class="jl-container jl-navbar-inner">
    <%-- Left: Logo (Mobile only or Guest) --%>
    <c:if test="${not loggedIn}">
      <a class="jl-logo-brand jl-navbar-logo" href="${ctx}/">
        <div class="jl-logo-badge">り</div>
        <span class="jl-logo-text">RIKI<span class="riki-brand-sub">日本語</span></span>
      </a>
    </c:if>
    <c:if test="${loggedIn}">
      <a class="jl-logo-brand jl-navbar-mobile-logo" href="${ctx}/dashboard">
        <span class="jl-logo-badge">り</span>
        <span class="jl-logo-text">RIKI<span class="riki-brand-sub">日本語</span></span>
      </a>
    </c:if>

    <%-- Center Announcement Banner matching Image 1 --%>
    <div class="jl-nav-announcement riki-nav-announcement-pill">
      <span>MIỄN PHÍ Test kaiwa dành cho toàn bộ học viên Riki</span>
      <a href="${ctx}/practice/jlpt" class="riki-announcement-highlight">tại đây 👉</a>
    </div>

    <%-- Right Controls (ONLY Bell, Theme Toggle & Avatar as requested) --%>
    <div class="riki-topbar-right">
      <c:if test="${loggedIn}">
        <%-- Quả chuông thông báo --%>
        <div class="riki-notif-wrap">
          <button type="button" class="riki-icon-btn" id="riki-notif-bell" aria-label="Thông báo" title="Thông báo">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
              <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
            </svg>
            <span class="riki-notif-badge" id="riki-notif-count">3</span>
          </button>

          <div class="riki-notif-dropdown" id="riki-notif-panel">
            <div class="riki-notif-header">
              <strong>Thông báo</strong>
              <button type="button" onclick="markAllNotifsRead()" class="riki-notif-read-btn">Đánh dấu đã đọc</button>
            </div>
            <div class="riki-notif-list">
              <div class="riki-notif-item is-unread">
                <div class="riki-notif-title">🔥 Ưu đãi Streak hôm nay!</div>
                <div class="riki-notif-desc">Hôm nay bạn nhận hệ số nhân x2 số xu khi hoàn thành bài học.</div>
                <small class="riki-notif-time">Vừa xong</small>
              </div>
              <div class="riki-notif-item">
                <div class="riki-notif-title">📘 Khóa học mới</div>
                <div class="riki-notif-desc">Khóa học JLPT N4 cấp tốc 90 ngày vừa được bổ sung nội dung mới.</div>
                <small class="riki-notif-time">2 giờ trước</small>
              </div>
              <div class="riki-notif-item">
                <div class="riki-notif-title">🪙 Thưởng tích lũy xu</div>
                <div class="riki-notif-desc">Chăm chỉ làm bài tập để mở khóa các khóa học nâng cao nhé!</div>
                <small class="riki-notif-time">1 ngày trước</small>
              </div>
            </div>
          </div>
        </div>

        <%-- Nút chuyển màu có hiệu ứng loang tròn mở rộng (Images 1, 2, 3) --%>
        <div class="riki-theme-toggle-container" title="Chuyển giao diện">
          <button type="button" class="riki-theme-switch" id="riki-theme-toggle" aria-label="Chuyển giao diện sáng/tối" title="Bật/tắt giao diện tối">
            <span class="riki-theme-switch-slider">
              <span class="riki-theme-switch-icon" id="riki-theme-icon">☀️</span>
            </span>
          </button>
        </div>

        <%-- Avatar đại diện học viên (Bấm vào dẫn đến Thông tin cá nhân) --%>
        <div class="riki-avatar-container">
          <a class="riki-avatar-link" href="${ctx}/profile" title="Tài khoản: <c:out value='${sessionScope.fullName}'/>" id="riki-topbar-avatar">
            <span class="riki-topbar-name"><c:out value='${sessionScope.fullName}'/></span>
            <c:choose>
              <c:when test="${not empty sessionScope.avatarPath}">
                <img src="${ctx}/media/avatar/<c:out value='${sessionScope.avatarPath}'/>" alt="Avatar" class="riki-topbar-avatar-img">
              </c:when>
              <c:otherwise>
                <c:choose>
                  <c:when test="${sessionScope.gender == 'male'}">
                    <img src="${ctx}/assets/img/icons/student_nam.png" alt="Avatar học viên nam" class="riki-topbar-avatar-img">
                  </c:when>
                  <c:otherwise>
                    <img src="${ctx}/assets/img/icons/student_nu.png" alt="Avatar học viên nữ" class="riki-topbar-avatar-img">
                  </c:otherwise>
                </c:choose>
              </c:otherwise>
            </c:choose>
          </a>
          <button type="button" class="riki-account-menu-toggle" id="riki-account-menu-toggle" aria-label="Mở menu tài khoản" aria-expanded="false">⌄</button>
          <div class="riki-account-menu" id="riki-account-menu" hidden>
            <a href="${ctx}/profile">Trang cá nhân</a>
            <form method="post" action="${ctx}/logout">
              <input type="hidden" name="csrf_token" value="<c:out value='${navCsrf}'/>">
              <button type="submit">Đăng xuất</button>
            </form>
          </div>
        </div>
      </c:if>

      <c:if test="${not loggedIn}">
        <a href="${ctx}/login" style="font-weight:700;color:#1e293b;text-decoration:none;">Đăng nhập</a>
        <a class="jl-btn jl-btn-small" href="${ctx}/register">Đăng ký</a>
      </c:if>
    </div>
  </div>
</header>

<c:if test="${loggedIn}">
  <aside class="jl-global-sidebar" aria-label="Menu tài khoản">
    <div class="jl-sidebar-brand">
      <a class="jl-logo-brand" href="${ctx}/dashboard">
        <span class="jl-logo-badge">り</span>
        <span class="jl-logo-text">RIKI<span class="riki-brand-sub">日本語</span></span>
      </a>
    </div>
    <jsp:include page="/WEB-INF/views/partials/sidebar_user.jsp"/>
  </aside>
</c:if>
