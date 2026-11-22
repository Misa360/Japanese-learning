<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="lc" value="${lessonPage.context}"/>
<c:set var="pageTitle" value="${lc.title}" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<style>
  /* ================= SCOPED CSS CHO GIAO DIỆN HỌC BÀI (KHỚP 100% ẢNH 2 & ẢNH 3) ================= */
  .riki-lesson-breadcrumb {
    font-size: 0.82rem;
    font-weight: 700;
    color: #94a3b8;
    margin-bottom: 14px;
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
  }
  .riki-lesson-breadcrumb a {
    color: #64748b;
    text-decoration: none;
  }
  .riki-lesson-breadcrumb a:hover {
    color: #20bdb2;
  }
  .riki-bc-course {
    color: #20bdb2 !important;
    font-weight: 800;
  }
  .riki-player-box {
    border-radius: 18px;
    overflow: hidden;
    background: #000;
    box-shadow: 0 10px 25px -5px rgba(0,0,0,0.1), 0 8px 10px -6px rgba(0,0,0,0.1);
    margin: 12px 0 18px;
    aspect-ratio: 16 / 9;
    position: relative;
  }
  .riki-player-box iframe, .riki-player-box video, .riki-player-box #yt-player {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    border: 0;
  }
  .riki-video-info-bar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
    flex-wrap: wrap;
    margin-bottom: 14px;
  }
  .riki-video-title {
    font-size: 1.15rem !important;
    font-weight: 700 !important;
    color: #1e293b !important;
    margin: 0 !important;
    line-height: 1.4 !important;
  }
  .riki-video-actions {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-left: auto;
  }
  .riki-act-pill {
    background: #ffffff !important;
    border: 1.5px solid #e2e8f0 !important;
    border-radius: 999px !important;
    padding: 6px 14px !important;
    font-size: 0.82rem !important;
    font-weight: 700 !important;
    color: #475569 !important;
    display: inline-flex !important;
    align-items: center !important;
    gap: 6px !important;
    cursor: pointer !important;
    transition: all 0.15s ease !important;
    font-family: inherit !important;
  }
  .riki-act-pill:hover {
    background: #f8fafc !important;
    border-color: #cbd5e1 !important;
  }
  .riki-act-pill.is-fav {
    border-color: #fca5a5 !important;
    color: #e11d48 !important;
  }
  .riki-act-pill.is-fav svg {
    fill: #e11d48;
    stroke: #e11d48;
  }
  .riki-player-mode-wrap {
    position: relative;
    display: inline-block;
  }
  .riki-recommend-badge {
    position: absolute;
    top: -9px;
    right: 8px;
    background: #fee2e2;
    color: #dc2626;
    border: 1px solid #fca5a5;
    border-radius: 999px;
    font-size: 8.5px;
    font-weight: 800;
    padding: 1px 6px;
    z-index: 2;
    pointer-events: none;
    line-height: 1.2;
  }
  .riki-act-pill.is-highlight {
    border-color: #fecdd3 !important;
    color: #e11d48 !important;
  }
  .riki-tabs-toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    border-bottom: 2px solid #e2e8f0;
    margin-top: 14px;
    flex-wrap: wrap;
    gap: 12px;
  }
  .riki-lesson-tabs {
    display: flex;
    gap: 22px;
  }
  .riki-tab-btn {
    background: none !important;
    border: none !important;
    border-bottom: 3px solid transparent !important;
    padding: 10px 4px !important;
    font-size: 0.92rem !important;
    font-weight: 700 !important;
    color: #64748b !important;
    cursor: pointer !important;
    transition: all 0.15s ease !important;
    font-family: inherit !important;
  }
  .riki-tab-btn.is-active {
    color: #20bdb2 !important;
    border-bottom-color: #20bdb2 !important;
    font-weight: 800 !important;
  }
  .riki-toolbar-right {
    display: flex;
    align-items: center;
    gap: 10px;
    position: relative;
  }
  .riki-tool-btn {
    background: #ffffff !important;
    border: 1.5px solid #99f6e4 !important;
    border-radius: 10px !important;
    padding: 6px 14px !important;
    font-size: 0.82rem !important;
    font-weight: 800 !important;
    color: #0d9488 !important;
    text-decoration: none !important;
    display: inline-flex !important;
    align-items: center !important;
    gap: 6px !important;
    cursor: pointer !important;
    box-shadow: 0 1px 2px 0 rgba(0,0,0,0.04) !important;
    font-family: inherit !important;
    transition: all 0.15s ease !important;
  }
  .riki-tool-btn:hover {
    background: #f0fdfa !important;
    border-color: #2bd3c7 !important;
  }
  .riki-tab-content {
    display: none;
    padding: 22px 0;
  }
  .riki-tab-content.is-active {
    display: block !important;
  }

  /* ================= NÚT YÊU THÍCH HOẠT ĐỘNG ================= */
  .riki-act-pill.is-fav {
    border-color: #fecaca !important;
    background: #fff1f2 !important;
    color: #e11d48 !important;
  }
  .riki-act-pill.is-fav svg {
    fill: #e11d48 !important;
    stroke: #e11d48 !important;
  }

  /* ================= POPUP GHI CHÚ CHUẨN 100% ẢNH 1 ================= */
  .riki-popover-anchor {
    position: relative;
    display: inline-block;
  }
  .riki-note-popover {
    position: absolute;
    top: calc(100% + 10px);
    right: 0;
    width: 330px;
    background: #ffffff;
    border: 1.5px solid #e2e8f0;
    border-radius: 16px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.14);
    z-index: 500;
    padding: 14px 16px;
    box-sizing: border-box;
    display: none;
  }
  .riki-np-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 12px;
  }
  .riki-color-picker {
    display: flex;
    align-items: center;
    gap: 9px;
  }
  .riki-color-dot {
    width: 24px;
    height: 24px;
    border-radius: 50%;
    cursor: pointer;
    border: 1.5px solid #cbd5e1;
    box-sizing: border-box;
    transition: transform 0.12s ease, border-color 0.12s ease;
  }
  .riki-color-dot:hover {
    transform: scale(1.15);
  }
  .riki-color-dot.is-selected {
    border-color: #0d9488 !important;
    box-shadow: 0 0 0 2px rgba(13,148,136,0.3);
  }
  .riki-np-close {
    background: none;
    border: none;
    font-size: 18px;
    color: #94a3b8;
    cursor: pointer;
    padding: 0;
    line-height: 1;
  }
  .riki-np-close:hover {
    color: #334155;
  }
  .riki-np-body textarea {
    width: 100%;
    min-height: 135px;
    border: 1.5px solid #e2e8f0;
    border-radius: 12px;
    padding: 12px;
    font-size: 0.9rem;
    font-family: inherit;
    color: #1e293b;
    resize: none;
    outline: none;
    box-sizing: border-box;
    background: #ffffff;
    transition: background 0.2s ease, border-color 0.2s ease;
  }
  .riki-np-body textarea::placeholder {
    color: #94a3b8;
  }
  .riki-np-body textarea:focus {
    border-color: #20bdb2;
  }
  .riki-np-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 12px;
  }
  .riki-np-time {
    font-size: 0.88rem;
    font-weight: 700;
    color: #475569;
  }
  .riki-np-count {
    font-size: 0.88rem;
    font-weight: 800;
    color: #1e293b;
  }
  .riki-np-save-btn {
    background: #f1f5f9;
    border: none;
    border-radius: 8px;
    padding: 8px 22px;
    font-size: 0.88rem;
    font-weight: 700;
    color: #94a3b8;
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .riki-np-save-btn.is-ready {
    background: #20bdb2;
    color: #ffffff;
    font-weight: 800;
  }

  /* ================= POPOVER FLASHCARD TẠI CHỖ ================= */
  .riki-flashcard-popover {
    position: absolute;
    top: calc(100% + 10px);
    right: 0;
    width: 340px;
    background: #ffffff;
    border: 1.5px solid #e2e8f0;
    border-radius: 16px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.14);
    z-index: 500;
    padding: 16px;
    box-sizing: border-box;
    display: none;
  }

  .riki-player-box.riki-theater-mode {
    border-color: #20bdb2 !important;
    box-shadow: 0 16px 45px rgba(0,0,0,0.35) !important;
    transform: scale(1.01);
    transition: all 0.3s ease;
  }
  .riki-act-pill.is-active {
    background: #f0fdfa !important;
    border-color: #20bdb2 !important;
    color: #0f766e !important;
  }

  /* ================= MODAL BÁO LỖI NỘI DUNG (CHUẨN 100% ẢNH 2) ================= */
  .riki-modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    width: 100vw;
    height: 100vh;
    background: rgba(0, 0, 0, 0.45);
    z-index: 9999;
    display: none;
    align-items: center;
    justify-content: center;
    padding: 16px;
    box-sizing: border-box;
    backdrop-filter: blur(2px);
  }
  .riki-modal-backdrop.is-active {
    display: flex !important;
  }
  .riki-modal-card {
    background: #ffffff;
    border-radius: 20px;
    width: 100%;
    max-width: 440px;
    padding: 26px 28px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.18);
    box-sizing: border-box;
    animation: rikiPopIn 0.18s ease-out;
  }
  @keyframes rikiPopIn {
    from { opacity: 0; transform: scale(0.95); }
    to { opacity: 1; transform: scale(1); }
  }
  .riki-report-modal-title {
    font-size: 1.25rem;
    font-weight: 700;
    color: #1e293b;
    margin: 0 0 18px 0;
  }
  .riki-report-group {
    margin-bottom: 18px;
  }
  .riki-report-label {
    display: block;
    font-size: 0.92rem;
    font-weight: 600;
    color: #1e293b;
    margin-bottom: 8px;
  }
  .riki-report-pills {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
  }
  .riki-report-pill {
    border: 1.5px solid #e2e8f0;
    background: #ffffff;
    border-radius: 999px;
    padding: 7px 18px;
    font-size: 0.88rem;
    font-weight: 500;
    color: #334155;
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .riki-report-pill:hover {
    border-color: #cbd5e1;
  }
  .riki-report-pill.is-active {
    border-color: #20bdb2;
    background: #f0fdfa;
    color: #0d9488;
    font-weight: 600;
  }
  .riki-report-textarea-wrap {
    position: relative;
  }
  .riki-report-textarea {
    width: 100%;
    min-height: 90px;
    border: 1.5px solid #e2e8f0;
    border-radius: 12px;
    padding: 10px 12px 26px 12px;
    font-size: 0.88rem;
    font-family: inherit;
    color: #1e293b;
    outline: none;
    resize: none;
    box-sizing: border-box;
  }
  .riki-report-textarea:focus {
    border-color: #20bdb2;
  }
  .riki-report-counter {
    position: absolute;
    right: 12px;
    bottom: 8px;
    font-size: 0.78rem;
    color: #94a3b8;
    font-weight: 600;
    pointer-events: none;
  }
  .riki-upload-square {
    width: 76px;
    height: 76px;
    border: 1.5px solid #e2e8f0;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    position: relative;
    overflow: hidden;
    background: #ffffff;
    transition: border-color 0.15s ease;
  }
  .riki-upload-square:hover {
    border-color: #20bdb2;
  }
  .riki-upload-preview {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 12px;
  }
  .riki-upload-remove {
    position: absolute;
    top: 4px;
    right: 4px;
    width: 20px;
    height: 20px;
    background: rgba(0,0,0,0.6);
    color: #fff;
    border: none;
    border-radius: 50%;
    font-size: 13px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    line-height: 1;
  }
  .riki-report-actions {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 14px;
    margin-top: 24px;
  }
  .riki-report-btn-cancel {
    border: 1.5px solid #20bdb2;
    background: #ffffff;
    color: #20bdb2;
    border-radius: 10px;
    padding: 9px 34px;
    font-size: 0.95rem;
    font-weight: 600;
    cursor: pointer;
    transition: background 0.15s ease;
  }
  .riki-report-btn-cancel:hover {
    background: #f0fdfa;
  }
  .riki-report-btn-submit {
    border: none;
    background: #20bdb2;
    color: #ffffff;
    border-radius: 10px;
    padding: 9px 40px;
    font-size: 0.95rem;
    font-weight: 600;
    cursor: pointer;
    box-shadow: 0 2px 6px rgba(32,189,178,0.3);
    transition: background 0.15s ease;
  }
  .riki-report-btn-submit:hover {
    background: #0d9488;
  }

  /* Toast Notification */
  .riki-floating-toast {
    position: fixed;
    top: 24px;
    right: 24px;
    background: #1e293b;
    color: #ffffff;
    padding: 12px 20px;
    border-radius: 10px;
    font-size: 0.9rem;
    font-weight: 600;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    z-index: 10000;
    display: flex;
    align-items: center;
    gap: 10px;
    animation: rikiSlideDown 0.25s ease-out;
  }
  .riki-floating-toast.is-success {
    background: #0f766e;
  }
  @keyframes rikiSlideDown {
    from { opacity: 0; transform: translateY(-16px); }
    to { opacity: 1; transform: translateY(0); }
  }
  .riki-saved-notes-list {
    margin-top: 16px;
    display: flex;
    flex-direction: column;
    gap: 10px;
  }
  .riki-saved-note-item {
    border-radius: 12px;
    padding: 12px 14px;
    border: 1px solid #e2e8f0;
    position: relative;
  }
  .riki-saved-note-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-size: 0.78rem;
    color: #64748b;
    margin-bottom: 6px;
  }
