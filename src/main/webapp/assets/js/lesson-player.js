/* F16 + F15: lưu vị trí video định kỳ, thưởng xu ngầm ở 90% và hiện modal ăn mừng (Ảnh 4) khi xem hết */
(function () {
  'use strict';

  var SAVE_EVERY_MS = 15000;
  var MIN_DELTA = 5;
  var rewardClaimed = false;
  var celebrationShown = false;
  var completionPromise = null;
  var lessonWasCompleted = false;

  function postForm(url, data, csrf) {
    var body = new URLSearchParams(data).toString();
    return fetch(url, {
      method: 'POST',
      credentials: 'same-origin',
      keepalive: true,
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'X-CSRF-Token': csrf,
        'X-Requested-With': 'XMLHttpRequest',
        'Accept': 'application/json'
      },
      body: body
    });
  }

  /* Kích hoạt hoàn thành ngầm (>= 90%) - thưởng 5 xu vào DB nhưng KHÔNG hiện popup */
  function triggerSilentComplete() {
    if (rewardClaimed) return completionPromise;
    rewardClaimed = true;
    var form = document.getElementById('complete-form');
    if (!form) return Promise.resolve(null);
    var csrf = form.querySelector('input[name="csrf_token"]') ? form.querySelector('input[name="csrf_token"]').value : '';
    completionPromise = postForm(form.getAttribute('action'), { csrf_token: csrf }, csrf)
      .then(function (r) { return r.json(); })
      .then(function (b) {
        if (b && b.ok) {
          var btn = document.getElementById('complete-btn');
          if (btn) { btn.textContent = 'Đã hoàn thành ✓'; btn.disabled = true; }
          var bar = document.getElementById('course-progress');
          var txt = document.getElementById('course-progress-text');
          if (bar && b.percent != null) bar.value = b.percent;
          if (txt && b.percent != null) txt.textContent = b.percent + '% (' + b.completedLessons + '/' + b.totalLessons + ' bài)';
          var item = document.querySelector('.jl-side-item.is-current');
          if (item) { item.classList.add('is-done'); var t = item.querySelector('.jl-tick'); if (t) t.textContent = '✓'; }

          var coinNum = document.getElementById('reward-coin-num');
          if (coinNum && b.coinsAwarded) {
            coinNum.textContent = (b.coinsAwarded < 10 ? '0' : '') + b.coinsAwarded;
          }
          var coinMsg = document.getElementById('reward-coin-msg');
          if (coinMsg && b.multiplier && b.multiplier > 1) {
            coinMsg.textContent = 'Bạn nhận thêm (x' + b.multiplier + ' từ chuỗi Streak)';
          }
        }
      })
      .catch(function () { /* lờ lỗi mạng khi gửi ngầm */ });
  }

  /* Hiệu ứng pháo giấy confetti mừng hoàn thành (Ảnh 4) */
  function spawnConfetti() {
    var container = document.getElementById('riki-confetti');
    if (!container) return;
    container.innerHTML = '';
    var colors = ['#ff5e7e', '#ffd166', '#06d6a0', '#118ab2', '#ff9f1c', '#a06cd5', '#ffffff'];
    for (var i = 0; i < 45; i++) {
      var piece = document.createElement('div');
      piece.className = 'riki-confetti-piece';
      piece.style.left = (Math.random() * 100) + '%';
      piece.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
      piece.style.width = (Math.random() * 8 + 6) + 'px';
      piece.style.height = (Math.random() * 12 + 8) + 'px';
      piece.style.animationDelay = (Math.random() * 1.5) + 's';
      piece.style.animationDuration = (Math.random() * 2 + 2.5) + 's';
      piece.style.transform = 'rotate(' + (Math.random() * 360) + 'deg)';
      container.appendChild(piece);
    }
  }

  /* Hiện modal ăn mừng khi xem hết 100% video (Ảnh 4) */
  function showCelebrationModal() {
    if (lessonWasCompleted) return;
    if (celebrationShown) return;
    celebrationShown = true;
    triggerSilentComplete();

    var modal = document.getElementById('riki-reward-modal');
    if (!modal) return;
    modal.style.display = 'flex';
    modal.classList.add('is-active');
    modal.setAttribute('aria-hidden', 'false');
    spawnConfetti();

    var closeBtn = document.getElementById('riki-reward-close');
    if (closeBtn) {
      closeBtn.onclick = function () {
        modal.style.display = 'none';
        modal.classList.remove('is-active');
      };
    }
  }

  /* ---------------- F16: Quản lý phát video & đo tiến độ ---------------- */
  function initPlayer() {
    var root = document.getElementById('lesson-player');
    if (!root) return;
    lessonWasCompleted = root.getAttribute('data-completed') === 'true';
    if (lessonWasCompleted) rewardClaimed = true;
    var url = root.getAttribute('data-position-url');
    var csrf = root.getAttribute('data-csrf') || '';
    var start = parseInt(root.getAttribute('data-start') || '0', 10) || 0;
    var duration = parseInt(root.getAttribute('data-duration') || '0', 10) || 0;
    var videoId = root.getAttribute('data-video-id') || '';
    var getTime = null;
    var getDur = function () { return duration; };
    var timer = null;
    var lastSent = -1;
    var ytPlayerInstance = null;

    function clamp(s) {
      s = Math.max(0, Math.floor(s || 0));
      var d = getDur();
      return d > 0 ? Math.min(s, d) : s;
    }

    function checkMilestones() {
      if (!getTime) return;
      var cur = clamp(getTime());
      var d = getDur();
      if (d > 0 && cur > 0) {
        var ratio = cur / d;
        if (ratio >= 0.90) {
          triggerSilentComplete();
        }
      }
    }

    function save(force) {
      if (!getTime || !url) return;
      var sec = clamp(getTime());
      checkMilestones();
      if (!force && lastSent >= 0 && Math.abs(sec - lastSent) < MIN_DELTA) return;
      lastSent = sec;
      postForm(url, { position_seconds: String(sec) }, csrf).catch(function () {});
    }

    function startTimer() {
      if (!timer) {
        timer = setInterval(function () {
          save(false);
        }, SAVE_EVERY_MS);
      }
    }

    function stopTimer() {
      if (timer) {
        clearInterval(timer);
        timer = null;
      }
    }

    document.addEventListener('visibilitychange', function () {
      if (document.visibilityState === 'hidden') save(true);
    });
    window.addEventListener('pagehide', function () { save(true); });

    /* HTML5 player */
    var html5 = document.getElementById('html5-player');
    if (html5) {
      getTime = function () { return html5.currentTime; };
      getDur = function () { return html5.duration || duration; };
      html5.addEventListener('loadedmetadata', function () {
        if (start > 0 && (!html5.duration || start < html5.duration - 5)) html5.currentTime = start;
      });
      html5.addEventListener('timeupdate', function () {
        var cur = html5.currentTime;
        var d = html5.duration || duration;
        if (d > 0 && (cur / d) >= 0.90) {
          triggerSilentComplete();
        }
      });
      html5.addEventListener('play', startTimer);
      html5.addEventListener('pause', function () { stopTimer(); save(true); });
      html5.addEventListener('ended', function () {
        stopTimer();
        save(true);
        showCelebrationModal();
      });
      return;
    }

    /* YouTube player */
    if (!videoId || !document.getElementById('yt-player')) return;
    function createYT() {
      ytPlayerInstance = new YT.Player('yt-player', {
        videoId: videoId,
        host: 'https://www.youtube-nocookie.com',
        playerVars: { rel: 0, modestbranding: 1, playsinline: 1, start: start, origin: window.location.origin },
        events: {
          onReady: function () {
            getTime = function () { return ytPlayerInstance.getCurrentTime(); };
            getDur = function () {
              var yd = ytPlayerInstance.getDuration();
              return yd > 0 ? yd : duration;
            };
          },
          onStateChange: function (e) {
            if (e.data === 1) { // Đang phát
              startTimer();
            } else if (e.data === 2) { // Tạm dừng
              stopTimer();
              save(true);
            } else if (e.data === 0) { // Video kết thúc 100%
              stopTimer();
              save(true);
              showCelebrationModal();
            }
          }
        }
      });
    }

    if (window.YT && window.YT.Player) {
      createYT();
    } else {
      var prev = window.onYouTubeIframeAPIReady;
      window.onYouTubeIframeAPIReady = function () {
        if (typeof prev === 'function') prev();
        createYT();
      };
      var s = document.createElement('script');
      s.src = 'https://www.youtube.com/iframe_api';
      document.head.appendChild(s);
    }
  }

  /* ---------------- Nút hoàn thành thủ công ---------------- */
  function initComplete() {
    var form = document.getElementById('complete-form');
    if (!form) return;
    form.addEventListener('submit', function (ev) {
      ev.preventDefault();
      triggerSilentComplete();
      showCelebrationModal();
    });
  }

  initPlayer();
  initComplete();
})();
