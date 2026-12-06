function openCalc(activity) {
  document.querySelectorAll(".tabcontent").forEach((tab) => {
    tab.hidden = tab.id !== activity;
  });
  document.querySelectorAll(".tablinks").forEach((button) => {
    button.classList.toggle("active", button.dataset.tab === activity);
  });
}

document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll(".tablinks").forEach((button) => {
    button.addEventListener("click", () => openCalc(button.dataset.tab));
  });
});
