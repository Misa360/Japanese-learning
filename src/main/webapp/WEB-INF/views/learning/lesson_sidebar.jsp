<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="isAdmin" value="${fn:toLowerCase(sessionScope.role) == 'admin'}"/>

<%-- Thanh danh sách bài học và chương mục bên phải (Khớp 100% Ảnh 2 & Ảnh 4) --%>
<div class="riki-curriculum-panel" id="riki-curriculum-sidebar">
  <%-- Top Navigation Back Button & Course Header --%>
  <div class="riki-curriculum-header">
    <div style="display:flex;align-items:center;gap:10px;margin-bottom:8px;">
      <a href="${ctx}/my-courses" class="riki-back-circle-btn" title="Quay lại Khóa học của tôi">
        ➔
      </a>
      <span class="riki-curriculum-vip-tag">👑 VIP+</span>
    </div>

    <div class="riki-curriculum-title-row">
      <h2 class="riki-curriculum-course-title">
        <c:out value="${lessonPage.context.courseTitle}"/>
      </h2>
    </div>
    <span class="riki-curriculum-detail-link" aria-label="Khóa học hiện tại">Khóa học hiện tại</span>
  </div>

  <%-- Search Box --%>
  <div class="riki-curriculum-search">
    <span class="riki-search-icon">🔍</span>
    <input type="text" id="riki-sidebar-search-input" placeholder="Tìm kiếm bài học" class="riki-search-input" autocomplete="off">
  </div>

  <%-- Accordion List of Chapters & Lessons --%>
  <div class="riki-curriculum-body" id="riki-curriculum-items">
    <c:set var="currentChapterId" value="-1"/>
    <c:forEach var="item" items="${lessonPage.outline}" varStatus="loop">
      <c:if test="${item.chapterId != currentChapterId}">
        <c:if test="${currentChapterId != -1}">
            </div> <%-- Close previous chapter items --%>
          </div> <%-- Close previous chapter accordion --%>
        </c:if>
        <c:set var="currentChapterId" value="${item.chapterId}"/>

        <div class="riki-chapter-accordion is-open" data-chapter-id="${item.chapterId}">
          <div class="riki-chapter-header" onclick="toggleChapterAccordion(this);">
            <div class="riki-chapter-title"><c:out value="${item.chapterTitle}"/></div>
            <span class="riki-chapter-arrow">⌃</span>
          </div>
          <div class="riki-chapter-lessons">
      </c:if>

      <%-- Single Lesson Item --%>
      <c:set var="isCurrent" value="${item.id == lessonPage.context.lessonId}"/>
      <c:set var="isQuiz" value="${item.lessonType == 'quiz' or fn:containsIgnoreCase(item.title, 'test') or fn:containsIgnoreCase(item.title, 'bài tập') or fn:containsIgnoreCase(item.title, 'kiểm tra')}"/>
      
      <div class="riki-lesson-item ${item.completed ? 'is-completed' : ''} ${isCurrent ? 'is-active' : ''}" data-lesson-title="<c:out value='${fn:toLowerCase(item.title)}'/>">
        <div class="riki-lesson-left">
          <c:choose>
            <%-- Đang xem bài này: icon 3 vạch sóng âm ||| màu xanh ngọc (Khớp Ảnh 4) --%>
            <c:when test="${isCurrent}">
              <span class="riki-item-icon is-current-sound" title="Đang phát">
                <span class="riki-sound-bar"></span>
                <span class="riki-sound-bar"></span>
                <span class="riki-sound-bar"></span>
              </span>
            </c:when>

            <%-- Đã hoàn thành: Vòng tròn xanh ngọc check trắng ✓ (Khớp Ảnh 4) --%>
            <c:when test="${item.completed}">
              <span class="riki-item-icon is-done-check" title="Đã hoàn thành">✓</span>
            </c:when>

            <%-- Bài test: Icon câu hỏi / bút viết --%>
            <c:when test="${isQuiz}">
              <span class="riki-item-icon is-quiz-pill" title="Bài kiểm tra / Test">✍️</span>
            </c:when>

            <%-- Bài chưa học: Badge 0% nhỏ màu xám (Khớp Ảnh 4) --%>
            <c:otherwise>
              <span class="riki-item-icon is-zero-pill" title="Chưa học">0%</span>
            </c:otherwise>
          </c:choose>

          <c:choose>
            <c:when test="${lessonPage.enrolled or item.preview or isAdmin}">
              <a href="${ctx}/learn/${item.id}" class="riki-lesson-link ${isCurrent ? 'is-active-link' : ''}" title="<c:out value='${item.title}'/>">
                <c:out value="${item.title}"/>
              </a>
            </c:when>
            <c:otherwise>
              <span class="riki-lesson-locked" title="Khóa học chưa được mở khóa">
                <c:out value="${item.title}"/> 🔒
              </span>
            </c:otherwise>
          </c:choose>
        </div>

        <div class="riki-lesson-right">
          <c:choose>
            <c:when test="${item.completed}">
              <span class="riki-trailing-check is-checked" title="Đã hoàn thành">✓</span>
            </c:when>
            <c:when test="${isCurrent}">
              <span class="riki-trailing-check" style="color:#20bdb2;opacity:0.5;">✓</span>
            </c:when>
            <c:otherwise>
              <span class="riki-trailing-arrow">⌵</span>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <c:if test="${loop.last}">
          </div> <%-- Close last chapter items --%>
        </div> <%-- Close last chapter accordion --%>
      </c:if>
    </c:forEach>
  </div>
</div>

<script>
  function toggleChapterAccordion(header) {
    var acc = header.closest('.riki-chapter-accordion');
    if (!acc) return;
    acc.classList.toggle('is-open');
    var arrow = acc.querySelector('.riki-chapter-arrow');
    if (arrow) {
      arrow.textContent = acc.classList.contains('is-open') ? '⌃' : '⌵';
    }
  }

  // Realtime search filtering
  document.addEventListener('DOMContentLoaded', function () {
    var searchInput = document.getElementById('riki-sidebar-search-input');
    if (!searchInput) return;

    searchInput.addEventListener('input', function () {
      var query = this.value.trim().toLowerCase();
      var accordions = document.querySelectorAll('.riki-chapter-accordion');

      accordions.forEach(function (acc) {
        var items = acc.querySelectorAll('.riki-lesson-item');
        var hasMatch = false;

        items.forEach(function (item) {
          var title = item.getAttribute('data-lesson-title') || '';
          if (!query || title.includes(query)) {
            item.style.display = 'flex';
            hasMatch = true;
          } else {
            item.style.display = 'none';
          }
        });

        if (hasMatch) {
          acc.style.display = 'block';
          if (query) {
            acc.classList.add('is-open');
            var arrow = acc.querySelector('.riki-chapter-arrow');
            if (arrow) arrow.textContent = '⌃';
          }
        } else {
          acc.style.display = 'none';
        }
      });
    });
  });
</script>
