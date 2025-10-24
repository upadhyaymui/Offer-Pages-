Project cleared. Waiting for step-by-step build instructions.
TASK: Create a brand-new responsive "Offers" page from scratch using Bootstrap 5, Owl Carousel, and Vue.js.
Goal: A production-ready starting point (scaffolding + starter code) that is fully responsive on mobile / tablet / desktop and easy to extend.

REQUIREMENTS
1. Project root structure (create these files & folders):
   /offers-page/
     ├─ index.html
     ├─ assets/
     │   ├─ css/
     │   │   └─ styles.css
     │   ├─ js/
     │   │   └─ main.js
     │   └─ images/
     │       └─ (place sample images: offer1.jpg, offer2.jpg, offer3.jpg, offer4.jpg)
     ├─ README.md

2. Use CDNs for quick setup (Bootstrap 5, Vue 3, jQuery, Owl Carousel 2) so the page runs with a single HTML file.
   - Ensure correct script order (jQuery → Owl Carousel JS → Vue → main.js).
   - Use Bootstrap 5 CSS CDN in head and Owl Carousel CSS before site CSS.

3. Layout & features:
   - Header with page title "Offers" and a short subtitle.
   - Responsive hero / banner area.
   - An Owl Carousel slider for offer cards (desktop: show 3 items; tablet: 2 items; mobile: 1 item).
   - Offer card contains: image, title, 2-line description, price/discount badge, CTA button ("Book Now").
   - Use Vue to store offers array and render cards dynamically with `v-for`.
   - Provide previous/next controls and a "See All" button below the carousel.
   - Carousel pauses on hover, loops, and supports touch swipe.
   - Accessibility: images with alt tags, buttons keyboard-focusable.

4. Responsiveness:
   - Use Bootstrap grid and utility classes.
   - Media breakpoints to ensure card heights align and CTA visible on small screens.
   - Add CSS for card hover effect and responsive text sizes.

5. Developer convenience:
   - Add comments in HTML/CSS/JS for where to replace images & add more offers.
   - README with quick start instructions (open index.html in browser) and optional npm install notes.

6. Deliverable:
   - Create/overwrite files in the `offers-page` folder as specified.
   - Ensure `index.html` opens and runs locally (no build step required).
   - Do not include any external build tool configs.

IMPLEMENTATION DETAILS (Starter code expectations)
- index.html: full HTML scaffold with links to Bootstrap 5 CSS, Owl Carousel CSS, site CSS, jQuery, Owl Carousel JS, Vue 3, and assets/js/main.js.
- assets/css/styles.css: custom styling for cards, responsive tweaks.
- assets/js/main.js: initializes Vue app, contains offers data and method to init Owl Carousel after Vue render.

Please create the folder + files and fill them with functional starter code and sample images placeholder names. Keep code readable and commented so I can continue development.


///

TASK: Remove all existing code in the current project folder and create a clean scaffold ready for new step-by-step instructions.

IMPORTANT: This will permanently delete all files and folders in the current project directory (workspace). Do not run if you need to keep any file.

STEPS:
1. Delete all files and folders recursively in the current workspace root.
2. Create a clean project folder structure:
   /offers-page/
     ├─ assets/
     │   ├─ css/
     │   ├─ js/
     │   └─ images/
     ├─ .gitignore
     ├─ README.md
     └─ KEEP.md

3. Add minimal placeholder files:
   - assets/css/.keep (empty)
   - assets/js/.keep (empty)
   - assets/images/.keep (empty)
   - README.md with a one-line note: "Project cleared. Waiting for step-by-step build instructions."
   - KEEP.md that explains why files were removed and includes the date/time of removal.

4. Initialize git if not present:
   - `git init` (only if .git/ not present)
   - create an initial commit with the scaffold
   - Add a branch named `clean-start` and commit.

5. Output:
   - Print a short summary of what was deleted and confirm the scaffold was created.
   - Print the full file tree of the new scaffold (e.g., `tree -a` or similar).

IMPLEMENTATION NOTES:
- Do not create any application code or additional libraries — only the empty scaffold above.
- Make sure the workspace is readable and writable.
- If any file cannot be deleted due to permissions, report the filename and continue.

///

TASK: Build a responsive parallax banner carousel (like the provided reference image) using Bootstrap 5, Owl Carousel, and Vue.js.

