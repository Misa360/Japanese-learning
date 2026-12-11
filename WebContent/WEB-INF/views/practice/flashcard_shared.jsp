<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Flashcard được chia sẻ" scope="request"/>
<c:set var="activeNav" value="flashcards" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>
<link rel="stylesheet" href="${ctx}/assets/css/flashcard-shared-reference.css?v=20261204-1">

<div class="fc-shared-page">
  <svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
    <symbol id="i-back" viewBox="0 0 24 24"><path d="M15 5l-7 7 7 7"/></symbol>
    <symbol id="i-book" viewBox="0 0 24 24"><rect x="5" y="3" width="14" height="18" rx="2"/><path d="M9 8h6M9 12h6M9 16h3"/></symbol>
    <symbol id="i-search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4"/></symbol>
    <symbol id="i-share" viewBox="0 0 24 24"><circle cx="6" cy="12" r="2.5"/><circle cx="18" cy="6" r="2.5"/><circle cx="18" cy="18" r="2.5"/><path d="M8.2 10.8l7.6-3.6M8.2 13.2l7.6 3.6"/></symbol>
    <symbol id="i-folder" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/></symbol>
    <symbol id="i-folderplus" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><path d="M12 10v6M9 13h6"/></symbol>
    <symbol id="i-close" viewBox="0 0 24 24"><path d="M6 6l12 12M18 6L6 18"/></symbol>
    <symbol id="i-globe" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18"/></symbol>
    <symbol id="i-lock" viewBox="0 0 24 24"><rect x="5" y="11" width="14" height="9" rx="2"/><path d="M8 11V8a4 4 0 018 0v3"/></symbol>
    <symbol id="i-dots" viewBox="0 0 24 24"><circle cx="5" cy="12" r="1.2" fill="currentColor"/><circle cx="12" cy="12" r="1.2" fill="currentColor"/><circle cx="19" cy="12" r="1.2" fill="currentColor"/></symbol>
    <symbol id="i-heart" viewBox="0 0 24 24"><path d="M12 20s-7-4.5-9-9a5 5 0 019-2.5A5 5 0 0121 11c-2 4.5-9 9-9 9z"/></symbol>
    <symbol id="i-next" viewBox="0 0 24 24"><path d="M9 5l7 7-7 7"/></symbol>
    <symbol id="i-nosearch" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4M8 11h6"/></symbol>
  </defs></svg>

  <main class="wrap" id="sharedView">
    <section class="panel head">
      <div class="row">
        <button class="ibtn" id="shBack" type="button" aria-label="Quay lại"><svg class="i"><use href="#i-back"/></svg></button>
        <span class="ibtn pink" style="background:#e0e8ff" aria-hidden="true"><svg class="i"><use href="#i-share"/></svg></span>
        <div class="grow"><h1>Flashcard được chia sẻ</h1><div style="font-weight:600;color:var(--ink)">Thư mục và bộ thẻ được chia sẻ công khai</div></div>
      </div>
      <form class="search" method="get" action="${ctx}/practice/flashcards/shared">
        <input type="hidden" name="tab" value="${tab}"><input type="hidden" name="level" value="${level}">
        <svg class="i" style="width:22px;height:22px;color:var(--muted)"><use href="#i-search"/></svg>
        <input name="q" value="<c:out value='${search}'/>" placeholder="Tìm kiếm bộ thẻ, thư mục..." aria-label="Tìm kiếm">
        <button class="btn" type="submit">Tìm</button>
      </form>
    </section>

    <section class="panel">
      <div class="bar">
        <nav class="tabs" aria-label="Loại nội dung">
          <a class="tab ${tab == 'folders' ? 'on' : ''}" href="${ctx}/practice/flashcards/shared?tab=folders&amp;q=<c:out value='${search}'/>&amp;level=${level}">Thư mục</a>
          <a class="tab ${tab == 'decks' ? 'on' : ''}" href="${ctx}/practice/flashcards/shared?tab=decks&amp;q=<c:out value='${search}'/>&amp;level=${level}">Bộ thẻ</a>
        </nav>
        <c:if test="${tab == 'decks'}"><form class="level" id="levelFilter" method="get" action="${ctx}/practice/flashcards/shared">
          <input type="hidden" name="tab" value="${tab}"><input type="hidden" name="q" value="<c:out value='${search}'/>">
          <label for="shLevel" style="margin:0">Cấp độ</label>
          <select id="shLevel" name="level">
            <option value="">Tất cả</option>
            <option value="N5" ${level == 'N5' ? 'selected' : ''}>N5</option><option value="N4" ${level == 'N4' ? 'selected' : ''}>N4</option>
            <option value="N3" ${level == 'N3' ? 'selected' : ''}>N3</option><option value="N2" ${level == 'N2' ? 'selected' : ''}>N2</option>
            <option value="N1" ${level == 'N1' ? 'selected' : ''}>N1</option>
          </select>
        </form></c:if>
      </div>

      <c:choose>
        <c:when test="${tab == 'folders'}">
          <c:choose><c:when test="${not empty folders}"><div class="grid">
            <c:forEach var="folder" items="${folders}">
              <article class="card" data-href="${ctx}/practice/flashcards/folders/${folder.id}" data-type="folder" data-id="${folder.id}" data-favorite="${folder.favorite}">
                <button class="dots" type="button" aria-label="Tùy chọn"><svg class="i"><use href="#i-dots"/></svg></button>
                <span class="badge"><c:out value="${empty folder.levelCode ? 'Tất cả' : folder.levelCode}"/></span>
                <h3><c:out value="${folder.title}"/><svg class="i vis" aria-label="Công khai"><use href="#i-globe"/></svg></h3>
                <div class="chips"><span class="chip">${folder.cardCount} thuật ngữ</span></div>
                <div class="owner"><span><small>Chia sẻ bởi</small><c:out value="${empty folder.ownerName ? 'JLearn Nihongo' : folder.ownerName}"/></span></div>
              </article>
            </c:forEach>
          </div></c:when><c:otherwise><div class="empty"><div class="ico"><svg class="i"><use href="#i-nosearch"/></svg></div><h3>Không tìm thấy thư mục</h3><p>Thử từ khóa hoặc cấp độ JLPT khác nhé.</p></div></c:otherwise></c:choose>
        </c:when>
        <c:otherwise>
          <c:choose><c:when test="${not empty decks}"><div class="grid">
            <c:forEach var="deck" items="${decks}">
              <article class="card" data-href="${ctx}/practice/flashcards/${deck.id}" data-type="deck" data-id="${deck.id}" data-favorite="${deck.favorite}">
                <button class="dots" type="button" aria-label="Tùy chọn"><svg class="i"><use href="#i-dots"/></svg></button>
                <span class="badge"><c:out value="${empty deck.levelCode ? 'Tất cả' : deck.levelCode}"/></span>
                <h3><c:out value="${deck.title}"/><svg class="i vis" aria-label="Công khai"><use href="#i-globe"/></svg></h3>
                <div class="chips"><span class="chip">${deck.cardCount} thuật ngữ</span></div>
                <div class="owner"><span><small>Chia sẻ bởi</small><c:out value="${empty deck.ownerName ? 'JLearn Nihongo' : deck.ownerName}"/></span></div>
              </article>
            </c:forEach>
          </div></c:when><c:otherwise><div class="empty"><div class="ico"><svg class="i"><use href="#i-nosearch"/></svg></div><h3>Không tìm thấy bộ thẻ</h3><p>Thử từ khóa hoặc cấp độ JLPT khác nhé.</p></div></c:otherwise></c:choose>
        </c:otherwise>
      </c:choose>

      <c:if test="${pages > 1}"><nav class="pager" aria-label="Phân trang">
        <c:if test="${page > 1}"><a class="pg" href="${ctx}/practice/flashcards/shared?tab=${tab}&amp;q=<c:out value='${search}'/>&amp;level=${level}&amp;page=${page - 1}" aria-label="Trang trước"><svg class="i"><use href="#i-back"/></svg></a></c:if>
        <c:forEach var="p" begin="1" end="${pages}"><a class="pg ${p == page ? 'on' : ''}" href="${ctx}/practice/flashcards/shared?tab=${tab}&amp;q=<c:out value='${search}'/>&amp;level=${level}&amp;page=${p}" aria-label="Trang ${p}">${p}</a></c:forEach>
        <c:if test="${page < pages}"><a class="pg nx" href="${ctx}/practice/flashcards/shared?tab=${tab}&amp;q=<c:out value='${search}'/>&amp;level=${level}&amp;page=${page + 1}" aria-label="Trang sau"><svg class="i"><use href="#i-next"/></svg></a></c:if>
      </nav></c:if>
    </section>
  </main>

  <input type="hidden" id="sharedCsrf" value="<c:out value='${csrfToken}'/>">
  <input type="hidden" id="sharedReturnTo" value="/practice/flashcards/shared?tab=${tab}&amp;q=<c:out value='${search}'/>&amp;level=${level}&amp;page=${page}">
  <div class="modalbg hide" id="saveModal" role="dialog" aria-modal="true" aria-labelledby="saveTitle">
    <div class="modal"><div class="mh"><span class="ibtn pink" style="background:var(--yellow)" aria-hidden="true"><svg class="i"><use href="#i-folderplus"/></svg></span><h2 id="saveTitle">Thêm vào thư mục</h2><button class="ibtn" type="button" id="saveClose" aria-label="Đóng"><svg class="i"><use href="#i-close"/></svg></button></div>
      <div class="mb"><form method="post" action="${ctx}/practice/flashcards/favorites/add-to-folder" id="saveForm">
        <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="deck_id" id="saveDeckId">
        <label for="saveFolder">Chọn thư mục của bạn để lưu bản sao</label>
        <select id="saveFolder" name="folder_id" required><option value="">Chọn thư mục</option><c:forEach var="f" items="${myFolders}"><option value="${f.id}"><c:out value="${f.title}"/></option></c:forEach></select>
        <c:choose><c:when test="${not empty myFolders}"><button class="btn" type="submit">Lưu vào thư mục</button></c:when><c:otherwise><a class="btn" style="display:block;text-align:center;text-decoration:none" href="${ctx}/practice/flashcards/mine?tab=folders">Tạo thư mục để lưu</a></c:otherwise></c:choose>
      </form></div>
    </div>
  </div>
