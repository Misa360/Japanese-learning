<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="${quiz.title}" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<style>
  .riki-quiz-container {
    max-width: 900px;
    margin: 24px auto 48px;
    padding: 0 16px;
  }
  .riki-quiz-header {
    background: #ffffff;
    border: 3px solid #103a3f;
    border-radius: 24px;
    padding: 24px 28px;
    margin-bottom: 24px;
    box-shadow: 4px 6px 0 #103a3f;
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 16px;
  }
  .riki-quiz-title-area h1 {
    font-size: 1.4rem;
    font-weight: 900;
    color: #103a3f;
    margin: 0 0 6px 0;
  }
  .riki-quiz-meta {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 0.88rem;
    color: #64748b;
  }
  .riki-quiz-meta span { display: inline-flex; align-items: center; gap: 7px; }
  .riki-quiz-meta svg, .riki-quiz-timer-box svg { width: 18px; height: 18px; flex: 0 0 18px; fill: none; stroke: currentColor; stroke-width: 1.8; stroke-linecap: round; stroke-linejoin: round; }
  .riki-quiz-timer-box {
    display: flex;
    align-items: center;
    gap: 8px;
    background: #f0fdfa;
    border: 2px solid #20bdb2;
    border-radius: 14px;
    padding: 8px 16px;
    font-weight: 800;
    color: #0f766e;
    font-size: 1.05rem;
  }
  .riki-q-card {
    background: #ffffff;
    border: 2px solid #e2e8f0;
    border-radius: 18px;
    padding: 24px;
    margin-bottom: 20px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.03);
    transition: border-color 0.15s ease;
  }
  .riki-q-card:focus-within {
    border-color: #20bdb2;
  }
  .riki-q-number {
    font-size: 0.85rem;
    font-weight: 900;
    color: #20bdb2;
    background: #f0fdfa;
    border: 1px solid #99f6e4;
    border-radius: 20px;
    padding: 2px 10px;
    display: inline-block;
    margin-bottom: 10px;
  }
  .riki-q-content {
    font-size: 1.05rem;
    font-weight: 700;
    color: #1e293b;
    margin-bottom: 16px;
    line-height: 1.6;
  }
  .riki-options-list {
    display: flex;
    flex-direction: column;
    gap: 10px;
  }
  .riki-option-item {
    display: flex;
    align-items: center;
    gap: 12px;
    background: #f8fafc;
    border: 1.5px solid #cbd5e1;
    border-radius: 12px;
    padding: 12px 16px;
    cursor: pointer;
    transition: all 0.15s ease;
  }
  .riki-option-item:hover {
    background: #f0fdfa;
    border-color: #20bdb2;
  }
  .riki-option-item input[type="radio"] {
    accent-color: #20bdb2;
    width: 18px;
    height: 18px;
    cursor: pointer;
  }
  .riki-option-label {
    font-size: 0.95rem;
    color: #334155;
    font-weight: 600;
    cursor: pointer;
    flex: 1;
  }
  .riki-quiz-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-top: 32px;
    gap: 16px;
  }
  .riki-btn-submit-quiz {
    background: #20bdb2;
    color: #103a3f;
    border: 3px solid #103a3f;
    border-radius: 14px;
    padding: 14px 38px;
    font-size: 1.05rem;
    font-weight: 900;
    cursor: pointer;
    box-shadow: 4px 5px 0 #103a3f;
    transition: transform 0.1s ease, box-shadow 0.1s ease;
  }
  .riki-btn-submit-quiz:hover {
    transform: translateY(-2px);
    box-shadow: 4px 7px 0 #103a3f;
  }
  .riki-btn-back {
    background: #fff;
    color: #64748b;
    border: 2px solid #cbd5e1;
    border-radius: 12px;
    padding: 12px 24px;
    font-weight: 700;
    text-decoration: none;
    display: inline-block;
  }
</style>

