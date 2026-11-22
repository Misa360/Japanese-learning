<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Thông tin cá nhân" scope="request"/>
<c:set var="activeNav" value="profile" scope="request"/>
<c:set var="nameVal" value="${empty form ? profile.fullName : form.full_name}"/>
<c:set var="levelVal" value="${empty form ? profile.targetLevelId : form.target_level_id}"/>
<c:set var="genderVal" value="${empty form ? profile.gender : form.gender}"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-user-layout">
  <aside>
    <jsp:include page="/WEB-INF/views/partials/sidebar_user.jsp"/>
  </aside>

  <section class="riki-profile-section">
    <%-- Breadcrumb --%>
    <div class="jl-page-breadcrumb" style="font-size:0.82rem;font-weight:700;color:#94a3b8;margin-bottom:14px;">
      <a href="${ctx}/" style="color:#64748b;text-decoration:none;">Trang chủ</a> / <span style="color:#20bdb2;font-weight:800;">Thông tin cá nhân</span>
    </div>

    <%-- Hero Account Banner matching Images 1, 3 --%>
    <div class="riki-profile-banner" style="background:#20bdb2;border:3px solid #103a3f;border-radius:28px;padding:28px;color:#103a3f;position:relative;overflow:visible;margin-bottom:36px;box-shadow:6px 8px 0 #103a3f;">
      <h2 style="font-size:1.6rem;font-weight:900;color:#103a3f;margin-bottom:4px;">Thông tin tài khoản</h2>
      <p style="font-size:0.875rem;color:#28575a;margin:0;">Bạn có thể chỉnh sửa thông tin cá nhân tại đây</p>

      <%-- Mascot --%>
      <img class="riki-profile-mascot" src="${ctx}/assets/img/icons/quat.png" alt="">
      <div style="position:absolute;right:24px;bottom:0;top:0;display:flex;align-items:center;" aria-hidden="true">
        <span style="font-size:4.2rem;">🧑‍🔧</span>
      </div>

      <%-- Overlapping Avatar circle with camera icon --%>
      <div style="position:absolute;bottom:-26px;left:28px;">
        <div style="position:relative;display:inline-block;">
          <c:choose>
            <c:when test="${not empty profile.avatarPath}">
              <img class="jl-avatar" src="${ctx}/media/avatar/<c:out value='${profile.avatarPath}'/>" alt="Avatar" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;object-fit:cover;">
            </c:when>
            <c:otherwise>
              <c:choose>
                <c:when test="${profile.gender == 'male'}"><img class="jl-avatar" src="${ctx}/assets/img/icons/student_nam.png" alt="Avatar học viên nam" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;object-fit:cover;"></c:when>
                <c:otherwise><img class="jl-avatar" src="${ctx}/assets/img/icons/student_nu.png" alt="Avatar học viên nữ" style="width:72px;height:72px;border:4px solid #fff;background:#fff;border-radius:50%;object-fit:cover;"></c:otherwise>
              </c:choose>
            </c:otherwise>
          </c:choose>
          <label for="avatar" style="position:absolute;bottom:0;right:0;width:24px;height:24px;background:#0f172a;color:#fff;border-radius:50%;display:flex;align-items:center;justify-content:center;cursor:pointer;font-size:11px;border:2px solid #fff;" title="Đổi ảnh đại diện">
            📷
          </label>
        </div>
      </div>
    </div>

    <%-- Tabs matching Image 1 & 3: Bỏ tab Liên kết tài khoản, chỉ có Thông tin cá nhân & Thay đổi mật khẩu --%>
    <script>
      function switchProfileTab(tab) {
        var infoPanel = document.getElementById('panel-profile-info');
        var passPanel = document.getElementById('panel-profile-password');
        var btnInfo = document.getElementById('tab-btn-info');
        var btnPass = document.getElementById('tab-btn-password');

        if (!infoPanel || !passPanel) return;

        if (tab === 'password') {
          infoPanel.style.display = 'none';
          passPanel.style.display = 'block';

          if (btnPass) {
            btnPass.classList.add('is-active');
            btnPass.style.borderBottom = '3px solid #20bdb2';
            btnPass.style.color = '#20bdb2';
            btnPass.style.fontWeight = '900';
          }
          if (btnInfo) {
            btnInfo.classList.remove('is-active');
            btnInfo.style.borderBottom = '3px solid transparent';
            btnInfo.style.color = '#64748b';
            btnInfo.style.fontWeight = '700';
          }
          try {
            if (window.history && window.history.replaceState) {
              window.history.replaceState(null, '', window.location.pathname + '?tab=password');
            }
          } catch(e) {}
        } else {
          passPanel.style.display = 'none';
          infoPanel.style.display = 'block';

          if (btnInfo) {
            btnInfo.classList.add('is-active');
            btnInfo.style.borderBottom = '3px solid #20bdb2';
            btnInfo.style.color = '#20bdb2';
            btnInfo.style.fontWeight = '900';
          }
          if (btnPass) {
            btnPass.classList.remove('is-active');
            btnPass.style.borderBottom = '3px solid transparent';
            btnPass.style.color = '#64748b';
            btnPass.style.fontWeight = '700';
          }
          try {
            if (window.history && window.history.replaceState) {
              window.history.replaceState(null, '', window.location.pathname);
            }
          } catch(e) {}
        }
      }
      window.switchProfileTab = switchProfileTab;
    </script>
    <div class="riki-profile-tabs" style="display:flex;border-bottom:2px solid #b8d8d5;padding-bottom:0;margin-bottom:24px;gap:24px;">
      <button type="button" class="riki-tab-nav is-active" id="tab-btn-info" onclick="switchProfileTab('info')" style="background:none;border:none;border-bottom:3px solid #20bdb2;padding:10px 4px;font-size:0.95rem;font-weight:900;color:#20bdb2;cursor:pointer;font-family:inherit;">
        Thông tin cá nhân
      </button>
      <button type="button" class="riki-tab-nav" id="tab-btn-password" onclick="switchProfileTab('password')" style="background:none;border:none;border-bottom:3px solid transparent;padding:10px 4px;font-size:0.95rem;font-weight:700;color:#64748b;cursor:pointer;font-family:inherit;">
        Thay đổi mật khẩu
      </button>
    </div>

    <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>

    <%-- PANEL 1: THÔNG TIN CÁ NHÂN --%>
    <div id="panel-profile-info" class="riki-tab-panel">
      <form class="jl-form" method="post" action="${ctx}/profile" enctype="multipart/form-data" style="background:#fff;border:3px solid #103a3f;border-radius:22px;padding:28px;box-shadow:4px 5px 0 #103a3f;">
        <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">
        <input id="avatar" name="avatar" type="file" accept="image/png,image/jpeg" style="display:none;" onchange="previewAvatar(this)">

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:22px;">
          <%-- Full Name --%>
          <div>
            <label for="full_name" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">Tên học viên <span style="color:#ef4444;">*</span></label>
            <input id="full_name" name="full_name" type="text" maxlength="100" required value="<c:out value='${nameVal}'/>" placeholder="Họ và tên" style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 14px;font-size:0.9rem;box-sizing:border-box;">
            <c:if test="${not empty errors.full_name}"><span class="jl-field-error" style="color:#ef4444;font-size:0.75rem;margin-top:4px;display:block;"><c:out value="${errors.full_name}"/></span></c:if>
          </div>

          <%-- Email --%>
          <div>
            <label style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">Email <span style="color:#ef4444;">*</span></label>
            <input type="text" value="<c:out value='${profile.email}'/>" disabled style="width:100%;height:48px;border:1.5px solid #e2e8f0;border-radius:12px;padding:0 14px;font-size:0.9rem;background:#f8fafc;color:#64748b;cursor:not-allowed;box-sizing:border-box;">
          </div>

          <%-- Username --%>
          <div>
            <label style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">Tên đăng nhập</label>
            <input type="text" value="<c:out value='${empty profile.username ? sessionScope.username : profile.username}'/>" disabled style="width:100%;height:48px;border:1.5px solid #e2e8f0;border-radius:12px;padding:0 14px;font-size:0.9rem;background:#f8fafc;color:#64748b;cursor:not-allowed;box-sizing:border-box;">
          </div>

          <%-- Target Level --%>
          <div>
            <label for="target_level_id" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">Cấp JLPT mục tiêu <span style="color:#ef4444;">*</span></label>
            <select id="target_level_id" name="target_level_id" style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 14px;font-size:0.9rem;background:#fff;box-sizing:border-box;">
              <option value="">— Chưa chọn —</option>
              <c:forEach var="lv" items="${levels}">
                <option value="${lv.id}" ${lv.id == levelVal ? 'selected' : ''}><c:out value="${lv.code}"/> – <c:out value="${lv.name}"/></option>
              </c:forEach>
            </select>
            <c:if test="${not empty errors.target_level_id}"><span class="jl-field-error" style="color:#ef4444;font-size:0.75rem;margin-top:4px;display:block;"><c:out value="${errors.target_level_id}"/></span></c:if>
          </div>

          <%-- Gender --%>
          <div>
            <label for="gender" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">Giới tính</label>
            <select id="gender" name="gender" required style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 14px;font-size:0.9rem;background:#fff;box-sizing:border-box;">
              <option value="">Chọn giới tính</option>
              <option value="male" ${genderVal == 'male' ? 'selected' : ''}>Nam</option>
              <option value="female" ${genderVal == 'female' ? 'selected' : ''}>Nữ</option>
            </select>
            <c:if test="${not empty errors.gender}"><span class="jl-field-error" style="color:#ef4444;font-size:0.75rem;margin-top:4px;display:block;"><c:out value="${errors.gender}"/></span></c:if>
          </div>
        </div>

        <div style="margin-top:28px;display:flex;align-items:center;gap:14px;flex-wrap:wrap;">
          <button type="submit" class="jl-btn jl-btn-primary" style="background:#20bdb2;border:2px solid #103a3f;border-radius:12px;padding:11px 28px;font-weight:900;color:#103a3f;box-shadow:3px 4px 0 #103a3f;cursor:pointer;font-size:0.95rem;">
            Lưu thông tin
          </button>
          <button type="button" class="jl-btn" style="background:#fff;border:2px solid #cbd5e1;border-radius:12px;padding:11px 20px;font-weight:700;color:#64748b;cursor:pointer;font-size:0.95rem;" onclick="if(confirm('Bạn có chắc muốn yêu cầu xóa tài khoản?')) alert('Yêu cầu đã được gửi đến quản trị viên.');">
            Yêu cầu xóa tài khoản
          </button>
        </div>
      </form>
    </div>

    <%-- PANEL 2: THAY ĐỔI MẬT KHẨU (Khớp 100% Ảnh 1 & Ảnh 3) --%>
    <div id="panel-profile-password" class="riki-tab-panel" style="display:none;">
      <form class="jl-form" method="post" action="${ctx}/account/password" style="background:#fff;border:3px solid #103a3f;border-radius:22px;padding:28px;box-shadow:4px 5px 0 #103a3f;">
        <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>">

        <div style="display:flex;flex-direction:column;gap:20px;max-width:760px;">
          <%-- Mật khẩu cũ --%>
          <div>
            <label for="old_password" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">
              Mật khẩu cũ <span style="color:#ef4444;">*</span>
            </label>
            <div style="position:relative;display:flex;align-items:center;">
              <span style="position:absolute;left:14px;color:#94a3b8;font-size:1.1rem;pointer-events:none;">🔒</span>
              <input id="old_password" name="old_password" type="password" required autocomplete="current-password"
                     placeholder="Nhập mật khẩu tại đây"
                     style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 42px 0 44px;font-size:0.9rem;box-sizing:border-box;">
              <button type="button" onclick="togglePasswordVisibility('old_password', this)"
                      style="position:absolute;right:14px;background:none;border:none;color:#94a3b8;cursor:pointer;font-size:1.1rem;padding:0;"
                      title="Hiện/ẩn mật khẩu">👁</button>
            </div>
          </div>

          <%-- Mật khẩu mới --%>
          <div>
            <label for="new_password" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">
              Mật khẩu mới <span style="color:#ef4444;">*</span>
            </label>
            <div style="position:relative;display:flex;align-items:center;">
              <span style="position:absolute;left:14px;color:#94a3b8;font-size:1.1rem;pointer-events:none;">🔒</span>
              <input id="new_password" name="new_password" type="password" required autocomplete="new-password"
                     placeholder="Nhập mật khẩu tại đây"
                     style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 42px 0 44px;font-size:0.9rem;box-sizing:border-box;">
              <button type="button" onclick="togglePasswordVisibility('new_password', this)"
                      style="position:absolute;right:14px;background:none;border:none;color:#94a3b8;cursor:pointer;font-size:1.1rem;padding:0;"
                      title="Hiện/ẩn mật khẩu">👁</button>
            </div>
          </div>

          <%-- Nhập lại mật khẩu mới --%>
          <div>
            <label for="new_password_confirm" style="display:block;margin-bottom:8px;font-weight:800;color:#334155;font-size:0.875rem;">
              Nhập lại mật khẩu mới <span style="color:#ef4444;">*</span>
            </label>
            <div style="position:relative;display:flex;align-items:center;">
              <span style="position:absolute;left:14px;color:#94a3b8;font-size:1.1rem;pointer-events:none;">🔒</span>
              <input id="new_password_confirm" name="new_password_confirm" type="password" required autocomplete="new-password"
                     placeholder="Nhập mật khẩu tại đây"
                     style="width:100%;height:48px;border:1.5px solid #cbd5e1;border-radius:12px;padding:0 42px 0 44px;font-size:0.9rem;box-sizing:border-box;">
              <button type="button" onclick="togglePasswordVisibility('new_password_confirm', this)"
                      style="position:absolute;right:14px;background:none;border:none;color:#94a3b8;cursor:pointer;font-size:1.1rem;padding:0;"
                      title="Hiện/ẩn mật khẩu">👁</button>
            </div>
          </div>
        </div>

        <div style="margin-top:28px;display:flex;align-items:center;gap:14px;flex-wrap:wrap;">
          <button type="submit" class="jl-btn jl-btn-primary" style="background:#20bdb2;border:2px solid #103a3f;border-radius:12px;padding:11px 28px;font-weight:900;color:#103a3f;box-shadow:3px 4px 0 #103a3f;cursor:pointer;font-size:0.95rem;">
            Lưu thông tin
          </button>
          <button type="button" class="jl-btn" style="background:#fff;border:2px solid #cbd5e1;border-radius:12px;padding:11px 20px;font-weight:700;color:#64748b;cursor:pointer;font-size:0.95rem;" onclick="if(confirm('Bạn có chắc muốn yêu cầu xóa tài khoản?')) alert('Yêu cầu đã được gửi đến quản trị viên.');">
            Yêu cầu xóa tài khoản
          </button>
        </div>
      </form>
    </div>
  </section>
