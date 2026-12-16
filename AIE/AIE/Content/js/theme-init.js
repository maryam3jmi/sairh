// The saved Light theme, applied before the first paint (same key as the app: "sairh.theme"). Also wires the header switch.
try { if (localStorage.getItem("sairh.theme") === "light") document.documentElement.setAttribute("data-theme", "light"); } catch (e) {}
document.addEventListener("DOMContentLoaded", function () {
  var root = document.documentElement;
  var btns = document.querySelectorAll(".sx-theme-sw button");
  function paint() {
    var light = root.getAttribute("data-theme") === "light";
    for (var i = 0; i < btns.length; i++) btns[i].setAttribute("aria-pressed", String((btns[i].getAttribute("data-mode") === "light") === light));
    var m = document.querySelector('meta[name="theme-color"]');
    if (m) m.setAttribute("content", light ? "#f4f8fd" : "#040816");
  }
  for (var i = 0; i < btns.length; i++) btns[i].addEventListener("click", function () {
    var light = this.getAttribute("data-mode") === "light";
    if (light) root.setAttribute("data-theme", "light"); else root.removeAttribute("data-theme");
    try { localStorage.setItem("sairh.theme", light ? "light" : "dark"); } catch (e) {}
    paint();
  });
  paint();
});
