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

## Phase 1: Functional Definition ✅ COMPLETED

**✅ Interview completed — Requirements documented below**

- [x] Interview: Type of web → **Business (Academia de educación)**
- [x] Interview: Business details → **Academia arrobaPi** | Educación | Alumnos ESO/Bachillerato/Universidad/Informática | "Clases individuales y grupos reducidos" | academia@arrobapi.com, 988605547, Progreso 113 - Ourense
- [x] Interview: Required pages → **MVP Core (7 páginas):** 1-Home, 2-Nosotros, 3-Metodología, 4-Servicios/Asignaturas, 7-Contacto/Dónde estamos, 8-Formulario contacto, 15-Legal (Privacidad/Cookies/Aviso)
- [x] Interview: Deployment target → **Hostinger shared hosting** (auto-deploy from GitHub)
- [x] Document functional requirements in `ROADMAP.md` ✓

---

## Phase 2: Backend Implementation (Post-Interview)

### Authentication & Authorization
- [ ] **NOT NEEDED for MVP Core** — No auth required (solo formulario contacto público)

### Database Design
- [ ] Migration: `contact_messages` (id, name, email, phone, subject, message, ip, user_agent, created_at)
- [ ] Model: `ContactMessage` con `$fillable`, casts, scopes
- [ ] Factory & Seeder para testing
- [ ] Run migrations

### Core Features — MVP Core
- [ ] **Contact Form Backend** — Controller, Request validation, Email notification, DB storage, Rate limiting
- [ ] **Email Configuration** — Mailtrap (dev) / SMTP Hostinger (prod), Mailable para notificación admin + auto-reply usuario
- [ ] **SEO Basics** — Sitemap, robots.txt, meta tags dinámicos, Open Graph, Twitter Cards
- [ ] **Analytics** — Google Analytics / Plausible / Umami (configurable via .env)

### Admin Panel (Fase 2+)
- [ ] Filament v3 para gestionar: mensajes de contacto, (futuro: alumnos, matrículas, contenidos)

---

## Phase 3: Frontend Implementation

### Layout & Components
- [ ] Main layout (header, footer, navigation)
- [ ] Responsive design (mobile-first)
- [ ] Reusable Blade components
- [ ] Tailwind CSS design system (colors, spacing, typography) — **extraer de arrobapi.com**

### Pages — MVP Core (7 páginas)
- [ ] **1. Home / Inicio** — Hero, propuesta de valor, CTA, servicios destacados, stats, testimonios
- [ ] **2. Nosotros / Quiénes somos** — Historia, misión/visión/valores, equipo, instalaciones
- [ ] **3. Metodología: Clases individuales y grupos reducidos** — Explicación detallada, ventajas, FAQ
- [ ] **4. Servicios / Asignaturas** — Grid filtrable: ESO, Bachillerato, Universidad, Ciclos, Informática
- [ ] **7. Dónde estamos / Contacto** — Mapa, dirección, teléfono, email, WhatsApp, horario, **formulario**
- [ ] **8. Formulario de contacto** — Componente reutilizable: nombre, email, teléfono, asunto, mensaje, RGPD, reCAPTCHA
- [ ] **15. Legal** — Privacidad, Cookies, Aviso Legal (RGPD/LOPD)

### Pages — Futuras (Fase 2+)
- [ ] 5. Detalle por nivel (ESO, Bachillerato, etc.)
- [ ] 6. Clases Online
- [ ] 9. Precios / Tarifas
- [ ] 10. Testimonios
- [ ] 11. Blog / Recursos
- [ ] 12. FAQ
- [ ] 13. Matrícula Online
- [ ] 14. Área Alumnos (auth)
- [ ] 16. Catálogo Cursos Online
- [ ] 17. Newsletter
- [ ] 18. Trabaja con nosotros

### Interactivity
- [ ] Alpine.js (lightweight, para modals, tabs, accordions, form validation)
- [ ] Form handling & validation UI
- [ ] Toast notifications
- [ ] Modals / drawers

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
| 1: Functional Definition | ✅ Done | 100% |
| 2: Backend | 🔄 In Progress | 10% |
| 3: Frontend | ⏳ Waiting | 0% |
| 4: Testing | ⏳ Waiting | 0% |
| 5: Deploy Prep | ⏳ Waiting | 0% |
| 6: Launch | ⏳ Waiting | 0% |

---

*Update this file after each completed task. Keep checkboxes current.*