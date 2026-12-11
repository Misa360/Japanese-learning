<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="deckOwnerName" value="${deck.id == 0 ? 'Ôn tập của bạn' : (empty deck.ownerName ? (deck.userId == null ? 'JLearn Nihongo' : 'Thành viên JLearn Nihongo') : deck.ownerName)}"/>
<c:set var="pageTitle" value="${deck.title}" scope="request"/>
<c:set var="activeNav" value="flashcards" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>
<link rel="stylesheet" href="${ctx}/assets/css/flashcard-study-reference.css">

<svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
  <symbol id="i-back" viewBox="0 0 24 24"><path d="M15 5l-7 7 7 7"/></symbol>
  <symbol id="i-next" viewBox="0 0 24 24"><path d="M9 5l7 7-7 7"/></symbol>
  <symbol id="i-folderplus" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><path d="M12 10v6M9 13h6"/></symbol>
  <symbol id="i-deck" viewBox="0 0 24 24"><rect x="7" y="3" width="13" height="15" rx="2"/><path d="M4 7v12a2 2 0 002 2h10"/><path d="M13.5 7.5l1.1 2.3 2.4.3-1.8 1.7.5 2.4-2.2-1.2-2.2 1.2.5-2.4-1.8-1.7 2.4-.3z"/></symbol>
  <symbol id="i-cards" viewBox="0 0 24 24"><rect x="8" y="3" width="12" height="15" rx="2"/><path d="M4 7v12a2 2 0 002 2h10"/></symbol>
  <symbol id="i-clock" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/></symbol>
  <symbol id="i-heart" viewBox="0 0 24 24"><path d="M12 20.5s-8-4.9-8-11A4.5 4.5 0 0112 6.8 4.5 4.5 0 0120 9.5c0 6.1-8 11-8 11z"/></symbol>
  <symbol id="i-close" viewBox="0 0 24 24"><path d="M6 6l12 12M18 6L6 18"/></symbol>
  <symbol id="i-folder" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/></symbol>
  <symbol id="i-search" viewBox="0 0 24 24"><circle cx="11" cy="11" r="7"/><path d="M20 20l-4-4"/></symbol>
  <symbol id="i-flip" viewBox="0 0 24 24"><path d="M20 11a8 8 0 00-14-4L4 9"/><path d="M4 4v5h5M4 13a8 8 0 0014 4l2-2M20 20v-5h-5"/></symbol>
</defs></svg>

