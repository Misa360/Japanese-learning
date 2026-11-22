/* common.js - Riki JLearn interactive helpers (Loader, Streak Modal, Alerts, Theme, Notifications) */
(function () {
  'use strict';

  /* ================= 1. MÀN HÌNH TẢI (CHỈ HIỆN KHI VÀO HỌC BÀI HOẶC CHỈ ĐỊNH) ================= */
  var loader = document.getElementById('riki-loader');

  function hideLoader() {
    if (loader) {
      loader.classList.remove('is-active');
      loader.style.display = 'none';
    }
  }

  function showLoader() {
    if (loader) {
      loader.style.display = 'flex';
      setTimeout(function () {
        loader.classList.add('is-active');
      }, 10);
      // Tự tắt sau 6s phòng ngừa mạng treo
      setTimeout(hideLoader, 6000);
    }
  }

  // Tắt màn hình tải khi trang đã sẵn sàng
  hideLoader();
  window.addEventListener('load', hideLoader);
  window.addEventListener('pageshow', hideLoader);

  // CHỈ bật loader khi nhấn vào hành động HỌC BÀI (/learn/..., /continue...)
  document.addEventListener('click', function (e) {
    var a = e.target.closest('a');
    if (!a) return;

    var href = a.getAttribute('href') || '';
    var isStudyAction = href.includes('/learn/') || href.includes('/continue') || a.getAttribute('data-load') === 'true';

    if (!isStudyAction) {
      return; // Bỏ qua tất cả các liên kết điều hướng thông thường
    }

    if (a.getAttribute('target') === '_blank') return;

    showLoader();
  });

  // Bật loader khi gửi form học bài
  document.addEventListener('submit', function (e) {
    var form = e.target;
    if (form && form.getAttribute('data-load') === 'true') {
      showLoader();
    }
  });

  /* ================= 2. FLOATING TOAST NOTIFICATION (GLOBAL) ================= */
  function showFloatingToast(msg, isSuccess) {
    var oldToast = document.querySelector('.riki-floating-toast');
    if (oldToast && oldToast.parentNode) oldToast.parentNode.removeChild(oldToast);

    var toast = document.createElement('div');
    toast.className = 'riki-floating-toast' + (isSuccess ? ' is-success' : '');
    toast.innerHTML = (isSuccess ? '✓ ' : 'ℹ ') + msg;
    document.body.appendChild(toast);

    setTimeout(function() {
      toast.style.opacity = '0';
      toast.style.transition = 'opacity 0.3s ease';
      setTimeout(function() {
        if (toast.parentNode) toast.parentNode.removeChild(toast);
      }, 300);
    }, 2800);
  }
  window.showFloatingToast = showFloatingToast;

  /* ================= 3. THÔNG BÁO DROPDOWN (GLOBAL) ================= */
  function toggleNotifDropdown(e) {
    if (e) {
      if (typeof e.stopPropagation === 'function') e.stopPropagation();
      if (typeof e.preventDefault === 'function') e.preventDefault();
    }
    var panel = document.getElementById('riki-notif-panel');
    if (!panel) return;

    var isHidden = (panel.style.display === 'none' || !panel.style.display || !panel.classList.contains('is-open'));
    if (isHidden) {
      panel.style.display = 'block';
      panel.classList.add('is-open');
    } else {
      panel.style.display = 'none';
      panel.classList.remove('is-open');
    }
  }
  window.toggleNotifDropdown = toggleNotifDropdown;

  function markAllNotifsRead() {
    var badge = document.getElementById('riki-notif-count');
    var items = document.querySelectorAll('.riki-notif-item');
    items.forEach(function(item) {
      item.classList.remove('is-unread');
      item.style.opacity = '0.7';
      item.style.background = '#f8fafc';
      item.style.borderLeft = '1px solid #e2e8f0';
    });
    if (badge) badge.style.display = 'none';
    try { localStorage.setItem('riki_notifs_read', 'true'); } catch (err) { /* storage can be disabled */ }
    showFloatingToast('Đã đánh dấu tất cả thông báo là đã đọc', true);
  }
  window.markAllNotifsRead = markAllNotifsRead;

  function initNotificationState() {
    var items = document.querySelectorAll('.riki-notif-item');
    var badge = document.getElementById('riki-notif-count');
    if (!items.length || !badge) return;
    var allRead = false;
    try { allRead = localStorage.getItem('riki_notifs_read') === 'true'; } catch (err) { /* storage can be disabled */ }
    if (allRead) {
      items.forEach(function(item) {
        item.classList.remove('is-unread');
        item.style.opacity = '0.7';
        item.style.background = '#f8fafc';
        item.style.borderLeft = '1px solid #e2e8f0';
      });
      badge.style.display = 'none';
      return;
    }
    var unreadCount = document.querySelectorAll('.riki-notif-item.is-unread').length;
    badge.textContent = unreadCount;
    badge.style.display = unreadCount ? '' : 'none';
  }

  document.addEventListener('click', function(e) {
    var panel = document.getElementById('riki-notif-panel');
    var bell = document.getElementById('riki-notif-bell');
    if (panel && bell) {
      if (!panel.contains(e.target) && !bell.contains(e.target)) {
        panel.style.display = 'none';
        panel.classList.remove('is-open');
      }
    }
  });

  /* ================= 4. THEME TOGGLE SÁNG / TỐI (GLOBAL) ================= */
  function updateThemeUI(isDark) {
    var icon = document.getElementById('riki-theme-icon');
    var toggle = document.getElementById('riki-theme-toggle');
    if (icon) {
      icon.textContent = isDark ? '🌙' : '☀️';
    }
    if (toggle) {
      if (isDark) toggle.classList.add('is-dark');
      else toggle.classList.remove('is-dark');
    }
  }
  window.updateThemeUI = updateThemeUI;

  function toggleThemeWithRipple(e) {
    if (e) {
      if (typeof e.stopPropagation === 'function') e.stopPropagation();
      if (typeof e.preventDefault === 'function') e.preventDefault();
    }
    var isCurrentlyDark = document.body.classList.contains('riki-dark-theme');
    var nextDark = !isCurrentlyDark;

    if (nextDark) {
      document.body.classList.add('riki-dark-theme');
      localStorage.setItem('riki_dark_theme', 'true');
      updateThemeUI(true);
    } else {
      document.body.classList.remove('riki-dark-theme');
      localStorage.setItem('riki_dark_theme', 'false');
      updateThemeUI(false);
    }

    // Hiệu ứng ripple mượt mà
    try {
      var btn = document.getElementById('riki-theme-toggle') || (e ? (e.currentTarget || e.target) : null);
      var x = window.innerWidth - 60;
      var y = 35;
      if (btn && btn.getBoundingClientRect) {
        var rect = btn.getBoundingClientRect();
        x = rect.left + rect.width / 2;
        y = rect.top + rect.height / 2;
      }
      var endRadius = Math.hypot(
        Math.max(x, window.innerWidth - x),
        Math.max(y, window.innerHeight - y)
      ) * 1.1;

      var overlay = document.createElement('div');
      overlay.className = 'riki-theme-ripple-layer';
      overlay.style.position = 'fixed';
      overlay.style.top = '0';
      overlay.style.left = '0';
      overlay.style.width = '100vw';
      overlay.style.height = '100vh';
      overlay.style.zIndex = '99999';
      overlay.style.pointerEvents = 'none';
      overlay.style.backgroundColor = nextDark ? '#1e1b2e' : '#ffffff';
      overlay.style.opacity = '0.35';
      overlay.style.clipPath = 'circle(0px at ' + x + 'px ' + y + 'px)';
      overlay.style.webkitClipPath = 'circle(0px at ' + x + 'px ' + y + 'px)';
      overlay.style.transition = 'clip-path 0.9s ease, -webkit-clip-path 0.9s ease, opacity 0.9s ease';
      document.body.appendChild(overlay);

      requestAnimationFrame(function () {
        overlay.style.clipPath = 'circle(' + endRadius + 'px at ' + x + 'px ' + y + 'px)';
        overlay.style.webkitClipPath = 'circle(' + endRadius + 'px at ' + x + 'px ' + y + 'px)';
        overlay.style.opacity = '0';
      });

      setTimeout(function () {
        if (overlay.parentNode) overlay.parentNode.removeChild(overlay);
      }, 950);
    } catch (err) {
      // ripple an toàn
    }
  }
  window.toggleThemeWithRipple = toggleThemeWithRipple;
  window.toggleTheme = function() { toggleThemeWithRipple(null); };

  // Khôi phục giao diện từ localStorage
  if (localStorage.getItem('riki_dark_theme') === 'true') {
    document.body.classList.add('riki-dark-theme');
    updateThemeUI(true);
  } else {
    updateThemeUI(false);
  }

  /* ================= 5. DAY STREAK & CALENDAR MODAL ================= */
  var streakModal = document.getElementById('riki-streak-modal');
  var streakClose = document.getElementById('riki-streak-close');
  var weekContainer = document.getElementById('riki-streak-week-days');
  var calDaysContainer = document.getElementById('riki-calendar-days');
  var calTitle = document.getElementById('riki-cal-title');
  var calPrevBtn = document.getElementById('riki-cal-prev');
  var calNextBtn = document.getElementById('riki-cal-next');
  var streakCountElem = document.getElementById('riki-modal-streak-count');
  var streakMsgElem = document.getElementById('riki-streak-msg');

  var vnDays = ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7'];
  var calDate = new Date();
  var calYear = calDate.getFullYear();
  var calMonth = calDate.getMonth() + 1;

  function renderStreakWeek(streakDays, checkedInToday) {
    if (!weekContainer) return;
    weekContainer.innerHTML = '';
    var today = new Date();
    for (var i = 6; i >= 0; i--) {
      var d = new Date();
      d.setDate(today.getDate() - i);
      var dayName = vnDays[d.getDay()];
      var isToday = (i === 0);
      var isDone = isToday ? (checkedInToday !== false) : (i < (streakDays || 1));

      var dayCol = document.createElement('div');
      dayCol.className = 'riki-streak-col' + (isToday ? ' is-today' : '');

      var label = document.createElement('div');
      label.className = 'riki-streak-day-name' + (isToday ? ' is-today-name' : '');
      label.textContent = dayName;

      var flower = document.createElement('div');
      flower.className = 'riki-streak-flower-slot' + (isDone ? ' is-completed' : '');

      if (isDone) {
        flower.innerHTML = '<svg viewBox="0 0 100 100" class="riki-sakura-mini" width="38" height="38"><path d="M50 18 C58 4 74 12 70 28 C86 24 94 40 80 50 C94 60 86 76 70 72 C74 88 58 96 50 82 C42 96 26 88 30 72 C14 76 6 60 20 50 C6 40 14 24 30 28 C26 12 42 4 50 18 Z" fill="#20c2b2"/></svg><span class="riki-check-mark">✓</span>';
      } else {
        flower.innerHTML = '<svg viewBox="0 0 100 100" class="riki-sakura-mini" width="38" height="38"><path d="M50 18 C58 4 74 12 70 28 C86 24 94 40 80 50 C94 60 86 76 70 72 C74 88 58 96 50 82 C42 96 26 88 30 72 C14 76 6 60 20 50 C6 40 14 24 30 28 C26 12 42 4 50 18 Z" fill="#e2e8f0"/></svg>';
      }

      dayCol.appendChild(label);
      dayCol.appendChild(flower);
      weekContainer.appendChild(dayCol);
    }
  }

  function renderMonthCalendar(year, month, checkedDaysSet, todayDay) {
    if (!calDaysContainer || !calTitle) return;
    calTitle.textContent = 'Tháng ' + month + ' / ' + year;
    calDaysContainer.innerHTML = '';

    var firstDay = new Date(year, month - 1, 1).getDay();
    var daysInMonth = new Date(year, month, 0).getDate();

    for (var b = 0; b < firstDay; b++) {
      var emptyCell = document.createElement('div');
      emptyCell.className = 'riki-cal-day is-blank';
      calDaysContainer.appendChild(emptyCell);
    }

    for (var day = 1; day <= daysInMonth; day++) {
      var dayCell = document.createElement('div');
      var isChecked = checkedDaysSet && checkedDaysSet.has(day);
      var isToday = (todayDay === day);

      dayCell.className = 'riki-cal-day' +
        (isChecked ? ' is-checked' : '') +
        (isToday ? ' is-today' : '');

      dayCell.textContent = day;
      if (isChecked) {
        dayCell.setAttribute('title', 'Đã học ngày ' + day + '/' + month);
      } else if (isToday) {
        dayCell.setAttribute('title', 'Hôm nay (' + day + '/' + month + ')');
      }

      calDaysContainer.appendChild(dayCell);
    }
  }

  function fetchCalendarData(year, month) {
    var ctx = streakModal ? (streakModal.getAttribute('data-ctx') || '') : '';
    var url = ctx + '/api/streak-calendar?year=' + year + '&month=' + month;

    fetch(url, { headers: { 'Accept': 'application/json' } })
      .then(function (res) {
        if (!res.ok) throw new Error('HTTP ' + res.status);
        return res.json();
      })
      .then(function (data) {
        if (!data || !data.ok) return;

        if (streakCountElem && data.streakDays !== undefined) {
          streakCountElem.textContent = data.streakDays > 0 ? data.streakDays : 1;
        }

        renderStreakWeek(data.streakDays, data.checkedInToday);

        var checkedSet = new Set(data.checkedDays || []);
        renderMonthCalendar(data.year, data.month, checkedSet, data.todayDay);

        var multiElem = document.getElementById('riki-streak-multiplier-text');
        var sDays = data.streakDays !== undefined ? data.streakDays : 1;
        var mult = (sDays >= 3) ? 'x3' : 'x2';
        if (multiElem) {
          multiElem.textContent = '🔥 Ưu đãi hôm nay: Nhân ' + mult + ' xu khi học bài!';
        }
        if (streakMsgElem) {
          streakMsgElem.innerHTML = 'Chúc mừng! Bạn đã duy trì Day Streak thành công!<br><span style="color:#0f766e;font-weight:800;display:inline-block;margin-top:6px;">🎉 Nhận ưu đãi nhân ' + mult + ' số xu khi hoàn thành bài học hôm nay!</span>';
        }
      })
      .catch(function () {
        var today = new Date();
        var todayDay = (today.getFullYear() === year && today.getMonth() + 1 === month) ? today.getDate() : -1;
        var fallbackSet = new Set();
        if (todayDay > 0) fallbackSet.add(todayDay);
        renderStreakWeek(1, true);
        renderMonthCalendar(year, month, fallbackSet, todayDay);
      });
  }

  function openStreakModal() {
    if (!streakModal) streakModal = document.getElementById('riki-streak-modal');
    if (!streakModal) return;
    var now = new Date();
    calYear = now.getFullYear();
    calMonth = now.getMonth() + 1;
    fetchCalendarData(calYear, calMonth);

    streakModal.style.display = 'flex';
    streakModal.classList.add('is-active');
    streakModal.setAttribute('aria-hidden', 'false');
  }
  window.openStreakModal = openStreakModal;

  function closeStreakModal() {
    if (!streakModal) streakModal = document.getElementById('riki-streak-modal');
    if (!streakModal) return;
    streakModal.style.display = 'none';
    streakModal.classList.remove('is-active');
    streakModal.setAttribute('aria-hidden', 'true');
  }
  window.closeStreakModal = closeStreakModal;

  function initInteractiveListeners() {
    initNotificationState();
    // Gắn sự kiện chuông thông báo & Theme toggle trực tiếp
    var bell = document.getElementById('riki-notif-bell');
    if (bell) {
      bell.addEventListener('click', toggleNotifDropdown);
    }
    var accountToggle = document.getElementById('riki-account-menu-toggle');
    var accountMenu = document.getElementById('riki-account-menu');
    if (accountToggle && accountMenu) {
      accountToggle.addEventListener('click', function (e) {
        e.stopPropagation();
        var open = accountMenu.hidden;
        accountMenu.hidden = !open;
        accountToggle.setAttribute('aria-expanded', open ? 'true' : 'false');
      });
      document.addEventListener('click', function (e) {
        if (!accountMenu.contains(e.target) && !accountToggle.contains(e.target)) {
          accountMenu.hidden = true;
          accountToggle.setAttribute('aria-expanded', 'false');
        }
      });
    }
    document.querySelectorAll('.riki-notif-item').forEach(function (item) {
      item.setAttribute('role', 'button');
      item.setAttribute('tabindex', '0');
      function readItem() {
        item.classList.remove('is-unread');
        item.style.opacity = '0.7';
        var remaining = document.querySelectorAll('.riki-notif-item.is-unread').length;
        var badge = document.getElementById('riki-notif-count');
        if (badge) {
          badge.textContent = remaining;
          badge.style.display = remaining ? '' : 'none';
        }
        if (!remaining) {
          try { localStorage.setItem('riki_notifs_read', 'true'); } catch (err) { /* storage can be disabled */ }
        }
      }
      item.addEventListener('click', readItem);
      item.addEventListener('keydown', function (e) {
        if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); readItem(); }
      });
    });
    var themeToggle = document.getElementById('riki-theme-toggle');
    if (themeToggle) {
      themeToggle.addEventListener('click', toggleThemeWithRipple);
    }

    if (calPrevBtn) {
      calPrevBtn.addEventListener('click', function () {
        calMonth--;
        if (calMonth < 1) { calMonth = 12; calYear--; }
        fetchCalendarData(calYear, calMonth);
      });
    }

    if (calNextBtn) {
      calNextBtn.addEventListener('click', function () {
        calMonth++;
        if (calMonth > 12) { calMonth = 1; calYear++; }
        fetchCalendarData(calYear, calMonth);
      });
    }

    var streakTriggers = document.querySelectorAll('#jl-streak-pill, .jl-chip-streak, .jl-dashboard-stat-streak, .coin-streak');
    streakTriggers.forEach(function (trigger) {
      trigger.style.cursor = 'pointer';
      trigger.setAttribute('title', 'Bấm để xem Lịch chi tiết Day Streak');
      trigger.addEventListener('click', openStreakModal);
      trigger.addEventListener('keydown', function (e) {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          openStreakModal();
        }
      });
    });

    if (streakClose) {
      streakClose.addEventListener('click', closeStreakModal);
    }

    if (streakModal) {
      streakModal.addEventListener('click', function (e) {
        if (e.target === streakModal) {
          closeStreakModal();
        }
      });
    }

    /* Auto-dismiss flash alerts */
    var flashes = document.querySelectorAll('.jl-flash');
    flashes.forEach(function (flash) {
      setTimeout(function () {
        flash.style.opacity = '0';
        flash.style.transition = 'opacity 0.4s ease';
        setTimeout(function () {
          if (flash.parentNode) flash.parentNode.removeChild(flash);
        }, 400);
      }, 5000);
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initInteractiveListeners);
  } else {
    initInteractiveListeners();
  }

  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') {
      closeStreakModal();
      var rewardModal = document.getElementById('riki-reward-modal');
      if (rewardModal) {
        rewardModal.style.display = 'none';
        rewardModal.classList.remove('is-active');
      }
      var notifPanel = document.getElementById('riki-notif-panel');
      if (notifPanel) {
        notifPanel.style.display = 'none';
        notifPanel.classList.remove('is-open');
      }
    }
  });

})();
