const carousel = document.querySelector("[data-carousel]");
const prevButton = document.querySelector("[data-carousel-prev]");
const nextButton = document.querySelector("[data-carousel-next]");

function moveCarousel(direction) {
  if (!carousel) return;
  const distance = Math.min(carousel.clientWidth * 0.88, 920);
  carousel.scrollBy({ left: direction * distance, behavior: "smooth" });
}

prevButton?.addEventListener("click", () => moveCarousel(-1));
nextButton?.addEventListener("click", () => moveCarousel(1));