<main class="jl-container jl-user-layout jl-flashcard-study-layout">
  <aside><jsp:include page="/WEB-INF/views/partials/sidebar_user.jsp"/></aside>
  <section class="jl-flashcard-page">
    <jsp:include page="/WEB-INF/views/partials/flash.jsp"/>
    <nav class="jl-flashcard-breadcrumb" aria-label="Đường dẫn"><a href="${ctx}/dashboard">Trang chủ</a><span>/</span><a href="${ctx}/practice/flashcards">Flashcard</a><span>/</span><strong><c:out value="${deck.title}"/></strong></nav>
    <c:choose>
      <c:when test="${empty deck.cards}">
        <div class="wrap"><section class="panel empty"><div class="ico"><svg class="i"><use href="#i-cards"/></svg></div><h3><c:choose><c:when test="${deck.id == 0}">Hôm nay chưa có từ vựng đến hạn</c:when><c:when test="${deck.cardCount == 0}">Bộ thẻ này chưa có thẻ nào</c:when><c:otherwise>Bạn đã ôn hết thẻ đến hạn</c:otherwise></c:choose></h3><p><c:choose><c:when test="${deck.id == 0}">Bạn đã hoàn thành lịch ôn hôm nay. Quay lại sau để tiếp tục.</c:when><c:when test="${deck.cardCount == 0}">Thêm thẻ đầu tiên để bắt đầu học.</c:when><c:otherwise>Các thẻ sẽ xuất hiện lại theo lịch ôn tập.</c:otherwise></c:choose></p><c:choose><c:when test="${deck.cardCount == 0 && deck.userId == sessionScope.userId}"><a class="btn" href="${ctx}/practice/flashcards/mine?view=form&amp;editDeckId=${deck.id}">Thêm thẻ đầu tiên</a></c:when><c:otherwise><a class="btn" href="${ctx}/practice/flashcards">Quay lại Flashcard</a></c:otherwise></c:choose></section></div>
      </c:when>
      <c:otherwise>
        <div class="wrap" id="flashcard-study" data-review-url="${reviewUrl}" data-csrf="<c:out value='${csrfToken}'/>" data-reviewable="${deck.reviewable}">
          <header class="panel head">
            <div class="row deck-top">
              <span class="deck-icon"><svg class="i"><use href="#i-deck"/></svg></span>
              <h1 class="grow"><c:out value="${deck.title}"/></h1>
              <div class="row" style="gap:10px;flex-wrap:nowrap">
                <c:if test="${deck.id != 0}"><form method="post" action="${ctx}/practice/flashcards/favorites/toggle" style="margin:0"><input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="entity_type" value="deck"><input type="hidden" name="entity_id" value="${deck.id}"><input type="hidden" name="return_to" value="/practice/flashcards/${deck.id}"><button id="fav" class="ibtn ${deck.favorite ? 'on' : ''}" type="submit" aria-label="${deck.favorite ? 'Bỏ khỏi yêu thích' : 'Thêm vào yêu thích'}" aria-pressed="${deck.favorite}" title="Yêu thích"><svg class="i"><use href="#i-heart"/></svg></button></form></c:if>
                <c:if test="${deck.id != 0 && deck.userId != sessionScope.userId}"><c:choose><c:when test="${not empty myFolders}"><button class="ibtn" id="addFolder" type="button" aria-label="Thêm vào thư mục" title="Thêm vào thư mục"><svg class="i"><use href="#i-folderplus"/></svg></button></c:when><c:otherwise><a class="ibtn" href="${ctx}/practice/flashcards/mine?tab=folders" aria-label="Tạo thư mục để lưu" title="Tạo thư mục để lưu"><svg class="i"><use href="#i-folderplus"/></svg></a></c:otherwise></c:choose></c:if>
                <a class="ibtn" href="${ctx}/practice/flashcards" aria-label="Quay lại Flashcard"><svg class="i"><use href="#i-back"/></svg></a>
              </div>
            </div>
            <div class="chips">
              <span class="chip owner"><span><c:out value="${deckOwnerName}"/></span></span>
              <span class="chip"><svg class="i"><use href="#i-cards"/></svg><span><c:out value="${deck.cardCount}"/> thuật ngữ</span></span>
              <c:if test="${not empty deck.levelCode}"><span class="chip level"><c:out value="${deck.levelCode}"/></span></c:if>
              <span class="chip"><svg class="i"><use href="#i-clock"/></svg><span><strong id="remaining-count"><c:out value="${fn:length(deck.cards)}"/></strong> <c:choose><c:when test="${deck.id == 0}">thẻ đến hạn</c:when><c:otherwise>thẻ cần học</c:otherwise></c:choose></span></span>
              <c:if test="${deck.id != 0 && not empty deck.createdAt}"><span class="chip"><svg class="i"><use href="#i-clock"/></svg><span><fmt:formatDate value="${deck.createdAt}" pattern="dd/MM/yyyy"/></span></span></c:if>
            </div>
          </header>

          <section aria-label="Thẻ ghi nhớ">
            <div class="stage"><div class="fcard" id="fcard" role="button" tabindex="0" aria-pressed="false" aria-label="Thẻ ghi nhớ. Bấm để lật thẻ"><div class="flip"><div class="face front"><span class="tag">Mặt trước</span><div class="term" id="frontTerm"></div><span class="hint"><svg class="i"><use href="#i-flip"/></svg>Bấm vào thẻ để lật</span></div><div class="face back"><span class="tag">Mặt sau</span><div class="meaning" id="backMeaning"></div><div class="sub" id="backSub"></div><span class="hint"><svg class="i"><use href="#i-flip"/></svg>Bấm vào thẻ để lật</span></div></div></div></div>
            <c:if test="${deck.reviewable}"><div class="rate" id="rate" role="group" aria-label="Bạn nhớ thẻ này thế nào?" aria-hidden="true"><button class="rbtn again" data-rating="1" tabindex="-1"><b>Học lại</b><span>Ôn lại ngay</span></button><button class="rbtn hard" data-rating="2" tabindex="-1"><b>Khó</b><span>Khoảng 1 ngày</span></button><button class="rbtn good" data-rating="3" tabindex="-1"><b>Tốt</b><span>Theo lịch ôn</span></button><button class="rbtn easy" data-rating="4" tabindex="-1"><b>Dễ</b><span>Giãn cách lâu hơn</span></button></div></c:if>
            <div class="nav"><button class="ibtn" id="prev" data-prev aria-label="Thẻ trước"><svg class="i"><use href="#i-back"/></svg></button><div class="prog"><div class="counter" aria-live="polite"><span id="card-number">1</span> <span>/ <b id="total"><c:out value="${fn:length(deck.cards)}"/></b></span></div><div class="bar" role="progressbar" aria-valuemin="1" id="barWrap"><i id="flashcard-progress-fill"></i></div></div><button class="ibtn yellow" id="next" data-next aria-label="Thẻ sau"><svg class="i"><use href="#i-next"/></svg></button></div>
            <p id="flashcard-feedback" class="jl-flashcard-feedback" role="status" aria-live="polite"></p><a id="flashcard-finished" class="btn" href="${ctx}/practice/flashcards" hidden>Quay lại thư viện</a>
          </section>

          <section class="panel" style="margin-top:36px"><div class="vhead"><h2>Từ vựng trong bài</h2></div><div class="vgrid" id="vgrid">
            <c:forEach var="card" items="${deck.cards}" varStatus="loop"><button class="vitem" type="button" data-i="${loop.index}" aria-label="Xem thẻ <c:out value='${card.frontContent}'/>"><span class="vterm"><c:out value="${card.frontContent}"/></span><span class="vmean"><c:out value="${card.backContent}"/></span></button></c:forEach>
          </div></section>
          <div id="flashcard-items" hidden><c:forEach var="card" items="${deck.cards}" varStatus="loop"><article class="jl-flashcard-item" data-card-id="${card.id}" data-deck-id="${card.deckId}" data-index="${loop.index}" data-front="<c:out value='${card.frontContent}'/>" data-back="<c:out value='${card.backContent}'/>" data-example="<c:out value='${card.exampleText}'/>" data-reviewed="false"></article></c:forEach></div>
        </div>
        <c:if test="${deck.id != 0 && deck.userId != sessionScope.userId && not empty myFolders}"><div class="modalbg" id="studyFolderModal" hidden><div class="modal" role="dialog" aria-modal="true" aria-labelledby="studyFolderTitle"><div class="mh"><span class="ibtn yellow"><svg class="i"><use href="#i-folderplus"/></svg></span><h2 id="studyFolderTitle">Thêm vào thư mục</h2><button class="ibtn" type="button" data-close-folder aria-label="Đóng"><svg class="i"><use href="#i-close"/></svg></button></div><form class="mb" method="post" action="${ctx}/practice/flashcards/favorites/add-to-folder" id="studyFolderForm"><input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"><input type="hidden" name="deck_id" value="${deck.id}"><label class="msearch"><svg class="i"><use href="#i-search"/></svg><input id="studyFolderSearch" placeholder="Tên thư mục" autocomplete="off"></label><div class="flist" id="studyFolderOptions" role="radiogroup" aria-label="Chọn thư mục"><c:forEach var="f" items="${myFolders}"><button type="button" class="fitem" data-folder-id="${f.id}" data-folder-name="<c:out value='${f.title}'/>"><span class="ficon"><svg class="i"><use href="#i-folder"/></svg></span><span class="fname"><b><c:out value="${f.title}"/></b><small><c:out value="${f.deckCount}"/> bộ thẻ · của tôi</small></span><span class="radio"></span></button></c:forEach></div><input type="hidden" name="folder_id" id="studyFolderId"><button class="mgo" id="studyFolderSubmit" disabled>Thêm bản sao vào thư mục</button></form></div></div></c:if>
      </c:otherwise>
    </c:choose>
  </section>