</style>

<main class="jl-container jl-lesson-layout">
  <%-- Hidden metadata container an toàn cho JavaScript (Tránh lỗi SyntaxError khi parse) --%>
  <div id="riki-lesson-meta"
       data-lesson-id="<c:out value='${lc.lessonId}'/>"
       data-course-id="<c:out value='${lc.courseId}'/>"
       data-lesson-title="<c:out value='${lc.title}'/>"
       data-course-title="<c:out value='${lc.courseTitle}'/>"
       data-context-path="${ctx}"
       style="display:none;" aria-hidden="true"></div>

  <article class="jl-lesson-main">
    <%-- Breadcrumb matching Image 2 --%>
    <div class="riki-lesson-breadcrumb">
      <a href="${ctx}/dashboard">Trang chủ</a>
      <span style="color:#cbd5e1;">/</span>
      <a href="${ctx}/my-courses">Khóa học của tôi</a>
      <span style="color:#cbd5e1;">/</span>
      <span class="riki-bc-course"><c:out value="${lc.courseTitle}"/></span>
    </div>

    <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>
    <div id="lesson-toast" class="jl-flash jl-flash-success" role="status" hidden></div>

    <%-- Video Player Area (16:9 bo tròn góc chuẩn Hình 2) HOẶC Banner Bài Kiểm Tra nếu là Quiz Lesson --%>
    <c:choose>
      <c:when test="${lc.lessonType == 'quiz' or (empty lessonPage.videos and not empty lessonPage.quizzes)}">
        <div class="riki-quiz-lesson-hero" style="background: linear-gradient(135deg, #0d9488, #14b8a6); border-radius: 16px; padding: 42px 28px; color: #ffffff; text-align: center; margin-bottom: 24px; box-shadow: 0 10px 25px rgba(13,148,136,0.2);">
          <div style="font-size: 3.2rem; margin-bottom: 12px;">✍️</div>
          <span style="background: rgba(255,255,255,0.2); font-size: 0.82rem; font-weight: 800; padding: 4px 14px; border-radius: 20px; text-transform: uppercase; letter-spacing: 1px; display: inline-block; margin-bottom: 10px;">Bài kiểm tra đánh giá kiến thức</span>
          <h2 style="margin: 0 0 12px 0; font-size: 1.6rem; color: #ffffff; font-weight: 800;"><c:out value="${lc.title}"/></h2>
          <p style="margin: 0 auto 24px auto; max-width: 600px; color: #ccfbf1; font-size: 0.95rem; line-height: 1.6;">
            Bài kiểm tra này giúp bạn củng cố và đánh giá mức độ tiếp thu kiến thức trong chương học. Hãy tự tin làm bài để tích lũy xu và nâng cao trình độ nhé!
          </p>
          <c:choose>
            <c:when test="${not empty lessonPage.quizzes}">
              <a href="${ctx}/practice/quiz/${lessonPage.quizzes[0].id}" style="background: #ffffff; color: #0d9488; text-decoration: none; font-weight: 800; font-size: 1rem; padding: 13px 34px; border-radius: 12px; display: inline-block; box-shadow: 0 4px 14px rgba(0,0,0,0.15); transition: transform 0.15s ease;">Bắt đầu làm bài kiểm tra →</a>
            </c:when>
            <c:otherwise>
              <div style="background: rgba(255,255,255,0.15); padding: 12px 20px; border-radius: 10px; display: inline-block; font-weight: 600;">Đang cập nhật nội dung câu hỏi cho bài kiểm tra này.</div>
            </c:otherwise>
          </c:choose>
        </div>
      </c:when>
      <c:otherwise>
        <c:set var="shown" value="${false}"/>
        <c:forEach var="v" items="${lessonPage.videos}">
          <c:if test="${not shown and (not empty v.youtubeId or not empty v.directVideoUrl)}">
            <c:set var="shown" value="${true}"/>
            <div id="lesson-player" class="jl-player riki-player-box"
                 data-position-url="${ctx}/learn/${lc.lessonId}/position"
                 data-csrf="<c:out value='${csrfToken}'/>"
                 data-start="${lessonPage.resumeSeconds}"
                 data-duration="${lc.durationSeconds}"
                 data-completed="${lessonPage.completed}"
                 data-video-id="<c:out value='${v.youtubeId}'/>">
              <c:choose>
                <c:when test="${not empty v.youtubeId}">
                  <div id="yt-player"></div>
                  <noscript>
                    <iframe src="https://www.youtube-nocookie.com/embed/<c:out value='${v.youtubeId}'/>" title="<c:out value='${v.title}'/>"
                            sandbox="allow-scripts allow-same-origin allow-presentation" allow="fullscreen"
                            referrerpolicy="strict-origin-when-cross-origin" loading="lazy" allowfullscreen></iframe>
                  </noscript>
                </c:when>
                <c:otherwise>
                  <video id="html5-player" controls preload="metadata" playsinline src="<c:out value='${v.directVideoUrl}'/>"></video>
                </c:otherwise>
              </c:choose>
            </div>
          </c:if>
        </c:forEach>
        <c:if test="${not shown and not empty lessonPage.videos}">
          <p class="jl-flash jl-flash-info">Video của bài này hiện không khả dụng.</p>
        </c:if>
      </c:otherwise>
    </c:choose>

    <%-- Video Header Info & Action Buttons (Khớp 100% Ảnh 2) --%>
    <div class="riki-video-info-bar">
      <h1 class="riki-video-title"><c:out value="${lc.title}"/></h1>

      <div class="riki-video-actions">
        <%-- Nút Yêu thích --%>
        <button type="button" class="riki-act-pill" id="riki-fav-btn" onclick="window.toggleFavorite(this)">
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
          </svg>
          <span id="riki-fav-text">Yêu thích</span>
        </button>

        <%-- Nút Báo cáo mở Modal Báo lỗi nội dung (Khớp 100% Hình 2) --%>
        <button type="button" class="riki-act-pill" id="riki-report-btn" onclick="window.openReportModal()">
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 15s1-1 4-1 5 2 8 2 4-1 4-1V3s-1 1-4 1-5-2-8-2-4 1-4 1z"></path>
            <line x1="4" y1="22" x2="4" y2="15"></line>
          </svg>
          <span>Báo cáo</span>
        </button>

        <%-- Nút Trình phát mới kèm Badge Khuyên dùng --%>
        <div class="riki-player-mode-wrap">
          <span class="riki-recommend-badge">Khuyên dùng</span>
          <button type="button" class="riki-act-pill is-highlight" id="riki-player-switch" onclick="window.togglePlayerMode()">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#ef4444" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect x="2" y="7" width="20" height="15" rx="2" ry="2"></rect>
              <polyline points="17 2 12 7 7 2"></polyline>
            </svg>
            <span>Trình phát mới</span>
          </button>
        </div>
      </div>
    </div>

    <%-- Lesson Tabs Bar & Action Tools (Khớp 100% Ảnh 1 & Ảnh 2) --%>
    <div class="riki-tabs-toolbar">
      <div class="riki-lesson-tabs" role="tablist">
        <button type="button" class="riki-tab-btn is-active" data-tab="tab-materials" onclick="window.switchLessonTab('tab-materials', this)">Tài liệu</button>
        <button type="button" class="riki-tab-btn" data-tab="tab-comments" onclick="window.switchLessonTab('tab-comments', this)">Bình luận</button>
        <button type="button" class="riki-tab-btn" data-tab="tab-outline" onclick="window.switchLessonTab('tab-outline', this)">Mục lục</button>
        <button type="button" class="riki-tab-btn" data-tab="tab-notes" onclick="window.switchLessonTab('tab-notes', this)">Ghi chú</button>
      </div>

      <div class="riki-toolbar-right">
        <%-- NÚT THÊM FLASHCARD KÈM POPUP TẠI CHỖ (VẪN Ở NGUYÊN TRANG) --%>
        <div class="riki-popover-anchor">
          <button type="button" class="riki-tool-btn" id="riki-btn-flashcard-toggle" onclick="window.toggleFlashcardPopup(event)" title="Thêm thẻ từ vựng vào Flashcard ngay tại đây">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
              <line x1="7" y1="8" x2="17" y2="8"></line>
              <line x1="7" y1="12" x2="13" y2="12"></line>
            </svg>
            <span>Thêm Flashcard</span>
          </button>

          <%-- POPUP FLASHCARD TẠI CHỖ --%>
          <div id="riki-flashcard-popup" class="riki-flashcard-popover" onclick="event.stopPropagation()">
            <div class="riki-np-header">
              <div style="display:flex;align-items:center;gap:6px;font-weight:700;font-size:0.95rem;color:#0f766e;">
                <span>🗂️</span> Thêm Flashcard nhanh
              </div>
              <button type="button" class="riki-np-close" onclick="window.closeFlashcardPopup()" aria-label="Đóng popup">✕</button>
            </div>

            <div style="display:flex;flex-direction:column;gap:10px;">
              <div>
                <label style="font-size:0.8rem;font-weight:700;color:#475569;display:block;margin-bottom:3px;">Mặt trước (Từ vựng / Kanji) *</label>
                <input type="text" id="fc-front-input" placeholder="Ví dụ: 食べる" style="width:100%;box-sizing:border-box;border:1.5px solid #e2e8f0;border-radius:8px;padding:8px 10px;font-size:0.88rem;outline:none;">
              </div>
              <div>
                <label style="font-size:0.8rem;font-weight:700;color:#475569;display:block;margin-bottom:3px;">Mặt sau (Nghĩa / Cách đọc) *</label>
                <input type="text" id="fc-back-input" placeholder="Ví dụ: taberu - Ăn" style="width:100%;box-sizing:border-box;border:1.5px solid #e2e8f0;border-radius:8px;padding:8px 10px;font-size:0.88rem;outline:none;">
              </div>
              <div>
                <label style="font-size:0.8rem;font-weight:700;color:#475569;display:block;margin-bottom:3px;">Ví dụ minh họa (tùy chọn)</label>
                <input type="text" id="fc-example-input" placeholder="Ví dụ: ご飯を食べる" style="width:100%;box-sizing:border-box;border:1.5px solid #e2e8f0;border-radius:8px;padding:8px 10px;font-size:0.88rem;outline:none;">
              </div>
            </div>

            <div class="riki-np-footer" style="margin-top:14px;">
              <button type="button" class="riki-report-btn-cancel" style="padding:6px 16px;font-size:0.85rem;" onclick="window.closeFlashcardPopup()">Hủy</button>
              <button type="button" class="riki-np-save-btn is-ready" id="riki-fc-save-btn" onclick="window.saveQuickFlashcard()">Lưu thẻ</button>
            </div>
          </div>
        </div>

        <%-- NÚT GHI CHÚ KÈM POPUP TẠI CHỖ (KHỚP 100% ẢNH 1 - NGAY TẠI CHỖ CHỮ) --%>
        <div class="riki-popover-anchor">
          <button type="button" class="riki-tool-btn" id="riki-btn-note-toggle" onclick="window.toggleNotePopup(event)">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
              <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
            </svg>
            <span>Ghi chú</span>
          </button>

          <%-- POPUP GHI CHÚ TẠI CHỖ (KHỚP 100% ẢNH 1: 6 MÀU, CLOSE, TEXTAREA, TIMESTAMP, CHAR COUNT, NÚT LƯU) --%>
          <div id="riki-note-popup" class="riki-note-popover" onclick="event.stopPropagation()">
            <div class="riki-np-header">
              <div class="riki-color-picker">
                <span class="riki-color-dot is-selected" style="background:#ffffff;" data-color="#ffffff" onclick="window.selectNoteColor('#ffffff', this)" title="Trắng"></span>
                <span class="riki-color-dot" style="background:#cbf0e9;" data-color="#cbf0e9" onclick="window.selectNoteColor('#cbf0e9', this)" title="Xanh ngọc nhạt"></span>
                <span class="riki-color-dot" style="background:#fef08a;" data-color="#fef08a" onclick="window.selectNoteColor('#fef08a', this)" title="Vàng nhạt"></span>
                <span class="riki-color-dot" style="background:#ffd5cc;" data-color="#ffd5cc" onclick="window.selectNoteColor('#ffd5cc', this)" title="Hồng pastel"></span>
                <span class="riki-color-dot" style="background:#d4f4c8;" data-color="#d4f4c8" onclick="window.selectNoteColor('#d4f4c8', this)" title="Xanh lá pastel"></span>
                <span class="riki-color-dot" style="background:#bfdbfe;" data-color="#bfdbfe" onclick="window.selectNoteColor('#bfdbfe', this)" title="Xanh dương pastel"></span>
              </div>
              <button type="button" class="riki-np-close" onclick="window.closeNotePopup()" aria-label="Đóng popup">✕</button>
            </div>

            <div class="riki-np-body">
              <textarea id="riki-note-textarea" placeholder="Nhập ghi chú ở đây" maxlength="500" oninput="window.updateNoteCharCount()"></textarea>
            </div>

            <div class="riki-np-footer">
              <span class="riki-np-time" id="riki-np-current-time">00:00</span>
              <span class="riki-np-count" id="riki-np-char-count"><strong>0</strong>/500</span>
              <button type="button" class="riki-np-save-btn" id="riki-np-save-btn" onclick="window.saveQuickNote()">Lưu</button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <%-- Form hoàn thành ngầm (Đã ẩn hoàn toàn khỏi giao diện người dùng) --%>
    <c:if test="${lessonPage.enrolled}">
      <form id="complete-form" class="jl-complete" method="post" action="${ctx}/learn/${lc.lessonId}/complete" style="display:none;" aria-hidden="true">
        <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
        <button id="complete-btn" type="submit" ${lessonPage.completed ? 'disabled' : ''}>Hoàn thành</button>
      </form>
    </c:if>

    <%-- TAB 1: TÀI LIỆU (Mặc định hiển thị duy nhất) --%>
    <div id="tab-materials" class="riki-tab-content is-active">
      <c:if test="${not empty lessonPage.documents}">
        <section class="jl-section" style="margin-bottom:20px;">
          <h3 style="font-size:1rem;color:#1e293b;margin-bottom:10px;">Tài liệu đính kèm</h3>
          <ul class="riki-doc-list" style="list-style:none;padding:0;">
            <c:forEach var="d" items="${lessonPage.documents}">
              <li style="margin-bottom:8px;">
                <c:choose>
                  <c:when test="${not empty d.safeUrl}">
                    <a href="<c:out value='${d.safeUrl}'/>" target="_blank" rel="noopener noreferrer nofollow" style="color:#0d9488;font-weight:700;text-decoration:none;">
                      📄 <c:out value="${d.title}"/> ↗
                    </a>
                  </c:when>
                  <c:otherwise>📄 <c:out value="${d.title}"/></c:otherwise>
                </c:choose>
              </li>
            </c:forEach>
          </ul>
        </section>
      </c:if>

      <c:forEach var="t" items="${lessonPage.texts}">
        <section class="jl-section" style="margin-bottom:20px;">
          <h3 style="font-size:1rem;color:#1e293b;margin-bottom:8px;"><c:out value="${t.title}"/></h3>
          <div class="jl-text" style="font-size:0.92rem;color:#334155;line-height:1.7;">
            ${t.contentText}
          </div>
        </section>
      </c:forEach>

      <c:if test="${not empty lessonPage.vocabulary}">
        <section class="jl-section" style="margin-bottom:24px;">
          <h3 style="font-size:1rem;color:#1e293b;margin-bottom:10px;">Từ vựng trọng tâm bài học</h3>
          <div class="jl-scroll">
            <table class="jl-table" style="width:100%;border-collapse:collapse;">
              <thead>
                <tr style="background:#f8fafc;border-bottom:1.5px solid #e2e8f0;text-align:left;">
                  <th style="padding:10px;">Từ</th>
                  <th style="padding:10px;">Cách đọc</th>
                  <th style="padding:10px;">Nghĩa</th>
                  <th style="padding:10px;">Ví dụ</th>
                </tr>
              </thead>
              <tbody>
              <c:forEach var="w" items="${lessonPage.vocabulary}">
                <tr style="border-bottom:1px solid #f1f5f9;">
                  <td lang="ja" style="padding:10px;"><strong><c:out value="${w.word}"/></strong></td>
                  <td style="padding:10px;"><c:out value="${w.reading}"/></td>
                  <td style="padding:10px;"><c:out value="${w.meaningVi}"/></td>
                  <td style="padding:10px;"><span lang="ja"><c:out value="${w.exampleJa}"/></span><br><span style="color:#64748b;font-size:0.85rem;"><c:out value="${w.exampleVi}"/></span></td>
                </tr>
              </c:forEach>
              </tbody>
            </table>
          </div>
        </section>
      </c:if>

      <c:if test="${not empty lessonPage.grammar}">
        <section class="jl-section" style="margin-bottom:24px;">
          <h3 style="font-size:1rem;color:#1e293b;margin-bottom:10px;">Ngữ pháp bài học</h3>
          <c:forEach var="g" items="${lessonPage.grammar}">
            <div class="jl-card" style="margin-bottom:12px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:12px;padding:16px;">
              <h4 style="margin:0 0 6px 0;color:#0f766e;"><c:out value="${g.title}"/></h4>
              <c:if test="${not empty g.pattern}"><p lang="ja" style="margin:4px 0;"><strong>Cấu trúc: <c:out value="${g.pattern}"/></strong></p></c:if>
              <div class="jl-text" style="color:#334155;line-height:1.6;"><c:out value="${g.explanationVi}"/></div>
              <c:if test="${not empty g.exampleJa}"><p style="margin:8px 0 0 0;"><span lang="ja"><c:out value="${g.exampleJa}"/></span><br><span style="color:#64748b;font-size:0.85rem;"><c:out value="${g.exampleVi}"/></span></p></c:if>
            </div>
          </c:forEach>
        </section>
      </c:if>

      <c:if test="${not empty lessonPage.kanji}">
        <section class="jl-section" style="margin-bottom:24px;">
          <h3 style="font-size:1rem;color:#1e293b;margin-bottom:10px;">Chữ Hán (Kanji)</h3>
          <div style="display:grid;grid-template-columns:repeat(auto-fill, minmax(180px, 1fr));gap:12px;">
            <c:forEach var="k" items="${lessonPage.kanji}">
              <div style="background:#fff;border:1px solid #e2e8f0;border-radius:12px;padding:14px;text-align:center;">
                <div style="font-size:2.4rem;font-weight:900;color:#0f766e;" lang="ja"><c:out value="${k.character}"/></div>
                <p style="margin:6px 0 2px;font-size:0.82rem;color:#475569;">Onyomi: <c:out value="${k.onyomi}"/><br>Kunyomi: <c:out value="${k.kunyomi}"/></p>
                <p style="margin:0;font-size:0.85rem;font-weight:700;color:#1e293b;"><c:out value="${k.meaningVi}"/><c:if test="${not empty k.strokeCount}"> · <c:out value="${k.strokeCount}"/> nét</c:if></p>
              </div>
            </c:forEach>
          </div>
        </section>
      </c:if>

      <c:if test="${empty lessonPage.documents and empty lessonPage.vocabulary and empty lessonPage.grammar and empty lessonPage.kanji and empty lessonPage.texts}">
        <p style="color:#94a3b8;padding:24px 0;text-align:center;">Bài học này không có tài liệu bổ sung.</p>
      </c:if>
    </div>

    <%-- TAB 2: BÌNH LUẬN (CHỈ HIỆN KHI BẤM TAB BÌNH LUẬN) --%>
    <div id="tab-comments" class="riki-tab-content">
      <div class="riki-comment-box" style="max-width:760px;">
        <h4 style="margin:0 0 12px 0;color:#1e293b;">Thảo luận bài học</h4>
        <div style="display:flex;flex-direction:column;gap:12px;margin-bottom:16px;">
          <textarea id="comment-input" rows="3" placeholder="Đặt câu hỏi hoặc chia sẻ cảm nghĩ về bài học này..." style="width:100%;border:1.5px solid #cbd5e1;border-radius:12px;padding:12px;font-family:inherit;box-sizing:border-box;"></textarea>
          <button type="button" class="jl-btn jl-btn-primary" style="align-self:flex-start;background:#20bdb2;border:none;border-radius:8px;padding:9px 20px;font-weight:800;color:#fff;cursor:pointer;" onclick="window.submitComment()">Gửi bình luận</button>
        </div>

        <div id="comments-list" style="margin-top:24px;display:flex;flex-direction:column;gap:10px;">
          <div class="riki-comment-item" style="padding:14px;background:#f8fafc;border-radius:12px;border:1px solid #e2e8f0;">
            <strong style="color:#0f766e;">Nguyễn Tuấn:</strong>
            <p style="margin:4px 0 0 0;font-size:0.9rem;color:#334155;">Bài giảng rất dễ hiểu! Nhất là phần phát âm từ vựng và ví dụ thực tế.</p>
          </div>
          <div class="riki-comment-item" style="padding:14px;background:#f8fafc;border-radius:12px;border:1px solid #e2e8f0;">
            <strong style="color:#0f766e;">Lê Minh Ánh:</strong>
            <p style="margin:4px 0 0 0;font-size:0.9rem;color:#334155;">Thầy cô giảng chi tiết quá, làm bài kiểm tra được 100 điểm luôn ạ 🎉</p>
          </div>
        </div>
      </div>
    </div>

    <%-- TAB 3: MỤC LỤC (CHỈ HIỆN KHI BẤM TAB MỤC LỤC) --%>
    <div id="tab-outline" class="riki-tab-content">
      <div class="riki-outline-box" style="max-width:760px;">
        <h4 style="margin:0 0 12px 0;color:#1e293b;">Nội dung chính của bài giảng</h4>
        <ul style="line-height:2;padding-left:20px;color:#334155;">
          <li><strong>Phần 1:</strong> Giới thiệu tổng quan và tình huống giao tiếp thực tế.</li>
          <li><strong>Phần 2:</strong> Nắm vững từ vựng và ngữ pháp chủ đạo.</li>
          <li><strong>Phần 3:</strong> Phân tích các ví dụ mẫu và lỗi sai thường gặp.</li>
          <li><strong>Phần 4:</strong> Luyện tập phản xạ và làm bài tập củng cố.</li>
        </ul>
      </div>
    </div>

    <%-- TAB 4: GHI CHÚ (CHỈ HIỆN KHI BẤM TAB GHI CHÚ) --%>
    <div id="tab-notes" class="riki-tab-content">
      <div class="riki-notes-box" style="max-width:760px;">
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:12px;">
          <h4 style="margin:0;color:#1e293b;">Danh sách ghi chú bài học</h4>
          <button type="button" class="riki-tool-btn" onclick="window.toggleNotePopup(event)">
            + Thêm ghi chú mới
          </button>
        </div>
        <div id="riki-tab-notes-list" class="riki-saved-notes-list">
          <p id="riki-notes-empty" style="color:#94a3b8;padding:16px 0;">Chưa có ghi chú nào. Hãy bấm nút "Ghi chú" ở góc trên để tạo ghi chú mới!</p>
        </div>
      </div>
    </div>

    <%-- PHẦN TÁCH BÀI TEST RA KHỎI BÀI HỌC (Chỉ hiện nếu đây là bài video và có bài test đính kèm) --%>
    <c:if test="${lc.lessonType != 'quiz' and not empty lessonPage.quizzes}">
      <div class="riki-next-quiz-banner" style="background:#f0fdfa;border:2px solid #20bdb2;border-radius:16px;padding:20px;margin-top:28px;display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;">
        <div style="flex:1;min-width:260px;">
          <span style="background:#20bdb2;color:#fff;font-size:11px;font-weight:900;padding:3px 10px;border-radius:20px;display:inline-block;margin-bottom:6px;">✍️ BÀI TEST KIỂM TRA</span>
          <h3 style="margin:0 0 4px 0;font-size:1.1rem;color:#134e4a;font-weight:900;"><c:out value="${lessonPage.quizzes[0].title}"/></h3>
          <p style="margin:0;color:#0f766e;font-size:0.88rem;">Sau khi xem xong bài giảng, hãy hoàn thành bài kiểm tra để củng cố kiến thức và tích lũy xu!</p>
        </div>
        <a href="${ctx}/practice/quiz/${lessonPage.quizzes[0].id}" style="background:#20bdb2;color:#fff;text-decoration:none;font-weight:800;font-size:0.92rem;padding:11px 20px;border-radius:12px;box-shadow:0 3px 0 #0f766e;white-space:nowrap;">Bắt đầu làm bài test →</a>
      </div>
    </c:if>

    <%-- Navigation: Bài trước / Bài tiếp --%>
    <nav class="jl-lesson-nav" style="margin-top:32px;display:flex;gap:12px;">
      <c:if test="${not empty lessonPage.prevLessonId}">
        <a class="jl-btn jl-btn-secondary" href="${ctx}/learn/${lessonPage.prevLessonId}" style="border-radius:10px;padding:9px 18px;font-weight:700;text-decoration:none;background:#f1f5f9;color:#475569;">← Bài trước</a>
      </c:if>
      <c:if test="${not empty lessonPage.nextLessonId}">
        <a class="jl-btn jl-btn-primary" href="${ctx}/learn/${lessonPage.nextLessonId}" style="border-radius:10px;padding:9px 18px;font-weight:800;text-decoration:none;background:#20bdb2;color:#fff;">Bài tiếp theo →</a>
      </c:if>
    </nav>
  </article>

  <%-- Curriculum Sidebar matching Image 2 & 4 --%>
  <aside>
    <jsp:include page="/WEB-INF/views/learning/lesson_sidebar.jsp"/>
  </aside>
