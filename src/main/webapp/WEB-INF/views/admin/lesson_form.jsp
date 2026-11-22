<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Biểu mẫu bài học" scope="request"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<jsp:include page="/WEB-INF/views/partials/admin_header.jsp"/>
<main class="jl-container jl-user-layout">
  <div class="jl-admin-detail-top">
    <a href="${ctx}/admin/courses/${lesson.courseId > 0 ? lesson.courseId : param.course_id}">← Quay lại khóa học</a>
  </div>

  <h1><c:choose><c:when test="${lesson.lessonId > 0}">Sửa bài học</c:when><c:otherwise>Thêm bài học mới</c:otherwise></c:choose></h1>

  <c:if test="${not empty formError}">
    <div class="jl-flash jl-flash-error" style="background:#fee2e2;color:#b91c1c;padding:12px 16px;border-radius:10px;margin-bottom:16px;font-weight:700;">
      ⚠ <c:out value="${formError}"/>
    </div>
  </c:if>

  <form method="post" action="${ctx}${formAction}" enctype="multipart/form-data" class="jl-form">
    <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
    <input type="hidden" name="course_id" value="<c:out value='${lesson.courseId > 0 ? lesson.courseId : param.course_id}'/>">

    <label for="title">Tên bài học *</label>
    <input id="title" name="title" maxlength="200" required value="<c:out value='${lesson.title}'/>" placeholder="Ví dụ: Bài 3: Đại từ chỉ định KORE, SORE, ARE">

    <label for="slug">Đường dẫn định danh (Slug) <small class="jl-muted">(Tùy chọn - để trống hệ thống sẽ tự động tạo)</small></label>
    <input id="slug" name="slug" maxlength="220" placeholder="Ví dụ: bai-3-dai-tu-chi-dinh-kore-sore-are">
    <small class="jl-muted" style="display:block;margin-top:-6px;margin-bottom:12px;color:#0d9488;">
      💡 <strong>Slug là gì?</strong> Slug là chuỗi định danh thân thiện dùng trong đường dẫn URL (không dấu, cách nhau bởi dấu gạch ngang), giúp link bài học đẹp mắt, dễ đọc và tối ưu hóa SEO Google.
    </small>

    <label for="lesson_type">Loại bài học *</label>
    <select id="lesson_type" name="lesson_type" onchange="toggleLessonType(this.value)">
      <option value="video" <c:if test="${lesson.lessonType != 'quiz'}">selected</c:if>>🎬 Bài giảng Video</option>
      <option value="quiz" <c:if test="${lesson.lessonType == 'quiz'}">selected</c:if>>✍️ Bài kiểm tra / Đánh giá (Quiz)</option>
    </select>
    <small class="jl-muted" style="display:block;margin-top:-6px;margin-bottom:12px;color:#64748b;">
      Bài kiểm tra cũng là một bài học do quản trị viên linh hoạt thêm vào khóa học khi cần đánh giá học viên.
    </small>

    <c:if test="${not empty chapters}">
      <label for="chapter_id">Chương học</label>
      <select id="chapter_id" name="chapter_id">
        <c:forEach var="ch" items="${chapters}">
          <option value="${ch.id}" <c:if test="${lesson.chapterId == ch.id}">selected</c:if>><c:out value="${ch.title}"/></option>
        </c:forEach>
      </select>
    </c:if>

    <div id="video_section" style="background:#f0fdfa;border:2px dashed #0d9488;border-radius:12px;padding:16px;margin:16px 0;<c:if test='${lesson.lessonType == "quiz"}'>display:none;</c:if>">
      <h3 style="margin-top:0;font-size:1rem;color:#0f766e;">🎬 Video bài học (Chọn 1 trong 2 cách)</h3>
      
      <label for="video_file" style="font-weight:700;">Cách 1: Tải video từ máy tính của bạn (.mp4, .webm)</label>
      <input id="video_file" name="video_file" type="file" accept="video/mp4,video/webm,video/ogg">
      
      <label for="video_url" style="font-weight:700;margin-top:12px;">Cách 2: Hoặc dán link YouTube / URL video trực tiếp</label>
      <input id="video_url" name="video_url" placeholder="https://www.youtube.com/watch?v=... hoặc link mp4 trực tiếp">
    </div>

    <div id="quiz_notice_section" style="background:#fef3c7;border:2px dashed #f59e0b;border-radius:12px;padding:16px;margin:16px 0;<c:if test='${lesson.lessonType != "quiz"}'>display:none;</c:if>">
      <h3 style="margin-top:0;font-size:1rem;color:#b45309;">✍️ Thiết lập bài kiểm tra</h3>
      <p style="margin:0;font-size:0.9rem;color:#92400e;">
        Bài học này sẽ được cấu hình là <strong>Bài kiểm tra / Đánh giá</strong>. Học viên sẽ làm bài trắc nghiệm / câu hỏi kiểm tra kiến thức của chương học. Sau khi lưu, bạn có thể chỉnh sửa bộ câu hỏi cho bài kiểm tra này.
      </p>
    </div>

    <div style="background:#f8fafc;border:2px dashed #94a3b8;border-radius:12px;padding:16px;margin:16px 0;">
      <h3 style="margin-top:0;font-size:1rem;color:#334155;">🖼 Ảnh đại diện bài học (Thumbnail)</h3>
      <label for="thumbnail_file" style="font-weight:700;">Chọn ảnh làm đại diện từ máy tính (.png, .jpg, .webp)</label>
      <input id="thumbnail_file" name="thumbnail_file" type="file" accept="image/png,image/jpeg,image/webp">
      <small class="jl-muted">Ảnh bìa đại diện sẽ hiển thị trong danh sách bài học và khung phát bài giảng.</small>
    </div>

    <label for="duration_seconds">Thời lượng bài học (giây)</label>
    <input id="duration_seconds" type="number" name="duration_seconds" min="0" value="${lesson.durationSeconds > 0 ? lesson.durationSeconds : 600}">

    <label for="status">Trạng thái bài học</label>
    <select id="status" name="status">
      <option value="draft" <c:if test="${lesson.lessonStatus == 'draft' || empty lesson.lessonStatus}">selected</c:if>>Bản nháp</option>
      <option value="published" <c:if test="${lesson.lessonStatus == 'published'}">selected</c:if>>Đã xuất bản (Học viên vào học được ngay)</option>
      <option value="archived" <c:if test="${lesson.lessonStatus == 'archived'}">selected</c:if>>Lưu trữ</option>
    </select>

    <div style="margin:16px 0;">
      <label style="display:inline-flex;align-items:center;gap:8px;cursor:pointer;font-weight:700;">
        <input type="checkbox" name="is_preview" value="true" <c:if test="${lesson.preview}">checked</c:if>>
        <span>Cho phép xem thử miễn phí (không cần đăng ký khóa học)</span>
      </label>
    </div>

    <p style="margin-top:24px;">
      <button class="jl-btn jl-btn-primary" type="submit">Lưu bài học</button>
      <a class="jl-btn" href="${ctx}/admin/courses/${lesson.courseId > 0 ? lesson.courseId : param.course_id}">Hủy</a>
    </p>
  </form>
</main>
<script>
  function toggleLessonType(val) {
    var vidSec = document.getElementById('video_section');
    var quizSec = document.getElementById('quiz_notice_section');
    if (val === 'quiz') {
      if (vidSec) vidSec.style.display = 'none';
      if (quizSec) quizSec.style.display = 'block';
    } else {
      if (vidSec) vidSec.style.display = 'block';
      if (quizSec) quizSec.style.display = 'none';
    }
  }
</script>
<jsp:include page="/WEB-INF/views/partials/admin_footer.jsp"/>