</main>
<script src="${ctx}/assets/js/flashcard.js?v=riki-20261204-reference" defer></script>
<style>.jl-flashcard-feedback{min-height:1.4em;text-align:center;color:var(--muted);font-weight:600}.jl-flashcard-feedback.is-error{color:#b02a43}.jl-flashcard-save-error{color:#b02a43}.empty .btn{display:inline-block;margin-top:18px;text-decoration:none}</style>
<script>(function(){var modal=document.getElementById('studyFolderModal');if(!modal)return;var selected='',id=document.getElementById('studyFolderId'),submit=document.getElementById('studyFolderSubmit'),search=document.getElementById('studyFolderSearch'),items=Array.from(document.querySelectorAll('[data-folder-id]'));function close(){modal.hidden=true;document.body.classList.remove('lock')}function open(){modal.hidden=false;document.body.classList.add('lock');search.focus()}document.querySelectorAll('#addFolder').forEach(function(b){b.addEventListener('click',open)});document.querySelectorAll('[data-close-folder]').forEach(function(b){b.addEventListener('click',close)});modal.addEventListener('click',function(e){if(e.target===modal)close()});document.addEventListener('keydown',function(e){if(e.key==='Escape'&&!modal.hidden)close()});document.getElementById('studyFolderOptions').addEventListener('click',function(e){var b=e.target.closest('[data-folder-id]');if(!b)return;selected=b.dataset.folderId;id.value=selected;submit.disabled=false;items.forEach(function(x){var on=x===b;x.classList.toggle('sel',on);x.setAttribute('aria-checked',on?'true':'false')})});search.addEventListener('input',function(){var q=search.value.trim().toLocaleLowerCase();items.forEach(function(x){x.hidden=!x.dataset.folderName.toLocaleLowerCase().includes(q)})})})();</script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