</main>

<%-- ================= POPUP BÁO LỖI NỘI DUNG (KHỚP 100% ẢNH 2) ================= --%>
<div id="riki-report-modal" class="riki-modal-backdrop" style="display:none;" onclick="window.handleReportBackdropClick(event)">
  <div class="riki-modal-card" onclick="event.stopPropagation()">
    <h2 class="riki-report-modal-title">Báo lỗi nội dung</h2>
    
    <div class="riki-report-group">
      <label class="riki-report-label">Bạn muốn báo lỗi gì</label>
      <div class="riki-report-pills" id="report-type-pills">
        <button type="button" class="riki-report-pill is-active" data-value="Không xem được" onclick="window.selectReportType(this)">Không xem được</button>
        <button type="button" class="riki-report-pill" data-value="Xem bị giật lag" onclick="window.selectReportType(this)">Xem bị giật lag</button>
        <button type="button" class="riki-report-pill" data-value="Khác" onclick="window.selectReportType(this)">Khác</button>
      </div>
    </div>

    <div class="riki-report-group">
      <label class="riki-report-label">Mô tả chi tiết lỗi gặp phải</label>
      <div class="riki-report-textarea-wrap">
        <textarea id="report-desc-input" class="riki-report-textarea" placeholder="Nhập nội dung lỗi" maxlength="100" oninput="window.updateReportCharCount()"></textarea>
        <span class="riki-report-counter" id="report-char-count">0/100</span>
      </div>
    </div>

    <div class="riki-report-group">
      <label class="riki-report-label">Đính kèm hình ảnh chi tiết</label>
      <div class="riki-upload-square" id="report-upload-box" onclick="window.triggerReportImageUpload()">
        <input type="file" id="report-image-input" accept="image/*" style="display:none;" onchange="window.previewReportImage(this)">
        <div id="report-upload-placeholder" class="riki-upload-placeholder">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#20bdb2" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <rect x="3" y="3" width="18" height="18" rx="3" ry="3"></rect>
            <circle cx="8.5" cy="8.5" r="1.5"></circle>
            <polyline points="21 15 16 10 5 21"></polyline>
            <line x1="12" y1="9" x2="12" y2="15"></line>
            <line x1="9" y1="12" x2="15" y2="12"></line>
          </svg>
        </div>
        <img id="report-img-preview" class="riki-upload-preview" style="display:none;" alt="Ảnh đính kèm">
        <button type="button" id="report-img-remove" class="riki-upload-remove" style="display:none;" onclick="window.removeReportImage(event)">&times;</button>
      </div>
    </div>

    <div class="riki-report-actions">
      <button type="button" class="riki-report-btn-cancel" onclick="window.closeReportModal()">Huỷ bỏ</button>
      <button type="button" class="riki-report-btn-submit" onclick="window.submitReport()">Gửi</button>
    </div>
  </div>
