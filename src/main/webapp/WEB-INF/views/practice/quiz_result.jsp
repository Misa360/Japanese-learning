<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Kết quả bài kiểm tra" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<style>
  .riki-result-container {
    max-width: 860px;
    margin: 32px auto 60px;
    padding: 0 16px;
  }
  .riki-result-card {
    background: #ffffff;
    border: 3px solid #103a3f;
    border-radius: 28px;
    padding: 40px 32px;
    box-shadow: 6px 8px 0 #103a3f;
    text-align: center;
    margin-bottom: 32px;
  }
  .riki-result-score-circle {
    width: 130px;
    height: 130px;
    border-radius: 50%;
    margin: 0 auto 20px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    border: 4px solid #103a3f;
    box-shadow: 3px 4px 0 #103a3f;
  }
  .riki-score-passed {
    background: #20bdb2;
    color: #103a3f;
  }
  .riki-score-failed {
    background: #fecdd3;
    color: #e11d48;
  }
  .riki-score-num {
    font-size: 2.4rem;
    font-weight: 900;
    line-height: 1;
  }
  .riki-score-label {
    font-size: 0.85rem;
    font-weight: 800;
    text-transform: uppercase;
  }
  .riki-result-badge {
    display: inline-block;
    padding: 6px 20px;
    border-radius: 20px;
    font-weight: 900;
    font-size: 1rem;
    margin-bottom: 12px;
  }
  .riki-badge-pass {
    background: #f0fdfa;
    color: #0f766e;
    border: 2px solid #20bdb2;
  }
  .riki-badge-fail {
    background: #fff1f2;
    color: #e11d48;
    border: 2px solid #fca5a5;
  }
  .riki-result-reward {
    background: #fef3c7;
    border: 2px solid #f59e0b;
    border-radius: 16px;
    padding: 12px 20px;
    display: inline-flex;
    align-items: center;
    gap: 10px;
    font-weight: 800;
    color: #b45309;
    margin-top: 14px;
  }
  .riki-review-card {
    background: #ffffff;
    border: 2px solid #e2e8f0;
    border-radius: 16px;
    padding: 20px 24px;
    margin-bottom: 16px;
    text-align: left;
  }
  .riki-review-card.is-correct {
    border-left: 6px solid #10b981;
  }
  .riki-review-card.is-wrong {
    border-left: 6px solid #ef4444;
  }
</style>

<main class="riki-result-container">
  <%-- Card Tổng kết Điểm số --%>
  <div class="riki-result-card">
    <div class="riki-result-score-circle ${result.passed ? 'riki-score-passed' : 'riki-score-failed'}">
      <span class="riki-score-num"><c:out value="${result.score}"/></span>
      <span class="riki-score-label">Điểm</span>
    </div>

    <c:choose>
      <c:when test="${result.passed}">
        <span class="riki-result-badge riki-badge-pass">🎉 XUẤT SẮC - ĐẠT TIÊU CHUẨN</span>
        <h2 style="font-size:1.4rem;color:#103a3f;margin:0 0 8px 0;font-weight:900;">Chúc mừng bạn đã vượt qua bài kiểm tra!</h2>
        <p style="color:#64748b;margin:0 0 16px 0;">Bạn đã trả lời đúng <strong>${result.correctCount}/${result.totalQuestions}</strong> câu hỏi.</p>
        <c:if test="${result.coinsAwarded > 0}">
          <div class="riki-result-reward">
            <img src="${ctx}/assets/img/icons/dongxu.png" width="30" height="30" alt="Xu">
            <span>Bạn đã được cộng +<c:out value="${result.coinsAwarded}"/> Xu thưởng vào tài khoản!</span>
          </div>
        </c:if>
      </c:when>
      <c:otherwise>
        <span class="riki-result-badge riki-badge-fail">CHƯA ĐẠT MỤC TIÊU (Cần >= 80 điểm)</span>
        <h2 style="font-size:1.4rem;color:#103a3f;margin:0 0 8px 0;font-weight:900;">Đừng nản lòng nhé!</h2>
        <p style="color:#64748b;margin:0;">Bạn đã trả lời đúng <strong>${result.correctCount}/${result.totalQuestions}</strong> câu hỏi. Hãy ôn lại kiến thức bài học và thử lại nhé.</p>
      </c:otherwise>
    </c:choose>

    <div style="margin-top:28px;display:flex;justify-content:center;gap:14px;flex-wrap:wrap;">
      <a href="${ctx}/practice/quiz/${result.quiz.id}" class="jl-btn" style="background:#fff;border:2px solid #cbd5e1;border-radius:12px;padding:11px 24px;font-weight:800;color:#334155;text-decoration:none;">
        🔄 Làm lại bài test
      </a>
      <a href="${ctx}/learn/${result.quiz.lessonId != null ? result.quiz.lessonId : '1'}" class="jl-btn jl-btn-primary" style="background:#20bdb2;border:2px solid #103a3f;border-radius:12px;padding:11px 28px;font-weight:900;color:#103a3f;box-shadow:3px 4px 0 #103a3f;text-decoration:none;">
        Về bài học →
      </a>
    </div>
  </div>

  <%-- Chi tiết từng câu trả lời --%>
  <h3 style="font-size:1.15rem;font-weight:900;color:#103a3f;margin-bottom:16px;">Chi tiết đáp án & giải thích</h3>
  <c:forEach var="rev" items="${result.reviews}" varStatus="st">
    <div class="riki-review-card ${rev.correct ? 'is-correct' : 'is-wrong'}">
      <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;">
        <strong style="color:#334155;">Câu ${st.count}:</strong>
        <span style="font-weight:800;font-size:0.85rem;color:${rev.correct ? '#10b981' : '#ef4444'};">
          ${rev.correct ? '✓ Chính xác (+5đ)' : '✕ Chưa đúng'}
        </span>
      </div>
      <p style="font-weight:700;color:#1e293b;margin:0 0 10px 0;font-size:1rem;" lang="ja">
        <c:out value="${rev.question.content}"/>
      </p>
      <div style="font-size:0.9rem;margin-bottom:6px;color:#475569;">
        <span>Lựa chọn của bạn: <strong><c:out value="${rev.selectedAnswerText}"/></strong></span>
      </div>
      <c:if test="${not empty rev.explanation}">
        <div style="background:#f8fafc;border-radius:8px;padding:10px 14px;font-size:0.88rem;color:#0f766e;margin-top:8px;">
          💡 <strong>Giải thích:</strong> <c:out value="${rev.explanation}"/>
        </div>
      </c:if>
    </div>
  </c:forEach>
</main>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
