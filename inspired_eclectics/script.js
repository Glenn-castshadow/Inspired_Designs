const root = document.documentElement;
const themeButtons = Array.from(document.querySelectorAll("[data-theme-target]"));

function setTheme(theme) {
  root.dataset.theme = theme;

  themeButtons.forEach((button) => {
    const active = button.dataset.themeTarget === theme;
    button.classList.toggle("is-active", active);
    button.setAttribute("aria-pressed", String(active));
  });
}

themeButtons.forEach((button) => {
  button.addEventListener("click", () => {
    setTheme(button.dataset.themeTarget);
  });
});

setTheme(root.dataset.theme || "prairie");