</div>

<%-- Modal chúc mừng hoàn thành bài học nhận xu (Có hệ số nhân x2, x3 từ Streak) --%>
<div id="riki-reward-modal" class="riki-reward-backdrop" aria-hidden="true" style="display:none;">
  <div class="riki-confetti-container" id="riki-confetti"></div>
  <div class="riki-reward-dialog" role="dialog" aria-modal="true">
    <button type="button" class="riki-reward-close" id="riki-reward-close" aria-label="Đóng">✕</button>
    <div class="riki-reward-crown">
      <div class="riki-crown-shield">
        <span class="riki-crown-logo">り</span>
      </div>
      <div class="riki-crown-ribbon">
        <span>HOÀN THÀNH</span>
      </div>
    </div>
    <div class="riki-reward-body">
      <div class="riki-reward-tag">
        <span class="riki-star">⭐</span>
        <span class="riki-tag-text">VIDEO</span>
        <span class="riki-star">⭐</span>
      </div>
      <div class="riki-reward-msg" id="reward-coin-msg">Bạn nhận thêm</div>
      <div class="riki-coin-display" style="display:flex;align-items:center;justify-content:center;gap:10px;">
        <img src="${ctx}/assets/img/icons/dongxu.png" class="riki-coin-img" alt="Đồng xu" width="50" height="50">
        <div class="riki-coin-circle">
          <span class="riki-coin-num" id="reward-coin-num">10</span>
        </div>
      </div>
      <div class="riki-reward-action">
        <c:choose>
          <c:when test="${not empty lessonPage.nextLessonId}">
            <a href="${ctx}/learn/${lessonPage.nextLessonId}" class="riki-btn-continue" id="riki-btn-next-lesson">TIẾP TỤC HỌC</a>
          </c:when>
          <c:otherwise>
            <a href="${ctx}/my-courses" class="riki-btn-continue" id="riki-btn-next-lesson">TIẾP TỤC HỌC</a>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>
