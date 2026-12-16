/* SAIRH home hero: moves the scanner bar and lights the findings near it.
   The bar follows the mouse or finger; when nobody is pointing it sweeps by itself.
   Stops when the hero is off screen or the tab is hidden. Reduced Motion: the bar rests and every finding stays lit. */
(function () {
  var hero = document.getElementById("sxHero");
  if (!hero) return;
  var rtl = document.documentElement.getAttribute("dir") === "rtl";
  var finds = [].slice.call(hero.querySelectorAll("[data-find]"));
  var reduce = window.matchMedia && matchMedia("(prefers-reduced-motion: reduce)").matches;
  var W = 0, boxes = [], x = 0, target = 0, last = 0, pointer = false, idleAt = 0, raf = 0, visible = true;

  function measure() {
    var h = hero.getBoundingClientRect();
    W = h.width;
    boxes = finds.map(function (el) {
      var r = el.getBoundingClientRect();
      var left = rtl ? h.right - r.right : r.left - h.left; // distance from the side the bar starts at
      return { el: el, a: left, b: left + r.width };
    });
    if (reduce) x = W * .55; // at rest, the bar sits mid-page
  }
  function paint() {
    hero.style.setProperty("--bx", x.toFixed(1) + "px");
    for (var i = 0; i < boxes.length; i++) {
      var b = boxes[i], d = x < b.a ? b.a - x : x > b.b + 280 ? x - b.b - 280 : 0; // lit while the bar and its trail cover the box
      var p = Math.max(0, 1 - d / 220);
      b.el.style.setProperty("--p", p.toFixed(2));
    }
  }
  function frame(t) {
    raf = 0;
    if (!visible || document.hidden) return;
    var idle = !pointer && t - idleAt > 1200;
    if (idle) { var k = (t % 11000) / 11000; target = (k < .5 ? k * 2 : 2 - k * 2) * (W + 280) - 140; } // slow sweep there and back
    x += (target - x) * (idle ? .06 : .18);
    paint();
    raf = requestAnimationFrame(frame);
  }
  function start() { if (!raf && !reduce) raf = requestAnimationFrame(frame); }
  function aim(clientX) {
    var h = hero.getBoundingClientRect();
    target = rtl ? h.right - clientX : clientX - h.left;
    pointer = true; idleAt = performance.now(); start();
  }
  hero.addEventListener("pointermove", function (e) { aim(e.clientX); }, { passive: true });
  hero.addEventListener("pointerdown", function (e) { aim(e.clientX); }, { passive: true });
  hero.addEventListener("pointerleave", function () { pointer = false; idleAt = performance.now(); }, { passive: true });
  hero.addEventListener("pointercancel", function () { pointer = false; idleAt = performance.now(); }, { passive: true });
  if ("IntersectionObserver" in window) new IntersectionObserver(function (en) { visible = en[0].isIntersecting; if (visible) start(); }).observe(hero);
  document.addEventListener("visibilitychange", function () { if (!document.hidden) start(); });
  var rz; window.addEventListener("resize", function () { clearTimeout(rz); rz = setTimeout(settle, 120); });

  function settle() { measure(); if (reduce) { for (var i = 0; i < finds.length; i++) finds[i].style.setProperty("--p", "1"); hero.style.setProperty("--bx", x.toFixed(1) + "px"); } else paint(); }
  settle();
  if (!reduce) { x = target = W * .1; idleAt = performance.now(); start(); }
  window.addEventListener("load", settle);
  if (document.fonts && document.fonts.ready) document.fonts.ready.then(settle);
})();
