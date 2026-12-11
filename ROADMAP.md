# ROADMAP.md — Project Task Tracker

Track progress with checkboxes: `- [ ]` = pending, `- [x]` = done.

---

## Phase 0: Foundation Setup ✅ COMPLETED

- [x] Verify system tools (git, node, npm, npx, curl, tar, PowerShell)
- [x] Create `.runtime/` portable directory
- [x] Download & install PHP 8.3.37 (ZTS x64) to `.runtime/php/`
- [x] Configure `php.ini` with required extensions
- [x] Download & install Composer 2.11.4 to `.runtime/composer.phar`
- [x] Add `.runtime/` to session PATH
- [x] Install Laravel 13.x via Composer (temp dir → root move)
- [x] Verify `php artisan --version` works
- [x] Run `npm install`
- [x] Install Laravel Boost (dev) & run `boost:install`
- [x] Configure Context7 MCP (setup done, auth pending)
- [x] Install Impeccable skill
- [x] Initialize Git repository
- [x] Update `.gitignore` (exclude `.runtime/`, `.env`, credentials, OS/editor files)
- [x] Configure remote origin: `https://github.com/jltaboada/probando-laravel`
- [x] Initial commit: `chore: initial Laravel setup with portable runtime, Boost, Context7 and Impeccable`
- [x] Push to GitHub
- [x] Create `README.md` (project overview, portable runtime usage)
- [x] Create `AGENTS.md` (technical guide for AI agents)
- [x] Create `ROADMAP.md` (this file)
- [x] Create `CHANGELOG.md` (Keep a Changelog format)
- [x] Commit documentation

---

## Phase 1: Functional Definition (NEXT — INTERVIEW REQUIRED)

**⚠️ MANDATORY PAUSE — Interview with user before proceeding**

- [ ] Interview: Type of web (business, personal, tool, etc.)
- [ ] Interview: Business/project details (name, activity, audience, value prop, contact, key content)
- [ ] Interview: Required sections, pages, features (auth, DB, forms, admin panel, etc.)
- [ ] Interview: Deployment target (Laravel Cloud, VPS, shared hosting, etc.)
- [ ] Document functional requirements in `ROADMAP.md` or `SPEC.md`

---

## Phase 2: Backend Implementation (Post-Interview)

### Authentication & Authorization
- [ ] Configure authentication (Laravel Breeze / Jetstream / custom)
- [ ] User roles/permissions (if needed)
- [ ] Email verification
- [ ] Password reset

### Database Design
- [ ] Design migrations for core entities
- [ ] Create models with relationships
- [ ] Create factories & seeders
- [ ] Run migrations & seed

### Core Features (TBD based on interview)
- [ ] Feature 1: _______________
- [ ] Feature 2: _______________
- [ ] Feature 3: _______________
- [ ] API Resources (if API needed)
- [ ] Form Requests validation
- [ ] Policies for authorization

### Admin Panel (if needed)
- [ ] Filament / Laravel Admin / custom
- [ ] Resource management
- [ ] Dashboard metrics

---

## Phase 3: Frontend Implementation

### Layout & Components
- [ ] Main layout (header, footer, navigation)
- [ ] Responsive design (mobile-first)
- [ ] Reusable Blade components
- [ ] Tailwind CSS design system (colors, spacing, typography)

### Pages (TBD based on interview)
- [ ] Home / Landing page
- [ ] Page 2: _______________
- [ ] Page 3: _______________
- [ ] Auth pages (login, register, password reset)
- [ ] User dashboard / profile
- [ ] Error pages (404, 500)

### Interactivity
- [ ] Alpine.js / Vue / Livewire (choose one)
- [ ] Form handling & validation UI
- [ ] Toast notifications
- [ ] Modals / drawers

---

## Phase 4: Testing & Quality

- [ ] Feature tests for critical paths
- [ ] Unit tests for services/helpers
- [ ] Browser tests (Laravel Dusk / Pest Browser) if needed
- [ ] Run full test suite: `php artisan test`
- [ ] Code style: `vendor/bin/pint --format agent`
- [ ] Static analysis: `phpstan` / `psalm` (if configured)

---

## Phase 5: Deployment Preparation

- [ ] Production `.env` configuration
- [ ] Optimize: `php artisan config:cache && php artisan route:cache && php artisan view:cache`
- [ ] Build assets: `npm run build`
- [ ] Verify deployment target config (Laravel Cloud, Docker, etc.)
- [ ] SSL / HTTPS setup
- [ ] Queue workers configuration
- [ ] Scheduler cron setup
- [ ] Monitoring / logging (Pail, Sentry, etc.)

---

## Phase 6: Launch & Post-Launch

- [ ] Deploy to production
- [ ] Smoke test production
- [ ] Configure backups (DB, files)
- [ ] Set up monitoring alerts
- [ ] Documentation handoff
- [ ] Retrospective / lessons learned

---

## Backlog / Ideas

- [ ] _______________
- [ ] _______________
- [ ] _______________

---

## Progress Summary

| Phase | Status | Completion |
|-------|--------|------------|
| 0: Foundation | ✅ Done | 100% |
| 1: Functional Definition | ⏳ Pending Interview | 0% |
| 2: Backend | ⏳ Waiting | 0% |
| 3: Frontend | ⏳ Waiting | 0% |
| 4: Testing | ⏳ Waiting | 0% |
| 5: Deploy Prep | ⏳ Waiting | 0% |
| 6: Launch | ⏳ Waiting | 0% |

---

*Update this file after each completed task. Keep checkboxes current.*