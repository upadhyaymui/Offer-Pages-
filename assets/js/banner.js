$(document).ready(function() {
  // Owl Carousel init
  $('.banner-carousel .owl-carousel').owlCarousel({
    items: 1,
    loop: true,
    nav: true,
    dots: true,
    animateOut: 'fadeOut',
    animateIn: 'fadeIn',
    autoplay: true,
    autoplayTimeout: 5000,
    autoplayHoverPause: true,
    smartSpeed: 700,
    navText: [
      '<span aria-label="Previous banner" tabindex="0">&#8592;</span>',
      '<span aria-label="Next banner" tabindex="0">&#8594;</span>'
    ]
  });

  // Parallax fallback for mobile (background-attachment: fixed not supported)
  function parallaxScroll() {
    if (window.innerWidth < 992) {
      var scrollY = window.scrollY;
      $('.banner-bg').each(function() {
        $(this).css('background-position', 'center ' + (-scrollY * 0.2) + 'px');
      });
    } else {
      $('.banner-bg').css('background-position', 'center center');
    }
  }
  window.addEventListener('scroll', parallaxScroll, { passive: true });
  parallaxScroll();

  // Accessibility: focus for nav arrows
  $('.banner-carousel .owl-nav button').on('keydown', function(e) {
    if (e.key === 'Enter' || e.key === ' ') {
      $(this).trigger('click');
    }
  });
});
