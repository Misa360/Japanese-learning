<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Quản lý bài tập" scope="request"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<jsp:include page="/WEB-INF/views/partials/admin_header.jsp"/>
<main class="jl-container jl-user-layout jl-admin-quiz-page">
  <div class="jl-admin-detail-top">
    <a href="${ctx}/admin/lessons/${lesson.lessonId}">← Quay lại bài học: <c:out value="${lesson.title}"/></a>
  </div>

  <header class="jl-admin-quiz-heading"><span class="jl-admin-eyebrow">BÀI TẬP BÀI HỌC</span><h1><c:choose><c:when test="${quiz.id > 0}">Chỉnh sửa bài tập</c:when><c:otherwise>Tạo bài tập mới sau video</c:otherwise></c:choose></h1><p class="jl-muted">Bài tập sẽ hiển thị bên dưới video để học viên thực hành sau khi học.</p></header>

  <c:if test="${not empty formError}">
    <div class="jl-flash jl-flash-error" style="background:#fee2e2;color:#b91c1c;padding:12px 16px;border-radius:10px;margin-bottom:16px;font-weight:700;">
      △ <c:out value="${formError}"/>
    </div>
  </c:if>

  <form class="jl-form jl-admin-quiz-form" method="post" action="${ctx}${formAction}" id="admin-quiz-form">
    <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
    <input type="hidden" name="id" value="${quiz.id}">
    <input type="hidden" name="lesson_id" value="${lesson.lessonId}">

    <section class="jl-admin-quiz-section jl-admin-quiz-general">
      <header class="jl-admin-quiz-section-heading"><span>01</span><div><h2>Thông tin chung</h2><p>Tên gọi và trạng thái hiển thị của bài tập.</p></div></header>
      <label for="title">Tên bài tập *</label>
      <input id="title" name="title" maxlength="200" required value="<c:out value='${empty quiz.title ? "Bài tập củng cố sau video" : quiz.title}'/>">

      <label for="status">Trạng thái</label>
      <select id="status" name="status">
        <option value="published" <c:if test="${quiz.status == 'published' || empty quiz.status}">selected</c:if>>Đã xuất bản (Hiện dưới video ngay)</option>
        <option value="draft" <c:if test="${quiz.status == 'draft'}">selected</c:if>>Bản nháp</option>
        <option value="archived" <c:if test="${quiz.status == 'archived'}">selected</c:if>>Lưu trữ</option>
      </select>
    </section>

    <section class="jl-admin-quiz-section jl-admin-quiz-questions">
      <header class="jl-admin-quiz-section-heading jl-admin-quiz-questions-heading"><span>02</span><div><h2>Câu hỏi trắc nghiệm</h2><p>Thêm câu hỏi và chọn một đáp án đúng cho mỗi câu.</p></div><button type="button" class="jl-btn jl-btn-outline" onclick="addQuestionCard();">＋ Thêm câu hỏi</button></header>

      <div id="questions-container">
        <c:choose>
          <c:when test="${not empty questions}">
            <c:forEach var="q" items="${questions}" varStatus="qLoop">
              <div class="jl-card admin-q-card" data-idx="${qLoop.index}">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;">
                  <strong style="color:#0f766e;">Câu hỏi #${qLoop.count}</strong>
                </div>
                <input type="hidden" name="q_id" value="${q.id}">
                <label>Nội dung câu hỏi *</label>
                <input name="q_content" required value="<c:out value='${q.content}'/>" placeholder="Nhập câu hỏi trắc nghiệm">

                <label>Giải thích đáp án</label>
                <input name="q_exp" value="<c:out value='${q.explanation}'/>" placeholder="Giải thích vì sao đáp án đúng">

                <label style="margin-top:12px;display:block;">Các phương án lựa chọn (Chọn nút tròn để chỉ định đáp án ĐÚNG):</label>
                <div class="admin-q-options" style="display:flex;flex-direction:column;gap:8px;">
                  <c:forEach var="optIdx" begin="0" end="3">
                    <c:set var="curAns" value="${fn:length(q.answers) > optIdx ? q.answers[optIdx] : null}"/>
                    <div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">
                      <input type="radio" name="correct_${qLoop.index}" value="${optIdx}" ${curAns != null && curAns.correct ? 'checked' : (optIdx == 0 && curAns == null ? 'checked' : '')} title="Đánh dấu đáp án đúng">
                      <span style="font-weight:800;color:#64748b;width:24px;">${optIdx == 0 ? 'A.' : (optIdx == 1 ? 'B.' : (optIdx == 2 ? 'C.' : 'D.'))}</span>
                      <input name="choice_${qLoop.index}" value="<c:out value='${curAns != null ? curAns.content : ""}'/>" placeholder="Nội dung phương án ${optIdx + 1}" style="flex:1;">
                    </div>
                  </c:forEach>
                </div>
              </div>
            </c:forEach>
          </c:when>
          <c:otherwise>
            
            <c:forEach var="optIdx" begin="0" end="1" varStatus="loop">
              <div class="jl-card admin-q-card" data-idx="${loop.index}">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;">
                  <strong style="color:#0f766e;">Câu hỏi #${loop.count}</strong>
                </div>
                <input type="hidden" name="q_id" value="0">
                <label>Nội dung câu hỏi *</label>
                <input name="q_content" required placeholder="Nhập câu hỏi kiểm tra sau bài học">

                <label>Giải thích đáp án</label>
                <input name="q_exp" placeholder="Giải thích chi tiết kiến thức liên quan">

                <label style="margin-top:12px;display:block;">Các phương án lựa chọn (Chọn nút tròn để chỉ định đáp án ĐÚNG):</label>
                <div class="admin-q-options" style="display:flex;flex-direction:column;gap:8px;">
                  <div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">
                    <input type="radio" name="correct_${loop.index}" value="0" checked title="Đánh dấu đáp án đúng">
                    <span style="font-weight:800;color:#64748b;width:24px;">A.</span>
                    <input name="choice_${loop.index}" placeholder="Phương án A (Đáp án đúng)" style="flex:1;" required>
                  </div>
                  <div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">
                    <input type="radio" name="correct_${loop.index}" value="1" title="Đánh dấu đáp án đúng">
                    <span style="font-weight:800;color:#64748b;width:24px;">B.</span>
                    <input name="choice_${loop.index}" placeholder="Phương án B" style="flex:1;" required>
                  </div>
                  <div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">
                    <input type="radio" name="correct_${loop.index}" value="2" title="Đánh dấu đáp án đúng">
                    <span style="font-weight:800;color:#64748b;width:24px;">C.</span>
                    <input name="choice_${loop.index}" placeholder="Phương án C" style="flex:1;">
                  </div>
                  <div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">
                    <input type="radio" name="correct_${loop.index}" value="3" title="Đánh dấu đáp án đúng">
                    <span style="font-weight:800;color:#64748b;width:24px;">D.</span>
                    <input name="choice_${loop.index}" placeholder="Phương án D" style="flex:1;">
                  </div>
                </div>
              </div>
            </c:forEach>
          </c:otherwise>
        </c:choose>
      </div>
    </section>

    <div class="jl-admin-quiz-actions"><a class="jl-btn jl-btn-outline" href="${ctx}/admin/lessons/${lesson.lessonId}">Hủy</a><button class="jl-btn jl-btn-primary" type="submit">Lưu bài tập và câu hỏi</button></div>
  </form>

  <script>
    function addQuestionCard() {
      var container = document.getElementById('questions-container');
      var cards = container.querySelectorAll('.admin-q-card');
      var newIdx = cards.length;
      var newCount = newIdx + 1;

      var div = document.createElement('div');
      div.className = 'jl-card admin-q-card';
      div.setAttribute('data-idx', newIdx);

      div.innerHTML =
        '<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;">' +
          '<strong style="color:#0f766e;">Câu hỏi #' + newCount + '</strong>' +
          '<button type="button" onclick="this.closest(\'.admin-q-card\').remove();" style="border:none;background:transparent;color:#ef4444;cursor:pointer;font-weight:800;">✕ Xóa</button>' +
        '</div>' +
        '<input type="hidden" name="q_id" value="0">' +
        '<label>Nội dung câu hỏi *</label>' +
        '<input name="q_content" required placeholder="Nhập câu hỏi kiểm tra sau bài học">' +
        '<label>Giải thích đáp án</label>' +
        '<input name="q_exp" placeholder="Giải thích chi tiết kiến thức liên quan">' +
        '<label style="margin-top:12px;display:block;">Các phương án lựa chọn (Chọn nút tròn để chỉ định đáp án ĐÚNG):</label>' +
          '<div class="admin-q-options" style="display:flex;flex-direction:column;gap:8px;">' +
          '<div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">' +
            '<input type="radio" name="correct_' + newIdx + '" value="0" checked title="Đánh dấu đáp án đúng">' +
            '<span style="font-weight:800;color:#64748b;width:24px;">A.</span>' +
            '<input name="choice_' + newIdx + '" placeholder="Phương án A (Đáp án đúng)" style="flex:1;" required>' +
          '</div>' +
          '<div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">' +
            '<input type="radio" name="correct_' + newIdx + '" value="1" title="Đánh dấu đáp án đúng">' +
            '<span style="font-weight:800;color:#64748b;width:24px;">B.</span>' +
            '<input name="choice_' + newIdx + '" placeholder="Phương án B" style="flex:1;" required>' +
          '</div>' +
          '<div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">' +
            '<input type="radio" name="correct_' + newIdx + '" value="2" title="Đánh dấu đáp án đúng">' +
            '<span style="font-weight:800;color:#64748b;width:24px;">C.</span>' +
            '<input name="choice_' + newIdx + '" placeholder="Phương án C" style="flex:1;">' +
          '</div>' +
          '<div class="admin-q-option-row" style="display:flex;align-items:center;gap:10px;">' +
            '<input type="radio" name="correct_' + newIdx + '" value="3" title="Đánh dấu đáp án đúng">' +
            '<span style="font-weight:800;color:#64748b;width:24px;">D.</span>' +
            '<input name="choice_' + newIdx + '" placeholder="Phương án D" style="flex:1;">' +
          '</div>' +
        '</div>';

      container.appendChild(div);
    }
  </script>
</main>
<jsp:include page="/WEB-INF/views/partials/admin_footer.jsp"/>
