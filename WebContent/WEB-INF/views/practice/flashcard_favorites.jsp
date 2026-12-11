<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Flashcard yêu thích" scope="request"/>
<c:set var="activeNav" value="flashcards" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>
<link rel="stylesheet" href="${ctx}/assets/css/flashcard-shared-reference.css?v=20261204-2">
<link rel="stylesheet" href="${ctx}/assets/css/flashcard-favorites-reference.css?v=20261204-1">

<div class="fc-shared-page fc-favorites-page">
  <svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
    <symbol id="i-back" viewBox="0 0 24 24"><path d="M15 5l-7 7 7 7"/></symbol>
    <symbol id="i-book" viewBox="0 0 24 24"><rect x="5" y="3" width="14" height="18" rx="2"/><path d="M9 8h6M9 12h6M9 16h3"/></symbol>
    <symbol id="i-search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4"/></symbol>
    <symbol id="i-folder" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/></symbol>
    <symbol id="i-heart" viewBox="0 0 24 24"><path d="M12 20s-7-4.5-9-9a5 5 0 019-2.5A5 5 0 0121 11c-2 4.5-9 9-9 9z"/></symbol>
    <symbol id="i-globe" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></symbol>
    <symbol id="i-lock" viewBox="0 0 24 24"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 018 0v3"/></symbol>
    <symbol id="i-dots" viewBox="0 0 24 24"><circle cx="5" cy="12" r="1.2" fill="currentColor"/><circle cx="12" cy="12" r="1.2" fill="currentColor"/><circle cx="19" cy="12" r="1.2" fill="currentColor"/></symbol>
    <symbol id="i-next" viewBox="0 0 24 24"><path d="M9 5l7 7-7 7"/></symbol>
    <symbol id="i-nosearch" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4M8 11h6"/></symbol>
  </defs></svg>

  <div class="wrap">
    <div class="panel head">
      <div class="row">
        <a class="ibtn" href="${ctx}/practice/flashcards" aria-label="Quay lại"><svg class="i"><use href="#i-back"/></svg></a>
        <span class="ibtn pink" aria-hidden="true"><svg class="i"><use href="#i-heart"/></svg></span>
        <div class="grow"><h1>Flashcard yêu thích</h1><div class="favorite-subtitle">Thư mục và bộ thẻ bạn đã thả tim</div></div>
      </div>
      <form class="search favorite-search" method="get" action="${ctx}/practice/flashcards/favorites">
        <input type="hidden" name="tab" value="${tab}"><input type="hidden" name="level" value="${level}">
        <svg class="i" aria-hidden="true"><use href="#i-search"/></svg>
        <input name="q" value="<c:out value='${search}'/>" placeholder="Tìm kiếm bộ thẻ, thư mục..." aria-label="Tìm kiếm bộ thẻ, thư mục">
        <button class="btn" type="submit">Tìm</button>
      </form>
    </div>

    <section class="panel">
      <div class="bar">
        <nav class="tabs" aria-label="Loại yêu thích">
          <a class="tab ${tab == 'folders' ? 'on' : ''}" href="${ctx}/practice/flashcards/favorites?tab=folders&amp;q=<c:out value='${search}'/>&amp;level=${level}">Thư mục</a>
          <a class="tab ${tab == 'decks' ? 'on' : ''}" href="${ctx}/practice/flashcards/favorites?tab=decks&amp;q=<c:out value='${search}'/>&amp;level=${level}">Bộ thẻ</a>
        </nav>
        <c:if test="${tab == 'decks'}">
          <form class="level" method="get" action="${ctx}/practice/flashcards/favorites">
            <input type="hidden" name="tab" value="decks"><input type="hidden" name="q" value="<c:out value='${search}'/>">
            <label for="favoriteLevel">Cấp độ</label><select id="favoriteLevel" name="level" onchange="this.form.submit()">
              <option value="">Tất cả</option><option value="N5" ${level == 'N5' ? 'selected' : ''}>N5</option><option value="N4" ${level == 'N4' ? 'selected' : ''}>N4</option><option value="N3" ${level == 'N3' ? 'selected' : ''}>N3</option><option value="N2" ${level == 'N2' ? 'selected' : ''}>N2</option><option value="N1" ${level == 'N1' ? 'selected' : ''}>N1</option>
            </select>
          </form>
        </c:if>
      </div>

      <c:choose>
        <c:when test="${tab == 'folders'}">
          <c:choose><c:when test="${not empty folders}"><div class="grid">
            <c:forEach var="folder" items="${folders}">
              <article class="card favorite-card">
                <button class="dots" type="button" aria-label="Tuỳ chọn" aria-expanded="false"><svg class="i"><use href="#i-dots"/></svg></button>
                <span class="badge"><c:out value="${empty folder.levelCode ? 'Tất cả' : folder.levelCode}"/></span>
                <h3><c:out value="${folder.title}"/><svg class="vis" aria-label="${folder.visibility == 'public' ? 'Công khai' : 'Riêng tư'}"><use href="${folder.visibility == 'public' ? '#i-globe' : '#i-lock'}"/></svg></h3>
                <div class="chips"><span class="chip"><c:out value="${folder.deckCount}"/> bộ thẻ</span><span class="chip"><c:out value="${folder.cardCount}"/> thuật ngữ</span></div>
                <div class="owner"><span><small>Chia sẻ bởi</small><c:out value="${empty folder.ownerName ? 'JLearn Nihongo' : folder.ownerName}"/></span></div>
                <div class="menu favorite-menu" hidden>
                  <form method="post" action="${ctx}/practice/flashcards/favorites/toggle"><input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="entity_type" value="folder"><input type="hidden" name="entity_id" value="${folder.id}"><input type="hidden" name="return_to" value="/practice/flashcards/favorites?tab=folders"><button type="submit" class="danger"><svg class="i"><use href="#i-heart"/></svg>Bỏ khỏi ưa thích</button></form>
                </div>
              </article>
            </c:forEach>
          </div></c:when><c:otherwise><div class="empty"><div class="ico"><svg class="i"><use href="#i-heart"/></svg></div><h3>Chưa có thư mục ưa thích</h3><p>Bấm “Thêm vào ưa thích” trong menu của một thư mục để lưu lại ở đây.</p></div></c:otherwise></c:choose>
        </c:when>
        <c:otherwise>
          <c:choose><c:when test="${not empty decks}"><div class="grid">
            <c:forEach var="deck" items="${decks}">
              <article class="card favorite-card">
                <button class="dots" type="button" aria-label="Tuỳ chọn" aria-expanded="false"><svg class="i"><use href="#i-dots"/></svg></button>
                <span class="badge"><c:out value="${empty deck.levelCode ? 'Tất cả' : deck.levelCode}"/></span>
                <h3><a class="favorite-card-link" href="${ctx}/practice/flashcards/${deck.id}"><c:out value="${deck.title}"/></a><svg class="vis" aria-label="${deck.visibility == 'public' ? 'Công khai' : 'Riêng tư'}"><use href="${deck.visibility == 'public' ? '#i-globe' : '#i-lock'}"/></svg></h3>
                <div class="chips"><span class="chip"><c:out value="${deck.cardCount}"/> thuật ngữ</span></div>
                <div class="owner"><span><small>Chia sẻ bởi</small><c:out value="${empty deck.ownerName ? 'JLearn Nihongo' : deck.ownerName}"/></span></div>
                <div class="menu favorite-menu" hidden>
                  <form method="post" action="${ctx}/practice/flashcards/favorites/toggle"><input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="entity_type" value="deck"><input type="hidden" name="entity_id" value="${deck.id}"><input type="hidden" name="return_to" value="/practice/flashcards/favorites?tab=decks"><button type="submit" class="danger"><svg class="i"><use href="#i-heart"/></svg>Bỏ khỏi ưa thích</button></form>
                  <c:if test="${deck.userId == null || deck.userId != sessionScope.userId}"><c:choose><c:when test="${not empty myFolders}"><form method="post" action="${ctx}/practice/flashcards/favorites/add-to-folder"><input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="deck_id" value="${deck.id}"><label class="favorite-save-label">Lưu bản sao vào thư mục<select name="folder_id" required><option value="">Chọn thư mục</option><c:forEach var="f" items="${myFolders}"><option value="${f.id}"><c:out value="${f.title}"/></option></c:forEach></select></label><button type="submit"><svg class="i"><use href="#i-folder"/></svg>Thêm vào thư mục</button></form></c:when><c:otherwise><a href="${ctx}/practice/flashcards/mine?tab=folders">Tạo thư mục để lưu</a></c:otherwise></c:choose></c:if>
                </div>
              </article>
            </c:forEach>
          </div></c:when><c:otherwise><div class="empty"><div class="ico"><svg class="i"><use href="#i-heart"/></svg></div><h3>Chưa có bộ thẻ ưa thích</h3><p>Bấm “Thêm vào ưa thích” trong menu của một bộ thẻ để lưu lại ở đây.</p></div></c:otherwise></c:choose>
        </c:otherwise>
      </c:choose>
    </section>
  </div>
</div>
<script>
(()=>{const page=document.querySelector('.fc-favorites-page');if(!page)return;page.addEventListener('click',e=>{if(e.target.closest('.favorite-menu'))return;const clicked=e.target.closest('.dots');page.querySelectorAll('.favorite-menu').forEach(menu=>{if(!clicked||menu!==clicked.parentElement.querySelector('.favorite-menu')){menu.hidden=true;menu.parentElement.querySelector('.dots')?.setAttribute('aria-expanded','false')}});if(clicked){e.preventDefault();e.stopPropagation();const menu=clicked.parentElement.querySelector('.favorite-menu');menu.hidden=!menu.hidden;clicked.setAttribute('aria-expanded',String(!menu.hidden))}});document.addEventListener('click',e=>{if(!page.contains(e.target))page.querySelectorAll('.favorite-menu').forEach(m=>{m.hidden=true;m.parentElement.querySelector('.dots')?.setAttribute('aria-expanded','false')})});})();
</script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
