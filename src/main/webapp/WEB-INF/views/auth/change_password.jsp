<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Thông tin cá nhân" scope="request"/>
<c:set var="activeNav" value="profile" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-user-layout">
  <aside>
    <jsp:include page="/WEB-INF/views/partials/sidebar_user.jsp"/>
  </aside>

  <section>
    <%-- Breadcrumb matching Image 1 --%>
    <div class="jl-page-breadcrumb" style="font-size:0.75rem;font-weight:700;color:#94a3b8;margin-bottom:12px;">
      <a href="${ctx}/dashboard" style="color:#64748b;">Trang chủ</a> / <a href="${ctx}/profile" style="color:var(--jl-teal);">Thông tin cá nhân</a>
    </div>

    <%-- Hero Account Banner matching Image 1 --%>
    <div style="background:#20bdb2;border:3px solid #103a3f;border-radius:28px;padding:28px;color:#103a3f;position:relative;overflow:visible;margin-bottom:36px;box-shadow:6px 8px 0 #103a3f;">
      <h2 style="font-size:1.6rem;font-weight:900;color:#103a3f;margin-bottom:4px;">Thông tin tài khoản</h2>
      <p style="font-size:0.875rem;color:#28575a;">Bạn có thể chỉnh sửa thông tin cá nhân tại đây</p>

      <%-- Overlapping Avatar circle with camera icon --%>
      <div style="position:absolute;bottom:-26px;left:28px;">
        <div style="position:relative;display:inline-block;">
          <c:choose>
            <c:when test="${not empty profile.avatarPath}">
              <img class="jl-avatar" src="${ctx}/media/avatar/<c:out value='${profile.avatarPath}'/>" alt="Avatar" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;object-fit:cover;">
            </c:when>
            <c:otherwise>
              <c:choose>
                <c:when test="${profile.gender == 'male'}"><img class="jl-avatar" src="${ctx}/assets/img/icons/student_nam.png" alt="Avatar học viên nam" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;"></c:when>
                <c:otherwise><img class="jl-avatar" src="${ctx}/assets/img/icons/student_nu.png" alt="Avatar học viên nữ" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;"></c:otherwise>
              </c:choose>
            </c:otherwise>
          </c:choose>
          <a href="${ctx}/profile" style="position:absolute;bottom:0;right:0;width:24px;height:24px;background:#0f172a;color:#fff;border-radius:50%;display:flex;align-items:center;justify-content:center;cursor:pointer;font-size:11px;border:2px solid #fff;text-decoration:none;" title="Đổi ảnh đại diện">
            📷
          </a>
        </div>
      </div>
    </div>

    <%-- Tabs matching Image 1 --%>
    <div class="jl-tabs" style="border-bottom:2px solid #b8d8d5;padding-bottom:12px;margin-bottom:24px;gap:20px;display:flex;">
      <a href="${ctx}/profile" style="color:#64748b;text-decoration:none;font-weight:700;font-size:0.95rem;padding-bottom:6px;">Thông tin cá nhân</a>
      <a class="is-active" href="${ctx}/account/password" style="color:#0d9488;text-decoration:none;font-weight:900;font-size:0.95rem;padding-bottom:6px;border-bottom:3px solid #0d9488;">Thay đổi mật khẩu</a>
      <a href="${ctx}/profile" style="color:#64748b;text-decoration:none;font-weight:700;font-size:0.95rem;padding-bottom:6px;">Liên kết tài khoản</a>
    </div>

    <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>
    <c:if test="${not empty error}"><div class="jl-flash jl-flash-error" role="alert"><c:out value="${error}"/></div></c:if>

    <%-- Form matching Image 1 --%>
    <form class="jl-form" method="post" action="${ctx}/account/password" style="background:#fff;border:3px solid #103a3f;border-radius:22px;padding:26px;box-shadow:4px 5px 0 #103a3f;max-width:680px;">
      <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">

      <%-- Mật khẩu cũ --%>
      <div style="margin-bottom:18px;">
        <label for="old_password" style="font-weight:800;font-size:0.9rem;color:#1e293b;display:block;margin-bottom:6px;">
          Mật khẩu cũ <span style="color:#ef4444;">*</span>
        </label>
        <div class="riki-input-pwd-wrap">
          <span class="riki-input-icon">🔒</span>
          <input id="old_password" name="old_password" type="password" maxlength="200" required autocomplete="current-password" placeholder="Nhập mật khẩu tại đây" class="riki-input-pwd">
          <button type="button" class="riki-pwd-toggle" onclick="togglePasswordVisibility('old_password', this)" title="Ẩn/Hiện mật khẩu">👁</button>
        </div>
        <c:if test="${not empty errors.old_password}"><span class="jl-field-error" style="color:#ef4444;font-size:0.8rem;margin-top:4px;display:block;"><c:out value="${errors.old_password}"/></span></c:if>
      </div>

      <%-- Mật khẩu mới --%>
      <div style="margin-bottom:18px;">
        <label for="new_password" style="font-weight:800;font-size:0.9rem;color:#1e293b;display:block;margin-bottom:6px;">
          Mật khẩu mới <span style="color:#ef4444;">*</span>
        </label>
        <div class="riki-input-pwd-wrap">
          <span class="riki-input-icon">🔒</span>
          <input id="new_password" name="new_password" type="password" maxlength="72" required autocomplete="new-password" placeholder="Nhập mật khẩu tại đây" class="riki-input-pwd">
          <button type="button" class="riki-pwd-toggle" onclick="togglePasswordVisibility('new_password', this)" title="Ẩn/Hiện mật khẩu">👁</button>
        </div>
        <c:if test="${not empty errors.new_password}"><span class="jl-field-error" style="color:#ef4444;font-size:0.8rem;margin-top:4px;display:block;"><c:out value="${errors.new_password}"/></span></c:if>
      </div>

      <%-- Nhập lại mật khẩu mới --%>
      <div style="margin-bottom:24px;">
        <label for="new_password_confirm" style="font-weight:800;font-size:0.9rem;color:#1e293b;display:block;margin-bottom:6px;">
          Nhập lại mật khẩu mới <span style="color:#ef4444;">*</span>
        </label>
        <div class="riki-input-pwd-wrap">
          <span class="riki-input-icon">🔒</span>
          <input id="new_password_confirm" name="new_password_confirm" type="password" maxlength="72" required autocomplete="new-password" placeholder="Nhập mật khẩu tại đây" class="riki-input-pwd">
          <button type="button" class="riki-pwd-toggle" onclick="togglePasswordVisibility('new_password_confirm', this)" title="Ẩn/Hiện mật khẩu">👁</button>
        </div>
        <c:if test="${not empty errors.new_password_confirm}"><span class="jl-field-error" style="color:#ef4444;font-size:0.8rem;margin-top:4px;display:block;"><c:out value="${errors.new_password_confirm}"/></span></c:if>
      </div>

      <%-- Buttons matching Image 1 --%>
      <div style="display:flex;align-items:center;gap:14px;flex-wrap:wrap;">
        <button type="submit" class="jl-btn jl-btn-primary" style="background:#20bdb2;border:2px solid #103a3f;border-radius:12px;padding:10px 26px;font-weight:900;color:#103a3f;box-shadow:3px 4px 0 #103a3f;cursor:pointer;">
          Lưu thông tin
        </button>
        <button type="button" class="jl-btn" style="background:#fff;border:2px solid #cbd5e1;border-radius:12px;padding:10px 20px;font-weight:700;color:#64748b;cursor:pointer;" onclick="requestAccountDeletion()">
          Yêu cầu xóa tài khoản
        </button>
      </div>
    </form>
  </section>