PROJECT CONTEXT:
We are working on the "Offers Page" project inside `/offers-page/`.
Create a new section for the **main banner slider** at the top of the page.

DESIGN & FUNCTIONAL REQUIREMENTS:
1. Build a full-width banner carousel with a parallax effect on scroll and slide change.
2. Scroll arrows (Prev/Next) appear **only on hover** for desktop.
3. Add **dot indicators** at the bottom to show total slides; the active slide should have a filled dot.  
   - Clicking on a dot should navigate to that specific slide.
4. Show a **progress bar** or “total banners available” indicator below dots.
5. Banner **content (H1 text, subtitle, button text/link)** must load dynamically via Vue.js (simulate CMS integration using JSON array).
6. Users can manually control slides using:
   - Navigation arrows (desktop)
   - Swipe gestures (mobile/tablet)
7. When an image for a banner is **missing**, display a **gradient background color** with **centered fallback text** (“Image not available”).
8. The banner must be **fully responsive**:
   - Desktop: full parallax view
   - Tablet: cropped parallax with visible text area
   - Mobile: simplified vertical layout with text overlay
9. Ensure text is always readable (add gradient overlay if needed).
10. Implement **smooth parallax effect** using CSS + JS (background moves slightly slower than foreground content).
11. Include accessibility:
   - Alt text on images
   - Keyboard focus for navigation arrows
   - ARIA roles for carousel & slides
12. Use placeholder content for now:
   - 3 banners with different images (add from `/assets/images/banner1.jpg`, `banner2.jpg`, `banner3.jpg`).
   - Example H1: “Offers unite us all!”, “Up to ₹6,000 off on your favourite bank.”
   - Subtitle: “Extra Reward Points”
   - CTA: “Know More” (button)

TECH STACK:
- Bootstrap 5 (CDN)
- Owl Carousel 2 (CDN)
- Vue.js 3 (CDN)
- jQuery (CDN)
- Custom CSS for parallax & animations in `assets/css/styles.css`
- JS initialization in `assets/js/banner.js`

FILE STRUCTURE (inside /offers-page/):
/assets/css/styles.css
/assets/js/banner.js
/assets/images/banner1.jpg
/assets/images/banner2.jpg
/assets/images/banner3.jpg

IMPLEMENTATION DETAILS:
✅ Use Owl Carousel’s `animateOut`, `animateIn` for slide transitions.
✅ Arrows should fade in/out on hover (`opacity: 0 → 1` with CSS transition).
✅ Progress bar width should animate as the carousel auto-slides.
✅ Use CSS `background-attachment: fixed` for parallax (desktop) and JS fallback for mobile.
✅ When an image is missing, use `.no-img` class with gradient background and centered text.

HTML STRUCTURE (to be placed in index.html):
<section id="mainBanner" class="banner-section" v-cloak>
  <div class="owl-carousel owl-theme" ref="bannerCarousel">
    <div class="banner-item" v-for="(banner, i) in banners" :key="i">
      <div class="banner-bg" :style="getBackgroundStyle(banner.image)">
        <div class="banner-overlay"></div>
        <div class="banner-content container text-white">
          <h1 v-html="banner.title"></h1>
          <p class="lead" v-if="banner.subtitle">{{ banner.subtitle }}</p>
          <button v-if="banner.cta" class="btn btn-light btn-lg mt-3">{{ banner.cta }}</button>
        </div>
      </div>
    </div>
  </div>
</section>

JS (banner.js):
- Initialize Vue with banner data
- Load Owl Carousel after mount
- Manage dots, arrows, progress bar
- Add scroll listener for parallax movement
- Fallback handling for missing images

CSS (styles.css):
- Fullscreen banner
- Parallax movement
- Gradient overlays
- Responsive font sizes and spacing
- Hover animations for arrows

EXPECTED OUTPUT:
✅ Fully functional parallax banner carousel
✅ Responsive on all devices
✅ Arrows visible only on hover
✅ CMS-ready dynamic content
✅ Fallback view when no image
✅ Smooth transitions and beautiful modern design
NEXT STEP: Create all required HTML, CSS, and JS files for this banner section based on the above specification. 
Ensure it integrates seamlessly with the existing `/offers-page/` project structure.
