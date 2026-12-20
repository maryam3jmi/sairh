/* SAIRH Program page: the two day panels are built from Content/data/agenda.json, the same file the Home hub reads.
   Times are the data's (Riyadh). A session link from the Hub (Ceremony#s12) opens its day and scrolls to it. */
(function () {
  'use strict';
  var root = document.getElementById('program-schedule');
  if (!root || !window.fetch) return;
  var ar = document.documentElement.getAttribute('dir') === 'rtl' || /^ar/i.test(document.documentElement.lang || '');
  var L = ar ? 'ar' : 'en';
  var T = {
    hall: ar ? 'القاعة' : 'Hall', track: ar ? 'المسار' : 'Track', main: ar ? 'القاعة الرئيسية' : 'Main hall',
    tbd: ar ? 'سيُعلن عن مواعيد الجلسات لاحقًا.' : 'Talk times will be announced.',
    day: ar ? ['اليوم الأول', 'اليوم الثاني'] : ['Day 1', 'Day 2'],
    months: ar ? 'مارس' : 'March', failed: ar ? 'تعذّر تحميل البرنامج. حدّث الصفحة وحاول مرة أخرى.' : 'The program could not be loaded. Refresh the page and try again.'
  };
  var ICON = { registration: 'person-badge', tracks: 'grid-3x3-gap', break: 'cup-hot', networking: 'people', tour: 'compass', ceremony: 'trophy', closing: 'trophy', showcase: 'display' };
  function el(tag, cls, txt) { var e = document.createElement(tag); if (cls) e.className = cls; if (txt != null) e.textContent = txt; return e; }
  function icon(name) { var i = el('i', 'bi bi-' + name + ' mr-2 text-info'); i.setAttribute('aria-hidden', 'true'); return i; }
  function item(cls, id, start, end, title, sub, badgeCls, badge, ic) {
    var row = el('div', 'session-item ' + cls); if (id) row.id = id;
    var t = el('div', 'session-time-col'); var ti = el('i', 'bi bi-clock'); ti.setAttribute('aria-hidden', 'true'); t.appendChild(ti); var tt = el('bdi', '', ' ' + start + '–' + end); tt.setAttribute('dir', 'ltr'); t.appendChild(tt);
    var m = el('div', 'session-main-col'); var h = el('h3', 'session-title-text'); h.appendChild(icon(ic)); h.appendChild(document.createTextNode(title)); m.appendChild(h);
    if (sub) { var s = el('p', 'session-sub', sub); s.style.cssText = 'margin:4px 0 0;font-size:.875rem;opacity:.8'; m.appendChild(s); }
    var b = el('div', 'session-track-col'); b.appendChild(el('span', 'track-badge ' + badgeCls, badge));
    row.appendChild(t); row.appendChild(m); row.appendChild(b); return row;
  }
  function build(data) {
    data.days.forEach(function (d, di) {
      var panel = document.getElementById('day' + d.day + '-panel'); if (!panel) return;
      panel.textContent = '';
      var sess = data.sessions.filter(function (s) { return s.day === d.day; });
      var entries = d.blocks.filter(function (b) { return b.kind !== 'tracks'; }).map(function (b) { return { start: b.start, end: b.end, order: 0, block: b }; })
        .concat(sess.map(function (s) { return { start: s.start, end: s.end, order: s.hall, s: s }; }));
      entries.sort(function (a, b) { return a.start < b.start ? -1 : a.start > b.start ? 1 : a.order - b.order; });
      var hasTracks = d.blocks.some(function (b) { return b.kind === 'tracks'; });
      entries.forEach(function (e) {
        if (e.s) {
          var s = e.s, sub = s.speaker.name[L] + (s.role && s.role[L] ? ' · ' + s.role[L] : '') + ' · ' + T.hall + ' ' + s.hall + 'ABC'.charAt(s.hall - 1);
          panel.appendChild(item('track-' + s.track.toLowerCase(), 's' + s.id.replace(/^s/, ''), e.start, e.end, s.title[L], sub, 'track-' + s.track.toLowerCase() + '-badge', T.track + ' ' + (ar ? { A: 'أ', B: 'ب', C: 'ج' }[s.track] : s.track), 'mic-fill'));
        } else {
          var b = e.block; panel.appendChild(item('track-main', null, e.start, e.end, b.title[L], '', 'track-main-badge', T.main, ICON[b.kind] || 'clock'));
        }
      });
      if (hasTracks && !sess.length) {
        var tb = d.blocks.filter(function (b) { return b.kind === 'tracks'; });
        tb.forEach(function (b) { var r = item('track-main', null, b.start, b.end, b.title[L], T.tbd, 'track-main-badge', T.main, ICON.tracks); panel.insertBefore(r, null); });
        var rows = [].slice.call(panel.children); rows.sort(function (a, b) { return a.querySelector('.session-time-col').textContent.trim() < b.querySelector('.session-time-col').textContent.trim() ? -1 : 1; });
        rows.forEach(function (r) { panel.appendChild(r); });
      }
    });
    [].slice.call(root.querySelectorAll('.agenda-day-btn')).forEach(function (btn, i) {
      var d = data.days[i]; if (!d) return;
      var d2 = d.date.slice(8).replace(/^0/, '');
      var ic = btn.querySelector('i'); btn.textContent = ''; if (ic) btn.appendChild(ic);
      btn.appendChild(document.createTextNode(' ' + T.day[i] + ' (' + d2 + ' ' + T.months + ') – ' + d.name[L]));
    });
    var m = /^#s(\d+)$/.exec(location.hash);
    if (m) {
      var target = document.getElementById('s' + m[1]);
      if (target) {
        var dayPanel = target.closest('.day-panel'); var btns = root.querySelectorAll('.agenda-day-btn');
        if (dayPanel && !dayPanel.classList.contains('active') && btns.length) btns[dayPanel.id === 'day2-panel' ? 1 : 0].click();
        if (window.filterTrack) window.filterTrack('all', root.querySelector('.track-filter-pill'));
        setTimeout(function () { target.scrollIntoView({ block: 'center', behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' }); target.style.outline = '2px solid #38bdf8'; target.style.outlineOffset = '2px'; }, 80);
      }
    }
  }
  fetch(root.getAttribute('data-src')).then(function (r) { if (!r.ok) throw 0; return r.json(); }).then(build).catch(function () {
    var p = document.getElementById('day1-panel'); if (p) { p.textContent = ''; p.appendChild(el('p', '', T.failed)); }
  });
})();