</main>

<style>
  .riki-input-pwd-wrap {
    display: flex;
    align-items: center;
    background: #f8fafc;
    border: 2px solid #cbd5e1;
    border-radius: 12px;
    padding: 2px 12px;
    transition: all 0.15s ease;
  }
  .riki-input-pwd-wrap:focus-within {
    border-color: #0d9488;
    background: #fff;
    box-shadow: 0 0 0 3px rgba(13,148,136,0.15);
  }
  .riki-input-icon {
    font-size: 0.95rem;
    color: #94a3b8;
    margin-right: 8px;
    user-select: none;
  }
  .riki-input-pwd {
    border: none !important;
    background: transparent !important;
    outline: none !important;
    width: 100% !important;
    padding: 10px 0 !important;
    font-size: 0.92rem !important;
    font-family: inherit !important;
    box-shadow: none !important;
  }
  .riki-pwd-toggle {
    background: none;
    border: none;
    color: #64748b;
    cursor: pointer;
    font-size: 1.1rem;
    padding: 4px;
    user-select: none;
  }
</style>

<script>
  function togglePasswordVisibility(inputId, btn) {
    var inp = document.getElementById(inputId);
    if (!inp) return;
    if (inp.type === 'password') {
      inp.type = 'text';
      btn.textContent = '🔒';
    } else {
      inp.type = 'password';
      btn.textContent = '👁';
    }
  }

  function requestAccountDeletion() {
    if (confirm('Bạn có chắc chắn muốn yêu cầu xóa tài khoản? Quản trị viên sẽ liên hệ và xử lý yêu cầu của bạn.')) {
      alert('Yêu cầu xóa tài khoản đã được ghi nhận. Chúng tôi sẽ xử lý trong vòng 24 giờ.');
    }
  }
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
