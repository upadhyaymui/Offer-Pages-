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