
(function () {
  'use strict';
  var session = document.getElementById('flashcard-study');
  if (!session) return;

  var cards = Array.prototype.slice.call(session.querySelectorAll('.jl-flashcard-item'));
  var flashcard = document.getElementById('fcard');
  var rate = document.getElementById('rate');
  var front = document.getElementById('frontTerm');
  var back = document.getElementById('backMeaning');
  var example = document.getElementById('backSub');
  var number = document.getElementById('card-number');
  var total = document.getElementById('total');
  var remaining = document.getElementById('remaining-count');
  var progress = document.getElementById('flashcard-progress-fill');
  var progressBar = document.getElementById('barWrap');
  var feedback = document.getElementById('flashcard-feedback');
  var finished = document.getElementById('flashcard-finished');
  var prev = document.getElementById('prev');
  var next = document.getElementById('next');
  var list = Array.prototype.slice.call(document.querySelectorAll('.vitem'));
  var index = 0;
  var busy = false;
  var reviewable = session.dataset.reviewable === 'true';
  var reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  if (total) total.textContent = String(cards.length);
  if (progressBar) progressBar.setAttribute('aria-valuemax', String(cards.length));

  function setFeedback(message, isError) {
    if (!feedback) return;
    feedback.textContent = message || '';
    feedback.classList.toggle('is-error', Boolean(isError));
  }

  function setRate(show) {
    if (!rate) return;
    rate.classList.toggle('show', show);
    rate.setAttribute('aria-hidden', show ? 'false' : 'true');
    rate.querySelectorAll('button').forEach(function (button) { button.tabIndex = show ? 0 : -1; });
  }

  function nextAvailable(from, direction) {
    for (var step = 1; step <= cards.length; step++) {
      var candidate = (from + direction * step + cards.length) % cards.length;
      if (cards[candidate].dataset.reviewed !== 'true') return candidate;
    }
    return -1;
  }

  function showCard(nextIndex) {
    if (nextIndex < 0 || nextIndex >= cards.length || cards[nextIndex].dataset.reviewed === 'true') return;
    index = nextIndex;
    var item = cards[index];
    flashcard.classList.add('instant');
    flashcard.classList.remove('flipped');
    flashcard.setAttribute('aria-pressed', 'false');
    setRate(false);
    front.textContent = item.dataset.front || '';
    back.textContent = item.dataset.back || '';
    example.textContent = item.dataset.example || '';
    number.textContent = String(index + 1);
    progress.style.width = ((index + 1) / Math.max(cards.length, 1) * 100) + '%';
    progressBar.setAttribute('aria-valuenow', String(index + 1));
    list.forEach(function (button, i) {
      button.classList.toggle('now', i === index);
      button.classList.toggle('reviewed', cards[i].dataset.reviewed === 'true');
    });
    void flashcard.offsetWidth;
    flashcard.classList.remove('instant');
    setFeedback('');
  }

  function finish() {
    flashcard.hidden = true;
    if (rate) rate.hidden = true;
    document.querySelector('.nav').hidden = true;
    if (finished) finished.hidden = false;
    setFeedback('Bạn đã ôn xong các thẻ trong lượt này.');
  }

  function flip() {
    if (flashcard.hidden) return;
    var flipped = flashcard.classList.toggle('flipped');
    flashcard.setAttribute('aria-pressed', flipped ? 'true' : 'false');
    setRate(flipped && reviewable);
  }

  function submitRating(button) {
    if (busy) return;
    busy = true;
    rate.querySelectorAll('button').forEach(function (item) { item.disabled = true; });
    setFeedback('Đang lưu kết quả ôn tập…');
    var card = cards[index];
    var body = new URLSearchParams();
    body.set('card_id', card.dataset.cardId);
    if (card.dataset.deckId) body.set('deck_id', card.dataset.deckId);
    body.set('rating', button.dataset.rating);

    fetch(session.dataset.reviewUrl, {
      method: 'POST',
      credentials: 'same-origin',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
        'X-CSRF-Token': session.dataset.csrf || '',
        'X-Requested-With': 'XMLHttpRequest',
        'Accept': 'application/json'
      },
      body: body.toString()
    }).then(function (response) {
      return response.json().then(function (payload) {
        if (!response.ok || !payload.ok) throw new Error(payload.error || 'Không thể lưu kết quả ôn tập.');
        return payload;
      });
    }).then(function (payload) {
      card.dataset.reviewed = 'true';
      list[index].classList.add('reviewed');
      var left = cards.filter(function (item) { return item.dataset.reviewed !== 'true'; }).length;
      if (remaining) remaining.textContent = String(left);
      rate.querySelectorAll('button').forEach(function (item) { item.disabled = false; });
      busy = false;
      var target = nextAvailable(index, 1);
      if (target < 0) finish();
      else {
        showCard(target);
        setFeedback(payload.message || 'Đã lưu lịch ôn tập.');
        flashcard.focus();
      }
    }).catch(function (error) {
      rate.querySelectorAll('button').forEach(function (item) { item.disabled = false; });
      busy = false;
      setFeedback(error.message || 'Không thể kết nối. Hãy thử lại.', true);
    });
  }

  flashcard.addEventListener('click', flip);
  flashcard.addEventListener('keydown', function (event) {
    if (event.target === flashcard && (event.key === 'Enter' || event.key === ' ')) {
      event.preventDefault();
      flip();
    }
  });
  if (rate) rate.addEventListener('click', function (event) {
    var button = event.target.closest('[data-rating]');
    if (button) submitRating(button);
  });
  prev.addEventListener('click', function () { var target = nextAvailable(index, -1); if (target >= 0) showCard(target); });
  next.addEventListener('click', function () { var target = nextAvailable(index, 1); if (target >= 0) showCard(target); });
  document.getElementById('vgrid').addEventListener('click', function (event) {
    var button = event.target.closest('.vitem');
    if (!button) return;
    var target = Number(button.dataset.i);
    if (cards[target] && cards[target].dataset.reviewed !== 'true') {
      showCard(target);
      window.scrollTo({ top: 0, behavior: reduceMotion ? 'auto' : 'smooth' });
      flashcard.focus();
    }
  });
  document.addEventListener('keydown', function (event) {
    if (event.target.closest('input,textarea,select,button,a') || document.body.classList.contains('lock')) return;
    if (event.key === 'ArrowLeft') prev.click();
    if (event.key === 'ArrowRight') next.click();
    var keyRating = { '1': '1', '2': '2', '3': '3', '4': '4' }[event.key];
    if (keyRating && flashcard.classList.contains('flipped') && rate) {
      var ratingButton = rate.querySelector('[data-rating="' + keyRating + '"]');
      if (ratingButton) submitRating(ratingButton);
    }
  });

  showCard(0);
})();
