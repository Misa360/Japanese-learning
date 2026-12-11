<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="pageTitle" value="Phòng chơi Flashcard" scope="request"/>
<c:set var="activeNav" value="flashcards" scope="request"/>
<c:set var="roomOwner" value="${empty sessionScope.fullName ? sessionScope.username : sessionScope.fullName}"/>
<jsp:include page="/WEB-INF/views/partials/header.jsp"/>
<link rel="stylesheet" href="${ctx}/assets/css/flashcard-room-reference.css?v=20261204-3">

<div class="jl-flashcard-surface fc-room-page">
  <svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
    <symbol id="i-back" viewBox="0 0 24 24"><path d="M15 5l-7 7 7 7"/></symbol>
    <symbol id="i-pad" viewBox="0 0 24 24"><rect x="3" y="7" width="18" height="11" rx="4"/><path d="M8 10.5v4M6 12.5h4M15.5 11h.01M18 14h.01"/></symbol>
    <symbol id="i-quiz" viewBox="0 0 24 24"><path d="M4 12.5l3.5 3.5L13 8"/><path d="M16 9a2.5 2.5 0 114 1.8c-.8.6-1.5 1-1.5 2M18.5 17h.01"/></symbol>
    <symbol id="i-swap" viewBox="0 0 24 24"><path d="M4 8h15M15 4l4 4-4 4M20 16H5M9 12l-4 4 4 4"/></symbol>
    <symbol id="i-tf" viewBox="0 0 24 24"><path d="M3 12.5l3.5 3.5L12 8M14 19L18 5M17 13l4 4M21 13l-4 4"/></symbol>
    <symbol id="i-plus" viewBox="0 0 24 24"><path d="M12 5v14M5 12h14"/></symbol>
    <symbol id="i-check" viewBox="0 0 24 24"><path d="M5 12.5l4.5 4.5L19 7"/></symbol>
    <symbol id="i-heart" viewBox="0 0 24 24"><path d="M12 20.5s-8-4.9-8-11A4.5 4.5 0 0112 6.8 4.5 4.5 0 0120 9.5c0 6.1-8 11-8 11z"/></symbol>
    <symbol id="i-folder" viewBox="0 0 24 24"><path d="M3 7a2 2 0 012-2h4l2 2h8a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/></symbol>
    <symbol id="i-arrow" viewBox="0 0 24 24"><path d="M5 12h14M13 6l6 6-6 6"/></symbol>
  </defs></svg>

  <main class="wrap" id="lobbyView">
    <header class="panel head">
      <div class="row">
        <a class="ibtn" href="${ctx}/practice/flashcards" aria-label="Quay lại Flashcard"><svg class="i"><use href="#i-back"/></svg></a>
        <span class="deck-icon" aria-hidden="true"><svg class="i"><use href="#i-pad"/></svg></span>
        <h1 class="grow">Phòng chơi Flashcard</h1>
      </div>
      <p class="sub">Chọn trò chơi, bộ từ bạn muốn học và số từ trong lượt chơi.</p>
    </header>

    <form id="flashcard-game-form" method="post" action="${ctx}/practice/flashcards/room/start">
      <input type="hidden" name="csrf_token" value="<c:out value='${csrfToken}'/>"/>
      <input type="hidden" name="game_type" id="selected-game" value=""/>
      <input type="hidden" name="card_count" id="selected-count" value="5"/>

      <section class="panel" aria-labelledby="s1">
        <div class="step"><span class="ribbon" id="s1">1 · Chọn trò chơi</span></div>
        <div class="games" role="radiogroup" aria-label="Chọn trò chơi" id="games">
          <button class="gcard" type="button" role="radio" aria-checked="false" data-id="quiz"><span class="ico"><svg class="i"><use href="#i-quiz"/></svg></span><span class="txt"><b>Trắc nghiệm</b><span>Chọn nghĩa đúng cho từ tiếng Nhật.</span></span><span class="dot"></span></button>
          <button class="gcard" type="button" role="radio" aria-checked="false" data-id="match"><span class="ico"><svg class="i"><use href="#i-swap"/></svg></span><span class="txt"><b>Ghép cặp</b><span>Nối mỗi từ với nghĩa tương ứng.</span></span><span class="dot"></span></button>
          <button class="gcard" type="button" role="radio" aria-checked="false" data-id="truefalse"><span class="ico"><svg class="i"><use href="#i-tf"/></svg></span><span class="txt"><b>Đúng hay sai</b><span>Kiểm tra một cặp từ và nghĩa có khớp không.</span></span><span class="dot"></span></button>
        </div>
      </section>

      <section class="panel" aria-labelledby="s2">
        <div class="step"><span class="ribbon" id="s2">2 · Chọn bộ từ</span><p class="note">Chỉ học bộ của bạn và bộ chia sẻ đã yêu thích</p></div>
        <nav class="tabs" role="tablist" aria-label="Nguồn bộ từ" id="tabs">
          <button class="tab on" type="button" role="tab" aria-selected="true" data-t="folders">Thư mục</button>
          <button class="tab" type="button" role="tab" aria-selected="false" data-t="lessons">Bộ từ</button>
          <button class="tab" type="button" role="tab" aria-selected="false" data-t="fav">Yêu thích</button>
        </nav>

        <div class="room-pane" id="pane-folders" role="tabpanel">
          <c:choose><c:when test="${not empty myGameFolders}"><div class="folders">
            <c:forEach var="folder" items="${myGameFolders}">
              <button class="folder" type="button" data-folder-id="${folder.id}" aria-pressed="false" aria-disabled="${folder.cardCount == 0}">
                <span class="top"><span class="fi"><svg class="i"><use href="#i-folder"/></svg></span><b><c:out value="${folder.title}"/></b><span class="tick"><svg class="i plus"><use href="#i-plus"/></svg><svg class="i chk"><use href="#i-check"/></svg></span></span>
                <span class="chips"><span class="chip"><c:out value="${folder.deckCount}"/> bộ từ</span><span class="chip"><c:out value="${folder.cardCount}"/> từ</span></span>
                <span class="own"><c:out value="${roomOwner}"/></span>
              </button>
            </c:forEach>
          </div></c:when><c:otherwise><p class="note">Bạn chưa có thư mục nào.</p></c:otherwise></c:choose>
        </div>
        <div class="room-pane" id="pane-lessons" role="tabpanel" hidden>
          <c:choose><c:when test="${not empty myGameDecks}"><div class="decks">
            <c:forEach var="deck" items="${myGameDecks}"><button class="deck" type="button" data-deck-id="${deck.id}" aria-pressed="false" aria-disabled="${deck.cardCount == 0}"><span class="top"><span class="tick"><svg class="i plus"><use href="#i-plus"/></svg><svg class="i chk"><use href="#i-check"/></svg></span><b><c:out value="${deck.title}"/></b></span><span class="meta"><c:choose><c:when test="${deck.cardCount == 0}">Chưa có từ nào</c:when><c:otherwise><c:out value="${deck.cardCount}"/> từ</c:otherwise></c:choose><c:if test="${not empty deck.levelCode}"> · <c:out value="${deck.levelCode}"/></c:if></span></button></c:forEach>
          </div></c:when><c:otherwise><p class="note">Bạn chưa có bộ từ nào.</p></c:otherwise></c:choose>
        </div>
        <div class="room-pane" id="pane-fav" role="tabpanel" hidden>
          <c:choose><c:when test="${not empty favoriteSharedDecks}"><div class="decks">
            <c:forEach var="deck" items="${favoriteSharedDecks}"><button class="deck" type="button" data-deck-id="${deck.id}" aria-pressed="false" aria-disabled="${deck.cardCount == 0}"><span class="top"><span class="tick"><svg class="i plus"><use href="#i-plus"/></svg><svg class="i chk"><use href="#i-check"/></svg></span><b><c:out value="${deck.title}"/></b></span><span class="meta"><c:choose><c:when test="${deck.cardCount == 0}">Chưa có từ nào</c:when><c:otherwise><c:out value="${deck.cardCount}"/> từ</c:otherwise></c:choose><c:if test="${not empty deck.levelCode}"> · <c:out value="${deck.levelCode}"/></c:if></span><span class="fav"><svg class="i"><use href="#i-heart"/></svg>Đã yêu thích</span></button></c:forEach>
          </div></c:when><c:otherwise><p class="note">Chưa có bộ chia sẻ nào được yêu thích.</p></c:otherwise></c:choose>
        </div>
      </section>

      <section class="panel" aria-labelledby="s3">
        <div class="step"><span class="ribbon" id="s3">3 · Chọn số từ</span></div>
        <div class="count-row"><div><h3>Số từ tối thiểu trong lượt chơi</h3><p>Mỗi lượt cần ít nhất <b id="minTxt">5</b> từ trong các bộ bạn chọn.</p></div>
          <div class="chipsn" role="radiogroup" aria-label="Số từ tối thiểu" id="counts"><button class="chipn on" type="button" role="radio" aria-checked="true" data-n="5">5 từ</button><button class="chipn" type="button" role="radio" aria-checked="false" data-n="10">10 từ</button><button class="chipn" type="button" role="radio" aria-checked="false" data-n="15">15 từ</button><button class="chipn" type="button" role="radio" aria-checked="false" data-n="20">20 từ</button><button class="chipn" type="button" role="radio" aria-checked="false" data-n="30">30 từ</button></div>
        </div><div class="hintbox" id="hint">Nếu các bộ đã chọn có ít từ hơn lựa chọn, hệ thống sẽ dùng toàn bộ từ có sẵn.</div>
      </section>

      <div class="room-deck-data" hidden>
        <c:forEach var="deck" items="${myGameDecks}"><input type="hidden" data-deck-data="${deck.id}" data-words="${deck.cardCount}" data-folder="${empty deck.folderId ? '' : deck.folderId}" disabled/><input type="hidden" name="deck_ids" value="${deck.id}" data-deck-submit="${deck.id}" disabled/></c:forEach>
        <c:forEach var="deck" items="${favoriteSharedDecks}"><input type="hidden" data-deck-data="${deck.id}" data-words="${deck.cardCount}" data-folder="" disabled/><input type="hidden" name="deck_ids" value="${deck.id}" data-deck-submit="${deck.id}" disabled/></c:forEach>
      </div>
      <div class="panel foot"><div class="summary" aria-live="polite"><b id="sumTitle">Chưa chọn gì</b><span id="sumSub">Chọn một trò chơi và ít nhất một bộ từ để bắt đầu.</span></div><button class="btn" id="go" type="submit" disabled>Bắt đầu chơi <svg class="i"><use href="#i-arrow"/></svg></button></div>
      <p class="form-error" id="game-form-error" role="alert"></p>
    </form>
  </main>
</div>
<script src="${ctx}/assets/js/flashcard-room.js?v=20261204-1" defer></script>
<jsp:include page="/WEB-INF/views/partials/footer.jsp"/>