</div>

<script>
(()=>{
  const root=document.querySelector('.fc-shared-page');
  const modal=document.getElementById('saveModal');
  const icon=(id)=>'<svg class="i"><use href="#i-'+id+'"></use></svg>';
  document.getElementById('shBack').addEventListener('click',()=>history.back());
  document.getElementById('shLevel')?.addEventListener('change',()=>document.getElementById('levelFilter').submit());
  document.getElementById('saveClose').addEventListener('click',()=>modal.classList.add('hide'));
  modal.addEventListener('click',e=>{if(e.target===modal)modal.classList.add('hide')});
  document.addEventListener('keydown',e=>{if(e.key==='Escape')modal.classList.add('hide')});
  root.addEventListener('click',e=>{
    const dots=e.target.closest('.dots');
    if(dots){
      e.preventDefault();e.stopPropagation();root.querySelectorAll('.menu').forEach(menu=>menu.remove());
      const card=dots.closest('.card'),menu=document.createElement('div');menu.className='menu';
      const isDeck=card.dataset.type==='deck';
      menu.innerHTML=(isDeck?'<button type="button" data-action="folder">'+icon('folderplus')+'Thêm vào thư mục</button>':'')+'<button type="button" data-action="favorite">'+icon('heart')+(card.dataset.favorite==='true'?'Bỏ khỏi ưa thích':'Thêm vào ưa thích')+'</button>';
      menu.addEventListener('click',action=>{
        const button=action.target.closest('button');if(!button)return;
        if(button.dataset.action==='folder'){
          document.getElementById('saveDeckId').value=card.dataset.id;
          const folders=document.getElementById('saveFolder');if(folders)folders.value='';
          modal.classList.remove('hide');
        }else{
          const form=document.createElement('form');form.method='post';form.action='${ctx}/practice/flashcards/favorites/toggle';
          [['csrf_token',document.getElementById('sharedCsrf').value],['entity_type',card.dataset.type],['entity_id',card.dataset.id],['return_to',document.getElementById('sharedReturnTo').value]].forEach(([name,value])=>{const input=document.createElement('input');input.type='hidden';input.name=name;input.value=value;form.appendChild(input)});
          document.body.appendChild(form);form.submit();
        }
      });
      card.appendChild(menu);return;
    }
    const card=e.target.closest('.card');if(card&&!e.target.closest('.menu'))window.location.href=card.dataset.href;
  });
  document.addEventListener('click',e=>{if(!e.target.closest('.card'))root.querySelectorAll('.menu').forEach(menu=>menu.remove())});
})();
</script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
