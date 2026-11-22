<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Video yêu thích" scope="request"/>
<c:set var="activeNav" value="favorites" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-favorite-videos-page">
  <section class="jl-favorites-hero" aria-labelledby="favoritesTitle">
    <div class="jl-favorites-hero-content">
      <h1 id="favoritesTitle">Video yêu thích</h1>
      <p>Danh sách video được bạn đánh dấu vào yêu thích</p>
      <form class="jl-favorites-search" method="get" action="${ctx}/courses/favorites" role="search">
        <label class="jl-favorites-search-icon" for="favoriteSearch" aria-hidden="true">
          <svg viewBox="0 0 24 24" fill="none"><circle cx="10.8" cy="10.8" r="6.8"/><path d="m16 16 5 5"/></svg>
        </label>
        <input id="favoriteSearch" name="q" type="search" value="<c:out value='${param.q}'/>" placeholder="Tìm kiếm với tên video" aria-label="Tìm kiếm với tên video">
      </form>
    </div>
    <img class="jl-favorites-hero-art" src="${ctx}/assets/img/icons/sakura.png" alt="Hoa anh đào" loading="lazy">
  </section>

  <div class="jl-favorites-list-heading">
    <h2>Video yêu thích của bạn</h2>
    <label class="jl-favorites-filter">
      <svg viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M4 5h16l-6.2 7.1v5.4l-3.6 1.8v-7.2L4 5Z"/></svg>
      <select aria-label="Lọc video yêu thích">
        <option>Tất cả</option>
      </select>
      <svg class="jl-favorites-chevron" viewBox="0 0 24 24" aria-hidden="true"><path d="m6 9 6 6 6-6Z"/></svg>
    </label>
  </div>

  <div id="favorites-grid" class="jl-favorites-grid riki-courses-compact-grid" style="display:none;margin-top:20px;display:grid;grid-template-columns:repeat(auto-fill, minmax(260px, 1fr));gap:20px;">
  </div>

  <div id="favorites-empty" class="jl-favorites-empty" role="status">
    <svg class="jl-favorites-empty-art" viewBox="0 0 220 190" aria-hidden="true">
      <circle cx="110" cy="91" r="79" fill="#f1f3f7"/>
      <path d="M57 76 76 39h69l19 37v71H57V76Z" fill="#fff"/>
      <path d="m57 76 19-37h69l19 37H57Z" fill="#a9adc3"/>
      <path d="M57 76h50l9 15h29l8-15h14" fill="none" stroke="#fff" stroke-width="4" stroke-dasharray="4 5"/>
      <circle cx="91" cy="112" r="5" fill="#a9adc3"/><circle cx="129" cy="112" r="5" fill="#a9adc3"/>
      <path d="M101 143h18" stroke="#a9adc3" stroke-width="7" stroke-linecap="round"/>
      <circle cx="31" cy="94" r="8" fill="#e4e7ee"/><circle cx="190" cy="79" r="6" fill="#e4e7ee"/>
      <circle cx="168" cy="25" r="6" fill="#c9ccdc"/><circle cx="178" cy="22" r="6" fill="#e0e2eb"/>
    </svg>
    <h3>Hiện tại chưa có dữ liệu nào</h3>
    <p style="color:#64748b;font-size:0.9rem;margin-top:6px;">Hãy bấm nút "Yêu thích" dưới bài giảng bất kỳ để lưu lại xem sau nhé!</p>
  </div>
</main>

<script>
  document.addEventListener('DOMContentLoaded', function() {
    var searchInput = document.getElementById('favoriteSearch');
    var grid = document.getElementById('favorites-grid');
    var emptyBox = document.getElementById('favorites-empty');

    function renderFavorites() {
      var favList = [];
      try {
        favList = JSON.parse(localStorage.getItem('riki_favorite_videos') || '[]');
      } catch(e) { favList = []; }

      var query = searchInput ? searchInput.value.trim().toLowerCase() : '';
      if (query) {
        favList = favList.filter(function(item) {
          return (item.title && item.title.toLowerCase().includes(query)) ||
                 (item.courseTitle && item.courseTitle.toLowerCase().includes(query));
        });
      }

      if (!favList || favList.length === 0) {
        grid.style.display = 'none';
        emptyBox.style.display = 'flex';
        return;
      }

      emptyBox.style.display = 'none';
      grid.style.display = 'grid';
      grid.innerHTML = '';

      favList.forEach(function(item) {
        var card = document.createElement('div');
        card.style = 'background:#ffffff;border:1.5px solid #e2e8f0;border-radius:16px;overflow:hidden;box-shadow:0 4px 15px rgba(0,0,0,0.05);display:flex;flex-direction:column;transition:transform 0.15s ease;position:relative;';
        card.innerHTML = 
          '<div style="background:linear-gradient(135deg, #0d9488, #14b8a6);height:130px;display:flex;align-items:center;justify-content:center;color:#fff;font-size:2rem;position:relative;">' +
            '<span style="background:rgba(0,0,0,0.25);width:44px;height:44px;border-radius:50%;display:flex;align-items:center;justify-content:center;">▶</span>' +
            '<button type="button" onclick="removeFavoriteItem(' + item.id + ')" title="Xóa khỏi yêu thích" style="position:absolute;top:10px;right:10px;background:#ffffff;border:none;border-radius:50%;width:30px;height:30px;display:flex;align-items:center;justify-content:center;cursor:pointer;color:#ef4444;box-shadow:0 2px 6px rgba(0,0,0,0.15);font-size:16px;">✕</button>' +
          '</div>' +
          '<div style="padding:14px;flex:1;display:flex;flex-direction:column;justify-content:space-between;">' +
            '<div>' +
              '<span style="font-size:0.75rem;font-weight:700;color:#0d9488;background:#f0fdfa;padding:3px 8px;border-radius:6px;display:inline-block;margin-bottom:6px;">' + (item.courseTitle || 'Khóa học') + '</span>' +
              '<h3 style="margin:0 0 8px 0;font-size:0.95rem;color:#1e293b;line-height:1.4;">' + item.title + '</h3>' +
            '</div>' +
            '<a href="' + item.url + '" style="margin-top:10px;background:#20bdb2;color:#ffffff;text-align:center;text-decoration:none;font-weight:700;font-size:0.85rem;padding:8px;border-radius:8px;display:block;">Xem bài giảng →</a>' +
          '</div>';
        grid.appendChild(card);
      });
    }

    window.removeFavoriteItem = function(id) {
      if (!confirm('Bạn có muốn xóa video này khỏi danh sách yêu thích?')) return;
      var favList = [];
      try {
        favList = JSON.parse(localStorage.getItem('riki_favorite_videos') || '[]');
      } catch(e) { favList = []; }
      favList = favList.filter(function(item) { return item.id !== id; });
      localStorage.setItem('riki_favorite_videos', JSON.stringify(favList));
      localStorage.removeItem('riki_fav_lesson_' + id);
      renderFavorites();
    };

    if (searchInput) {
      searchInput.addEventListener('input', renderFavorites);
    }

    renderFavorites();
  });
</script>

<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
