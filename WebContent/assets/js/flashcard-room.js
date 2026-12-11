(function () {
  'use strict';
  var form = document.getElementById('flashcard-game-form');
  if (!form) return;

  var gameValue = document.getElementById('selected-game');
  var countValue = document.getElementById('selected-count');
  var totalLabel = document.getElementById('sumTitle');
  var summary = document.getElementById('sumSub');
  var error = document.getElementById('game-form-error');
  var minText = document.getElementById('minTxt');
  var hint = document.getElementById('hint');
  var submit = document.getElementById('go');
  var selected = new Set();
  var game = '';
  var tab = 'folders';
  var minimum = 5;

  function deckData(id) {
    return form.querySelector('[data-deck-data="' + id + '"]');
  }

  function totalWords() {
    var total = 0;
    selected.forEach(function (id) {
      var data = deckData(id);
      total += data ? (parseInt(data.dataset.words, 10) || 0) : 0;
    });
    return total;
  }

  function syncCards() {
    form.querySelectorAll('.deck[data-deck-id]').forEach(function (card) {
      var on = selected.has(card.dataset.deckId);
      card.classList.toggle('on', on);
      card.setAttribute('aria-pressed', String(on));
    });
    form.querySelectorAll('[data-deck-submit]').forEach(function (input) {
      input.disabled = !selected.has(input.dataset.deckSubmit);
    });
    form.querySelectorAll('.folder[data-folder-id]').forEach(function (folder) {
      var cards = Array.prototype.filter.call(form.querySelectorAll('[data-deck-data]'), function (data) {
        return data.dataset.folder === folder.dataset.folderId && (parseInt(data.dataset.words, 10) || 0) > 0;
      });
      var on = cards.length > 0 && cards.every(function (data) { return selected.has(data.dataset.deckData); });
      folder.classList.toggle('on', on);
      folder.setAttribute('aria-pressed', String(on));
    });
  }

  function renderSummary() {
    var count = selected.size;
    var words = totalWords();
    var gameCard = game ? form.querySelector('.gcard[data-id="' + game + '"]') : null;
    var gameName = gameCard ? gameCard.querySelector('.txt b').textContent : '';
    submit.disabled = !game || count === 0 || words < 5;

    if (!game && !count) {
      totalLabel.textContent = 'Chưa chọn gì';
      summary.textContent = 'Chọn một trò chơi và ít nhất một bộ từ để bắt đầu.';
    } else if (!game) {
      totalLabel.textContent = count + ' bộ từ · ' + words + ' từ';
      summary.textContent = 'Còn thiếu: chọn một trò chơi.';
    } else if (!count) {
      totalLabel.textContent = gameName;
      summary.textContent = 'Còn thiếu: chọn ít nhất một bộ từ.';
    } else {
      totalLabel.textContent = gameName + ' · ' + count + ' bộ từ';
      summary.textContent = words >= 5 ? 'Có ' + words + ' từ để chơi.' : 'Cần ít nhất 5 từ để chơi.';
    }

    hint.textContent = count && words < minimum
      ? 'Các bộ đã chọn chỉ có ' + words + ' từ, ít hơn ' + minimum + ' từ. Hệ thống sẽ dùng toàn bộ ' + words + ' từ.'
      : 'Nếu các bộ đã chọn có ít từ hơn lựa chọn, hệ thống sẽ dùng toàn bộ từ có sẵn.';
  }

  form.querySelectorAll('.gcard').forEach(function (card) {
    card.addEventListener('click', function () {
      game = card.dataset.id;
      gameValue.value = game;
      form.querySelectorAll('.gcard').forEach(function (item) {
        var active = item === card;
        item.classList.toggle('on', active);
        item.setAttribute('aria-checked', String(active));
      });
      error.textContent = '';
      renderSummary();
    });
  });

  form.querySelectorAll('#tabs .tab').forEach(function (button) {
    button.addEventListener('click', function () {
      tab = button.dataset.t;
      form.querySelectorAll('#tabs .tab').forEach(function (item) {
        var active = item === button;
        item.classList.toggle('on', active);
        item.setAttribute('aria-selected', String(active));
      });
      form.querySelectorAll('.room-pane').forEach(function (pane) {
        pane.hidden = pane.id !== 'pane-' + tab;
      });
      error.textContent = '';
    });
  });

  form.addEventListener('click', function (event) {
    var deck = event.target.closest('.deck[data-deck-id]');
    if (deck && deck.getAttribute('aria-disabled') !== 'true') {
      var id = deck.dataset.deckId;
      if (selected.has(id)) selected.delete(id); else selected.add(id);
      syncCards();
      renderSummary();
      error.textContent = '';
      return;
    }
    var folder = event.target.closest('.folder[data-folder-id]');
    if (folder && folder.getAttribute('aria-disabled') !== 'true') {
      var members = Array.prototype.filter.call(form.querySelectorAll('[data-deck-data]'), function (data) {
        return data.dataset.folder === folder.dataset.folderId && (parseInt(data.dataset.words, 10) || 0) > 0;
      });
      if (!members.length) return;
      var allSelected = members.length > 0 && members.every(function (data) { return selected.has(data.dataset.deckData); });
      members.forEach(function (data) {
        if (allSelected) selected.delete(data.dataset.deckData); else selected.add(data.dataset.deckData);
      });
      syncCards();
      renderSummary();
      error.textContent = '';
    }
  });

  form.querySelectorAll('.chipn').forEach(function (button) {
    button.addEventListener('click', function () {
      minimum = parseInt(button.dataset.n, 10) || 5;
      countValue.value = String(minimum);
      minText.textContent = String(minimum);
      form.querySelectorAll('.chipn').forEach(function (item) {
        var active = item === button;
        item.classList.toggle('on', active);
        item.setAttribute('aria-checked', String(active));
      });
      renderSummary();
    });
  });

  form.addEventListener('submit', function (event) {
    var words = totalWords();
    if (!game) {
      event.preventDefault(); error.textContent = 'Chọn một trò chơi trước nhé.'; return;
    }
    if (!selected.size) {
      event.preventDefault(); error.textContent = 'Chọn ít nhất một bộ từ để chơi.'; return;
    }
    if (words < 5) {
      event.preventDefault(); error.textContent = 'Các bộ đã chọn cần có ít nhất 5 từ. Hãy chọn thêm bộ từ.'; return;
    }
    error.textContent = '';
  });

  syncCards();
  renderSummary();
})();
