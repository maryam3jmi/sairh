/**
 * SAIRH - live countdown in the home hero to 28 March 2027 09:00 AM AST.
 * (The 3-slide carousel that used to live here was replaced by the glass hero: Content/js/hero-glass.js.)
 */
(function () {
    'use strict';

    // Target Date: 28 March 2027 09:00:00 AST (UTC+3 => 06:00:00 UTC)
    var SUMMIT_TARGET_UTC = Date.UTC(2027, 2, 28, 6, 0, 0);

    function pad(n) { return n < 10 ? '0' + n : String(n); }

    function init() {
        var d = document.querySelector('.hero-countdown-days');
        var h = document.querySelector('.hero-countdown-hours');
        var m = document.querySelector('.hero-countdown-minutes');
        var s = document.querySelector('.hero-countdown-seconds');
        if (!d || !h || !m || !s) { return; }

        var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        function put(el, v) {
            if (el.textContent === v) { return; }
            el.textContent = v;
            if (!reduce && el.classList.contains('gl-n')) {
                el.classList.remove('swap'); void el.offsetWidth; el.classList.add('swap');
            }
        }

        var tiles = document.querySelector('.gl-tiles'), note = document.querySelector('.gl-liveNote'), cap = document.querySelector('.gl-clockCap');
        function tick() {
            var left = Math.max(0, SUMMIT_TARGET_UTC - Date.now());
            if (note && tiles) { var live = left === 0; note.hidden = !live; tiles.hidden = live; if (cap) { cap.hidden = live; } }
            put(d, pad(Math.floor(left / 86400000)));
            put(h, pad(Math.floor(left % 86400000 / 3600000)));
            put(m, pad(Math.floor(left % 3600000 / 60000)));
            put(s, pad(Math.floor(left % 60000 / 1000)));
        }

        tick();
        setInterval(tick, 1000);
    }

    if (document.readyState === 'loading') { document.addEventListener('DOMContentLoaded', init); } else { init(); }
})();