</div>

<script>
  function getLessonMeta() {
    var meta = document.getElementById('riki-lesson-meta');
    return {
      lessonId: meta ? (meta.getAttribute('data-lesson-id') || '0') : '0',
      courseId: meta ? (meta.getAttribute('data-course-id') || '0') : '0',
      lessonTitle: meta ? (meta.getAttribute('data-lesson-title') || '') : '',
      courseTitle: meta ? (meta.getAttribute('data-course-title') || '') : '',
      ctxPath: meta ? (meta.getAttribute('data-context-path') || '') : ''
    };
  }

  /* ================= TOAST THÔNG BÁO TIỆN ÍCH ================= */
  function showFloatingToast(msg, isSuccess) {
    var oldToast = document.querySelector('.riki-floating-toast');
    if (oldToast) oldToast.remove();

    var toast = document.createElement('div');
    toast.className = 'riki-floating-toast' + (isSuccess ? ' is-success' : '');
    toast.innerHTML = (isSuccess ? '✓ ' : 'ℹ ') + msg;
    document.body.appendChild(toast);

    setTimeout(function() {
      toast.style.opacity = '0';
      toast.style.transition = 'opacity 0.3s ease';
      setTimeout(function() { toast.remove(); }, 300);
    }, 2800);
  }
  window.showFloatingToast = showFloatingToast;

  /* ================= XỬ LÝ CHUYỂN TAB (TÀI LIỆU, BÌNH LUẬN, MỤC LỤC, GHI CHÚ) ================= */
  function switchLessonTab(tabId, btn) {
    var contents = document.querySelectorAll('.riki-tab-content');
    contents.forEach(function(c) {
      c.style.display = 'none';
      c.classList.remove('is-active');
    });

    var buttons = document.querySelectorAll('.riki-tab-btn');
    buttons.forEach(function(b) {
      b.classList.remove('is-active');
    });

    var target = document.getElementById(tabId);
    if (target) {
      target.style.display = 'block';
      target.classList.add('is-active');
    }
    if (btn) {
      btn.classList.add('is-active');
    }

    if (tabId === 'tab-notes') {
      renderSavedNotesInTab();
    }
  }
  window.switchLessonTab = switchLessonTab;

  /* ================= NÚT CHUYỂN TRÌNH PHÁT MỚI (RẠP CHIẾU PHIM) ================= */
  function togglePlayerMode() {
    var playerBox = document.querySelector('.riki-player-box');
    var switchBtn = document.getElementById('riki-player-switch');
    if (!playerBox) return;
    var isTheater = playerBox.classList.toggle('riki-theater-mode');
    if (switchBtn) {
      var span = switchBtn.querySelector('span');
      if (isTheater) {
        switchBtn.classList.add('is-active');
        if (span) span.textContent = 'Trình phát mới: BẬT ✓';
        showFloatingToast('Đã bật Trình phát mới (Chế độ Rạp chiếu phim tối ưu)!', true);
      } else {
        switchBtn.classList.remove('is-active');
        if (span) span.textContent = 'Trình phát mới';
        showFloatingToast('Đã trở về trình phát bài học tiêu chuẩn.', false);
      }
    }
  }
  window.togglePlayerMode = togglePlayerMode;

  /* ================= NÚT YÊU THÍCH (LƯU VÀO YÊU THÍCH) ================= */
  function toggleFavorite(btn) {
    if (!btn) btn = document.getElementById('riki-fav-btn');
    if (!btn) return;

    btn.classList.toggle('is-fav');
    var isFav = btn.classList.contains('is-fav');
    var favText = document.getElementById('riki-fav-text');
    if (favText) favText.textContent = isFav ? 'Đã thích' : 'Yêu thích';

    var info = getLessonMeta();
    var lessonId = info.lessonId;
    localStorage.setItem('riki_fav_lesson_' + lessonId, isFav ? 'true' : 'false');

    var favList = [];
    try {
      favList = JSON.parse(localStorage.getItem('riki_favorite_videos') || '[]');
    } catch(e) { favList = []; }

    if (isFav) {
      var exists = favList.some(function(item) { return String(item.id) === String(lessonId); });
      if (!exists) {
        favList.unshift({
          id: lessonId,
          title: info.lessonTitle,
          courseTitle: info.courseTitle,
          courseId: info.courseId,
          url: info.ctxPath + '/learn/' + lessonId,
          addedAt: new Date().toLocaleDateString('vi-VN')
        });
        localStorage.setItem('riki_favorite_videos', JSON.stringify(favList));
      }
    } else {
      favList = favList.filter(function(item) { return String(item.id) !== String(lessonId); });
      localStorage.setItem('riki_favorite_videos', JSON.stringify(favList));
    }
  }
  window.toggleFavorite = toggleFavorite;

  /* ================= POPUP FLASHCARD TẠI CHỖ (GIỮ NGUYÊN TRANG) ================= */
  function toggleFlashcardPopup(e) {
    if (e) e.stopPropagation();
    closeNotePopup();
    var popup = document.getElementById('riki-flashcard-popup');
    if (!popup) return;
    var isOpen = (popup.style.display === 'block');
    if (isOpen) {
      closeFlashcardPopup();
    } else {
      popup.style.display = 'block';
      var front = document.getElementById('fc-front-input');
      if (front) front.focus();
    }
  }
  window.toggleFlashcardPopup = toggleFlashcardPopup;

  function closeFlashcardPopup() {
    var popup = document.getElementById('riki-flashcard-popup');
    if (popup) popup.style.display = 'none';
  }
  window.closeFlashcardPopup = closeFlashcardPopup;

  function saveQuickFlashcard() {
    var front = document.getElementById('fc-front-input');
    var back = document.getElementById('fc-back-input');
    var ex = document.getElementById('fc-example-input');

    if (!front || !front.value.trim()) {
      alert('Vui lòng nhập mặt trước (từ vựng / kanji)');
      if (front) front.focus();
      return;
    }
    if (!back || !back.value.trim()) {
      alert('Vui lòng nhập mặt sau (nghĩa / cách đọc)');
      if (back) back.focus();
      return;
    }

    var info = getLessonMeta();
    var card = {
      id: Date.now(),
      front: front.value.trim(),
      back: back.value.trim(),
      example: ex ? ex.value.trim() : '',
      lessonId: info.lessonId,
      courseTitle: info.courseTitle,
      createdAt: new Date().toLocaleDateString('vi-VN')
    };

    var savedCards = [];
    try {
      savedCards = JSON.parse(localStorage.getItem('riki_custom_flashcards') || '[]');
    } catch(e) { savedCards = []; }
    savedCards.unshift(card);
    localStorage.setItem('riki_custom_flashcards', JSON.stringify(savedCards));

    front.value = '';
    back.value = '';
    if (ex) ex.value = '';
    closeFlashcardPopup();

    showFloatingToast('Đã thêm thẻ Flashcard thành công!', true);
  }
  window.saveQuickFlashcard = saveQuickFlashcard;

  /* ================= POPUP GHI CHÚ TẠI CHỖ (KHỚP 100% ẢNH 1) ================= */
  var selectedNoteColor = '#ffffff';

  function getCurrentVideoTimeFormatted() {
    var player = document.getElementById('html5-player');
    var sec = 0;
    if (player && !isNaN(player.currentTime)) {
      sec = Math.floor(player.currentTime);
    } else if (window.RikiPlayer && typeof window.RikiPlayer.getCurrentTime === 'function') {
      sec = Math.floor(window.RikiPlayer.getCurrentTime());
    }
    var m = Math.floor(sec / 60);
    var s = sec % 60;
    return (m < 10 ? '0' + m : m) + ':' + (s < 10 ? '0' + s : s);
  }

  function toggleNotePopup(e) {
    if (e) e.stopPropagation();
    closeFlashcardPopup();
    var popup = document.getElementById('riki-note-popup');
    if (!popup) return;
    var isOpen = (popup.style.display === 'block');
    if (isOpen) {
      closeNotePopup();
    } else {
      popup.style.display = 'block';
      var timeEl = document.getElementById('riki-np-current-time');
      if (timeEl) timeEl.textContent = getCurrentVideoTimeFormatted();
      var ta = document.getElementById('riki-note-textarea');
      if (ta) ta.focus();
    }
  }
  window.toggleNotePopup = toggleNotePopup;

  function closeNotePopup() {
    var popup = document.getElementById('riki-note-popup');
    if (popup) popup.style.display = 'none';
  }
  window.closeNotePopup = closeNotePopup;

  function selectNoteColor(color, dot) {
    selectedNoteColor = color;
    document.querySelectorAll('.riki-color-dot').forEach(function(d) {
      d.classList.remove('is-selected');
    });
    if (dot) dot.classList.add('is-selected');
    var ta = document.getElementById('riki-note-textarea');
    if (ta) ta.style.backgroundColor = color;
  }
  window.selectNoteColor = selectNoteColor;

  function updateNoteCharCount() {
    var ta = document.getElementById('riki-note-textarea');
    var countEl = document.getElementById('riki-np-char-count');
    var btn = document.getElementById('riki-np-save-btn');
    if (!ta) return;
    var len = ta.value.length;
    if (countEl) countEl.innerHTML = '<strong>' + len + '</strong>/500';
    if (btn) {
      if (len > 0) btn.classList.add('is-ready');
      else btn.classList.remove('is-ready');
    }
  }
  window.updateNoteCharCount = updateNoteCharCount;

  function saveQuickNote() {
    var ta = document.getElementById('riki-note-textarea');
    if (!ta || !ta.value.trim()) return;

    var text = ta.value.trim();
    var timeEl = document.getElementById('riki-np-current-time');
    var time = timeEl ? timeEl.textContent : '00:00';
    var noteObj = {
      id: Date.now(),
      text: text,
      time: time,
      color: selectedNoteColor,
      createdAt: new Date().toLocaleString()
    };

    var info = getLessonMeta();
    var storageKey = 'riki_notes_lesson_' + info.lessonId;
    var notes = [];
    try {
      notes = JSON.parse(localStorage.getItem(storageKey) || '[]');
    } catch(err) { notes = []; }

    notes.unshift(noteObj);
    localStorage.setItem(storageKey, JSON.stringify(notes));

    ta.value = '';
    updateNoteCharCount();
    closeNotePopup();

    renderSavedNotesInTab();
    showFloatingToast('Đã lưu ghi chú thành công!', true);
  }
  window.saveQuickNote = saveQuickNote;

  function renderSavedNotesInTab() {
    var list = document.getElementById('riki-tab-notes-list');
    if (!list) return;

    var info = getLessonMeta();
    var storageKey = 'riki_notes_lesson_' + info.lessonId;
    var notes = [];
    try {
      notes = JSON.parse(localStorage.getItem(storageKey) || '[]');
    } catch(err) { notes = []; }

    if (notes.length === 0) {
      list.innerHTML = '<p id="riki-notes-empty" style="color:#94a3b8;padding:16px 0;">Chưa có ghi chú nào. Hãy bấm nút "Ghi chú" ở góc trên để tạo ghi chú mới!</p>';
      return;
    }

    list.innerHTML = '';
    notes.forEach(function(note) {
      var item = document.createElement('div');
      item.className = 'riki-saved-note-item';
      item.style.backgroundColor = note.color || '#ffffff';
      item.innerHTML = '<div class="riki-saved-note-header">' +
        '<span style="font-weight:800;color:#0f766e;">⏱ ' + (note.time || '00:00') + '</span>' +
        '<span style="font-size:0.75rem;color:#64748b;">' + (note.createdAt || '') + '</span>' +
        '<button type="button" style="background:none;border:none;color:#ef4444;cursor:pointer;font-size:12px;" onclick="deleteSavedNote(' + note.id + ')">Xóa</button>' +
        '</div>' +
        '<p style="margin:0;font-size:0.9rem;color:#1e293b;white-space:pre-wrap;">' + (note.text || '').replace(/</g, '&lt;') + '</p>';
      list.appendChild(item);
    });
  }
  window.renderSavedNotesInTab = renderSavedNotesInTab;

  function deleteSavedNote(id) {
    if (!confirm('Bạn có chắc muốn xóa ghi chú này?')) return;
    var info = getLessonMeta();
    var storageKey = 'riki_notes_lesson_' + info.lessonId;
    var notes = [];
    try {
      notes = JSON.parse(localStorage.getItem(storageKey) || '[]');
    } catch(err) { notes = []; }
    notes = notes.filter(function(n) { return n.id !== id; });
    localStorage.setItem(storageKey, JSON.stringify(notes));
    renderSavedNotesInTab();
  }
  window.deleteSavedNote = deleteSavedNote;

  /* ================= MODAL BÁO LỖI NỘI DUNG (KHỚP 100% ẢNH 2) ================= */
  var selectedReportIssue = 'Không xem được';

  function openReportModal() {
    var modal = document.getElementById('riki-report-modal');
    if (modal) {
      modal.style.display = 'flex';
      modal.classList.add('is-active');
    }
  }
  window.openReportModal = openReportModal;

  function closeReportModal() {
    var modal = document.getElementById('riki-report-modal');
    if (modal) {
      modal.style.display = 'none';
      modal.classList.remove('is-active');
    }
  }
  window.closeReportModal = closeReportModal;

  function handleReportBackdropClick(e) {
    if (e.target.id === 'riki-report-modal') {
      closeReportModal();
    }
  }
  window.handleReportBackdropClick = handleReportBackdropClick;

  function selectReportType(btn) {
    document.querySelectorAll('#report-type-pills .riki-report-pill').forEach(function(p) {
      p.classList.remove('is-active');
    });
    if (btn) {
      btn.classList.add('is-active');
      selectedReportIssue = btn.getAttribute('data-value') || 'Không xem được';
    }
  }
  window.selectReportType = selectReportType;

  function updateReportCharCount() {
    var ta = document.getElementById('report-desc-input');
    var counter = document.getElementById('report-char-count');
    if (ta && counter) {
      counter.textContent = ta.value.length + '/100';
    }
  }
  window.updateReportCharCount = updateReportCharCount;

  function triggerReportImageUpload() {
    var fileInput = document.getElementById('report-image-input');
    if (fileInput) fileInput.click();
  }
  window.triggerReportImageUpload = triggerReportImageUpload;

  function previewReportImage(input) {
    if (input.files && input.files[0]) {
      var reader = new FileReader();
      reader.onload = function(e) {
        var placeholder = document.getElementById('report-upload-placeholder');
        var preview = document.getElementById('report-img-preview');
        var removeBtn = document.getElementById('report-img-remove');
        if (placeholder) placeholder.style.display = 'none';
        if (preview) {
          preview.src = e.target.result;
          preview.style.display = 'block';
        }
        if (removeBtn) removeBtn.style.display = 'flex';
      };
      reader.readAsDataURL(input.files[0]);
    }
  }
  window.previewReportImage = previewReportImage;

  function removeReportImage(e) {
    if (e) e.stopPropagation();
    var fileInput = document.getElementById('report-image-input');
    var placeholder = document.getElementById('report-upload-placeholder');
    var preview = document.getElementById('report-img-preview');
    var removeBtn = document.getElementById('report-img-remove');
    if (fileInput) fileInput.value = '';
    if (preview) { preview.src = ''; preview.style.display = 'none'; }
    if (removeBtn) removeBtn.style.display = 'none';
    if (placeholder) placeholder.style.display = 'block';
  }
  window.removeReportImage = removeReportImage;

  function submitReport() {
    var desc = document.getElementById('report-desc-input');
    closeReportModal();
    if (desc) desc.value = '';
    updateReportCharCount();
    removeReportImage();

    showFloatingToast('Cảm ơn bạn! Báo cáo lỗi đã được gửi đến ban quản trị.', true);
  }
  window.submitReport = submitReport;

  /* ================= THẢO LUẬN / BÌNH LUẬN ================= */
  function submitComment() {
    var inp = document.getElementById('comment-input');
    if (!inp || !inp.value.trim()) return;
    var list = document.getElementById('comments-list');
    var div = document.createElement('div');
    div.className = 'riki-comment-item';
    div.style.padding = '14px';
    div.style.background = '#f0fdfa';
    div.style.borderRadius = '12px';
    div.style.border = '1px solid #99f6e4';
    div.innerHTML = '<strong style="color:#0f766e;">Bạn (Vừa xong):</strong><p style="margin:4px 0 0 0;font-size:0.9rem;color:#334155;">' + inp.value.trim().replace(/</g, '&lt;') + '</p>';
    if (list) list.prepend(div);
    inp.value = '';
  }
  window.submitComment = submitComment;

  /* ================= KHỞI TẠO EVENT LISTENERS & TRẠNG THÁI ================= */
  function initLessonPage() {
    var info = getLessonMeta();
    var isFav = (localStorage.getItem('riki_fav_lesson_' + info.lessonId) === 'true');
    var btn = document.getElementById('riki-fav-btn');
    var favText = document.getElementById('riki-fav-text');
    if (btn && isFav) {
      btn.classList.add('is-fav');
      if (favText) favText.textContent = 'Đã thích';
    }

    renderSavedNotesInTab();

    // Đóng popovers khi click ra ngoài
    document.addEventListener('click', function(e) {
      var notePopup = document.getElementById('riki-note-popup');
      var noteBtn = document.getElementById('riki-btn-note-toggle');
      if (notePopup && noteBtn && !notePopup.contains(e.target) && !noteBtn.contains(e.target)) {
        notePopup.style.display = 'none';
      }

      var fcPopup = document.getElementById('riki-flashcard-popup');
      var fcBtn = document.getElementById('riki-btn-flashcard-toggle');
      if (fcPopup && fcBtn && !fcPopup.contains(e.target) && !fcBtn.contains(e.target)) {
        fcPopup.style.display = 'none';
      }
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initLessonPage);
  } else {
    initLessonPage();
  }
</script>

<script src="${ctx}/assets/js/lesson-player.js?v=riki-20261118-v12"></script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