<main class="riki-quiz-container">
  
  <div style="font-size:0.85rem;font-weight:700;color:#94a3b8;margin-bottom:14px;">
    <a href="${ctx}/dashboard" style="color:#64748b;text-decoration:none;">Trang chủ</a> / 
    <span style="color:#20bdb2;">Làm bài kiểm tra</span>
  </div>

  
  <div class="riki-quiz-header">
    <div class="riki-quiz-title-area">
      <h1><c:out value="${quiz.title}"/></h1>
      <div class="riki-quiz-meta">
        <span><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M8 4h8l4 4v12H4V4h4Z"/><path d="M14 4v5h5M8 13h8M8 17h6"/></svg><c:out value="${quiz.questionCount}"/> câu hỏi</span>
        <span><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="5"/><circle cx="12" cy="12" r="1"/><path d="M12 3v3M21 12h-3M12 21v-3M3 12h3"/></svg>Điểm đạt: <c:out value="${quiz.passingScore != null ? quiz.passingScore : '80'}"/>%</span>
        <span><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><path d="M15.5 8.5c-.7-.7-1.6-1-3-1-1.6 0-2.7.8-2.7 2s1 1.8 2.7 2.2 2.7 1 2.7 2.2-1.1 2-2.8 2c-1.2 0-2.3-.4-3-1.2M12.4 6v12"/></svg>Thưởng: 10 xu khi hoàn thành tốt</span>
      </div>
    </div>
    <div class="riki-quiz-timer-box">
      <svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="13" r="8.5"/><path d="M12 8v5l3 2M9 2h6M12 2v2"/></svg>
      <span id="quiz-countdown">05:00</span>
    </div>
  </div>

  
  <form id="quiz-form" method="post" action="${ctx}/practice/quiz/${quiz.id}">
    <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
    <input type="hidden" name="quiz_id" value="<c:out value='${quiz.id}'/>">

    <c:forEach var="q" items="${quiz.questions}" varStatus="status">
      <div class="riki-q-card">
        <span class="riki-q-number">Câu ${status.count} / ${quiz.questionCount}</span>
        <div class="riki-q-content" lang="ja">
          <c:out value="${q.content}"/>
        </div>

        <div class="riki-options-list">
          <c:forEach var="a" items="${q.answers}" varStatus="aStatus">
            <label class="riki-option-item">
              <input type="radio" name="q_${q.id}" value="${a.id}" id="opt_${q.id}_${a.id}">
              <span class="riki-option-label" lang="ja">
                <strong><c:choose><c:when test="${aStatus.count == 1}">A.</c:when><c:when test="${aStatus.count == 2}">B.</c:when><c:when test="${aStatus.count == 3}">C.</c:when><c:otherwise>D.</c:otherwise></c:choose></strong> 
                <c:out value="${a.content}"/>
              </span>
            </label>
          </c:forEach>
        </div>
      </div>
    </c:forEach>

    <div class="riki-quiz-actions">
      <a href="javascript:history.back()" class="riki-btn-back">← Quay lại bài học</a>
      <button type="submit" class="riki-btn-submit-quiz" onclick="return confirm('Bạn có chắc chắn muốn nộp bài kiểm tra này?')">
        Nộp bài kiểm tra ✓
      </button>
    </div>
  </form>
</main>

<script>
  
  (function() {
    var totalSeconds = ${quiz.timeLimitSeconds != null and quiz.timeLimitSeconds > 0 ? quiz.timeLimitSeconds : 300};
    var timerDisplay = document.getElementById('quiz-countdown');
    var form = document.getElementById('quiz-form');

    function updateTimer() {
      var m = Math.floor(totalSeconds / 60);
      var s = totalSeconds % 60;
      if (timerDisplay) {
        timerDisplay.textContent = (m < 10 ? '0' + m : m) + ':' + (s < 10 ? '0' + s : s);
      }
      if (totalSeconds <= 0) {
        alert('Hết giờ làm bài! Hệ thống sẽ tự động nộp bài của bạn.');
        if (form) form.submit();
      } else {
        totalSeconds--;
        setTimeout(updateTimer, 1000);
      }
    }
    updateTimer();
  })();
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
