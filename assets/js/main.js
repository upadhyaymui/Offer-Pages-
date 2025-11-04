$(document).ready(function () {
  $("#copyBtn").on("click", function () {
    var code = $("#offerCode").text();
    var $btn = $(this);
    var $btnText = $btn.find(".btn-text");

    function showCopySuccess() {
      var $msg = $("#copyMsg");
      $msg.removeClass("d-none").text("Code copied!");
      $btn.prop("disabled", true);
      $btnText.text("Copied");
      $btn.css("background-color", "#6c757d");
      setTimeout(function () {
        $msg.addClass("d-none");
      }, 5000);
    }

    if (navigator.clipboard && window.isSecureContext) {
      navigator.clipboard.writeText(code).then(showCopySuccess);
    } else {
      // Fallback using textarea
      var $temp = $("<textarea>").val(code).appendTo("body").select();
      document.execCommand("copy");
      $temp.remove();
      showCopySuccess();
    }
  });

  /* =======================
       1. Banner Carousel
  ======================= */
  $(".banner-carousel").owlCarousel({
    items: 1,
    autoplay: true,
    loop: true,
    nav: true,
    dots: true,
    autoplayTimeout: 5000,
    smartSpeed: 1200,
    animateOut: "fadeOut",
    animateIn: "fadeIn",
    mouseDrag: true,
    touchDrag: true,
  });

  /* =======================
       2. Offers Carousel
  ======================= */
  $(".SOTC_Container .offers-carousel").owlCarousel({
    loop: false,
    margin: 24,
    nav: true,
    dots: false,
    autoplay: false,
    smartSpeed: 800,
    animateOut: "fadeOut",
    animateIn: "fadeIn",
    mouseDrag: true,
    touchDrag: true,
    navText: [
      '<i class="fas fa-chevron-left"></i>',
      '<i class="fas fa-chevron-right"></i>',
    ],
    responsive: {
      0: { items: 1, margin: 16, nav: false },
      576: { items: 2 },
      768: { items: 3 },
      1200: { items: 4 },
    },
  });
});

/* =======================
     3. FAQ Read More Toggle
======================= */
const toggleBtn = document.getElementById("toggleMore");
const moreFaq = document.getElementById("moreFaq");

if (toggleBtn && moreFaq) {
  toggleBtn.addEventListener("click", () => {
    const isHidden =
      moreFaq.style.display === "none" || moreFaq.style.display === "";
    moreFaq.style.display = isHidden ? "block" : "none";
    toggleBtn.querySelector("span").textContent = isHidden
      ? "Read Less"
      : "Read More";
    toggleBtn.classList.toggle("active", isHidden);
  });
}

/* =======================
     4. Inline Read More Toggle
======================= */
window.toggleText = function (element) {
  const moreText = element.previousElementSibling;
  const isHidden =
    moreText.style.display === "none" || moreText.style.display === "";
  moreText.style.display = isHidden ? "inline" : "none";
  element.textContent = isHidden ? "Read Less" : "Read More";
};

/* =======================
     5. Offers Filter Logic
======================= */
(function () {
  const filterButtons = document.querySelectorAll(".filter-pills .nav-link");
  const cards = document.querySelectorAll("#offersGrid > [data-category]");
  const noOffers = document.getElementById("noOffers");

  function setActive(button) {
    filterButtons.forEach((b) => b.classList.remove("active"));
    button.classList.add("active");
  }

  function filter(category) {
    let found = 0;
    cards.forEach((col) => {
      const cat = col.getAttribute("data-category");
      if (category === "all" || cat === category) {
        col.classList.remove("d-none");
        found++;
      } else {
        col.classList.add("d-none");
      }
    });
    if (noOffers) noOffers.classList.toggle("d-none", found !== 0);
  }

  // Initial State
  filter("all");

  filterButtons.forEach((btn) => {
    btn.addEventListener("click", function () {
      const cat = this.getAttribute("data-filter");
      setActive(this);
      filter(cat);
    });
  });
})();
