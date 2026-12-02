# UI/UX Redesign - Checklist

- [x] Inspect key layouts and pages
  - [x] `resources/views/layouts/app.blade.php`
  - [x] `resources/views/dashboard.blade.php`
  - [x] `resources/views/transaksi/index.blade.php`
  - [x] `resources/views/transaksi/create.blade.php`
  - [x] `resources/views/pengambilan/index.blade.php`
  - [x] `resources/views/pelanggan/index.blade.php`
  - [x] `resources/views/auth/login.blade.php`
- [x] Add global horizontal overflow prevention
  - [x] `html, body { overflow-x: hidden; }`
- [x] Fix mobile/tablet padding that could cause overflow
  - [x] Adjust `.aw-main` and `.aw-topbar` padding in `@media (max-width: 991px)`
- [x] Improve responsive table behavior
  - [x] Ensure `.aw-table-wrap` allows only horizontal scroll inside wrapper
  - [x] Ensure `.table { width: 100%; }`
- [ ] Add/validate modal sizing responsiveness (if modals exist in project views)
- [ ] Run manual visual QA on breakpoints (320/360/375/390/414/480/576, tablet, laptop, desktop)
  - [ ] Verify: no horizontal scroll
  - [ ] Verify: sidebar offcanvas behavior
  - [ ] Verify: navbar/topbar doesn’t collide
  - [ ] Verify: cards/forms fit within viewport