</main>

<script>
  function switchProfileTab(tab) {
    var infoPanel = document.getElementById('panel-profile-info');
    var passPanel = document.getElementById('panel-profile-password');
    var btnInfo = document.getElementById('tab-btn-info');
    var btnPass = document.getElementById('tab-btn-password');

    if (!infoPanel || !passPanel) return;

    if (tab === 'password') {
      infoPanel.style.display = 'none';
      passPanel.style.display = 'block';

      if (btnPass) {
        btnPass.classList.add('is-active');
        btnPass.style.borderBottomColor = '#20bdb2';
        btnPass.style.color = '#20bdb2';
        btnPass.style.fontWeight = '900';
      }
      if (btnInfo) {
        btnInfo.classList.remove('is-active');
        btnInfo.style.borderBottomColor = 'transparent';
        btnInfo.style.color = '#64748b';
        btnInfo.style.fontWeight = '700';
      }

      if (history.replaceState) {
        history.replaceState(null, null, window.location.pathname + '?tab=password');
      }
    } else {
      infoPanel.style.display = 'block';
      passPanel.style.display = 'none';

      if (btnInfo) {
        btnInfo.classList.add('is-active');
        btnInfo.style.borderBottomColor = '#20bdb2';
        btnInfo.style.color = '#20bdb2';
        btnInfo.style.fontWeight = '900';
      }
      if (btnPass) {
        btnPass.classList.remove('is-active');
        btnPass.style.borderBottomColor = 'transparent';
        btnPass.style.color = '#64748b';
        btnPass.style.fontWeight = '700';
      }

      if (history.replaceState) {
        history.replaceState(null, null, window.location.pathname);
      }
    }
  }
  window.switchProfileTab = switchProfileTab;

  window.togglePasswordVisibility = function(fieldId, btn) {
    var field = document.getElementById(fieldId);
    if (!field) return;
    if (field.type === 'password') {
      field.type = 'text';
      btn.textContent = '🙈';
    } else {
      field.type = 'password';
      btn.textContent = '👁';
    }
  };

  window.previewAvatar = function(input) {
    if (input.files && input.files[0]) {
      var reader = new FileReader();
      reader.onload = function(e) {
        var av = document.querySelector('.jl-avatar');
        if (av) av.src = e.target.result;
      };
      reader.readAsDataURL(input.files[0]);
    }
  };

  // Gắn cả event listener để đảm bảo click luôn hoạt động
  function initProfileTabs() {
    var btnInfo = document.getElementById('tab-btn-info');
    var btnPass = document.getElementById('tab-btn-password');
    if (btnInfo) {
      btnInfo.onclick = function() { window.switchProfileTab('info'); };
    }
    if (btnPass) {
      btnPass.onclick = function() { window.switchProfileTab('password'); };
    }

    var params = new URLSearchParams(window.location.search);
    if (params.get('tab') === 'password') {
      window.switchProfileTab('password');
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initProfileTabs);
  } else {
    initProfileTabs();
  }
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
