<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Video yêu thích" scope="request"/>
<c:set var="activeNav" value="favorites" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>

<main class="jl-container jl-favorite-videos-page">
  <style>
    .jl-favorite-video-card{min-width:0;overflow:hidden;display:flex;flex-direction:column;border:1.5px solid #e2e8f0;border-radius:22px;background:#fff;box-shadow:0 4px 15px rgba(15,58,64,.08);transition:transform .16s ease,box-shadow .16s ease}
    .jl-favorite-video-card:hover{transform:translateY(-3px);box-shadow:0 9px 22px rgba(15,58,64,.13)}
    .jl-favorite-video-cover{position:relative;aspect-ratio:16/8.8;overflow:hidden;display:grid;place-items:center;background:linear-gradient(135deg,#0d9488,#20c8b7);color:#fff}
    .jl-favorite-video-cover>img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover}
    .jl-favorite-video-play{position:relative;z-index:1;width:58px;height:58px;display:grid;place-items:center;padding-left:4px;border-radius:50%;background:rgba(8,103,96,.82);color:#fff;font-size:27px}
    .jl-favorite-video-remove{position:absolute;z-index:2;top:14px;right:14px;width:46px;height:46px;display:grid;place-items:center;border:0;border-radius:50%;background:#fff;color:#ef4444;box-shadow:0 2px 8px rgba(0,0,0,.16);font:400 28px/1 'Be Vietnam Pro',sans-serif;cursor:pointer}
    .jl-favorite-video-content{flex:1;display:flex;flex-direction:column;justify-content:space-between;gap:18px;padding:18px}
    .jl-favorite-video-course{display:block;margin-bottom:12px;padding:8px 12px;border-radius:12px;background:#effcf9;color:#07998e;font-size:15px;font-weight:700;line-height:1.5}
    .jl-favorite-video-title{margin:0;color:#202b3d;font-size:21px;font-weight:800;line-height:1.4;overflow-wrap:anywhere}
    .jl-favorite-video-link{display:flex;align-items:center;justify-content:center;min-height:58px;padding:12px;border-radius:16px;background:#20bdb2;color:#fff;text-align:center;text-decoration:none;font-size:20px;font-weight:800}
    .jl-favorite-video-link:hover{background:#149f96;color:#fff}
    @media(max-width:600px){.jl-favorite-video-content{padding:14px}.jl-favorite-video-title{font-size:18px}.jl-favorite-video-link{min-height:50px;font-size:17px}}
  </style>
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
        var card = document.createElement('article');
        card.className = 'jl-favorite-video-card';

        var cover = document.createElement('div');
        cover.className = 'jl-favorite-video-cover';
        if (item.thumbnailUrl) {
          var thumbnail = document.createElement('img');
          thumbnail.src = item.thumbnailUrl;
          thumbnail.alt = '';
          thumbnail.loading = 'lazy';
          thumbnail.onerror = function() { this.remove(); };
          cover.appendChild(thumbnail);
        }
        var play = document.createElement('span');
        play.className = 'jl-favorite-video-play';
        play.setAttribute('aria-hidden', 'true');
        play.textContent = '▶';
        cover.appendChild(play);

        var remove = document.createElement('button');
        remove.type = 'button';
        remove.className = 'jl-favorite-video-remove';
        remove.title = 'Xóa khỏi yêu thích';
        remove.setAttribute('aria-label', 'Xóa khỏi yêu thích');
        remove.textContent = '×';
        remove.addEventListener('click', function() { window.removeFavoriteItem(item.id); });
        cover.appendChild(remove);

        var content = document.createElement('div');
        content.className = 'jl-favorite-video-content';
        var details = document.createElement('div');
        var course = document.createElement('span');
        course.className = 'jl-favorite-video-course';
        course.textContent = item.courseTitle || 'Khóa học';
        var title = document.createElement('h3');
        title.className = 'jl-favorite-video-title';
        title.textContent = item.title || 'Bài giảng';
        details.append(course, title);

        var link = document.createElement('a');
        link.className = 'jl-favorite-video-link';
        link.href = item.url || '#';
        link.textContent = 'Xem bài giảng →';
        content.append(details, link);
        card.append(cover, content);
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
