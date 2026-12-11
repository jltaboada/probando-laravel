# AGENTS.md — Technical Guide for AI Agents

This guide enables any AI agent to continue development on this Laravel project without friction.

---

## Tech Stack & Versions

| Component | Version | Notes |
|-----------|---------|-------|
| **PHP** | 8.3.37 (ZTS, x64) | Portable in `.runtime/php/` |
| **Composer** | 2.11.4 | Portable at `.runtime/composer.phar` |
| **Laravel Framework** | 13.46.0 | Latest stable |
| **Node.js** | 22.15.0+ | System global (for Vite/npm) |
| **npm** | 12.2.3 | System global |
| **SQLite** | 3.x | Default DB (`database/database.sqlite`) |
| **Vite** | 6.x | Frontend bundler |
| **Tailwind CSS** | 4.x | Via Vite plugin |

### Key Laravel Packages
- `laravel/framework` ^13.0
- `laravel/boost` ^2.11 (dev) — AI assistance, MCP, skills
- `laravel/pint` ^1.32 — Code style
- `laravel/pail` ^1.3 — Log viewer
- `laravel/tinker` ^3.2 — REPL
- `nunomaduro/collision` ^8.9 — Error handling
- `phpunit/phpunit` ^12.5 — Testing

### Frontend Packages (package.json)
- `vite` ^6.x
- `tailwindcss` ^4.x
- `@tailwindcss/vite` ^4.x
- `laravel-vite-plugin` ^1.2

---

## Portable Runtime Commands (CRITICAL)

**Always use the portable PHP/Composer from `.runtime/`** — never rely on global installations.

### PHP
```powershell
# Direct execution
D:\probandolaravel\.runtime\php\php.exe artisan --version
D:\probandolaravel\.runtime\php\php.exe artisan serve
D:\probandolaravel\.runtime\php\php.exe artisan migrate
D:\probandolaravel\.runtime\php\php.exe artisan test
D:\probandolaravel\.runtime\php\php.exe artisan pint
D:\probandolaravel\.runtime\php\php.exe artisan tinker --execute 'User::count();'

# Add to PATH for session (PowerShell)
$env:PATH = "D:\probandolaravel\.runtime\php;D:\probandolaravel\.runtime;" + $env:PATH
php artisan serve
```

### Composer
```powershell
# Direct execution
D:\probandolaravel\.runtime\php\php.exe D:\probandolaravel\.runtime\composer.phar install
D:\probandolaravel\.runtime\php\php.exe D:\probandolaravel\.runtime\composer.phar update
D:\probandolaravel\.runtime\php\php.exe D:\probandolaravel\.runtime\composer.phar require vendor/package
D:\probandolaravel\.runtime\php\php.exe D:\probandolaravel\.runtime\composer.phar require --dev vendor/package

# With PATH set
composer install
composer update
```

### Node/npm (system global — OK to use directly)
```bash
npm install
npm run dev
npm run build
```

---

## Project Conventions

### Code Style
- **PHP:** Laravel Pint (run `vendor/bin/pint --format agent` after changes)
- **PHP 8.3 features:** Constructor property promotion, readonly classes, enums, typed properties
- **Naming:** Descriptive names (`isRegisteredForDiscounts`, not `discount()`)
- **Architecture:** Follow Laravel conventions — Controllers, Models, Services, Form Requests, Policies

### Testing
- **Framework:** PHPUnit (Pest available via Laravel)
- **Command:** `php artisan test` or `vendor/bin/phpunit`
- **Conventions:** Feature tests preferred, use factories, `php artisan make:test --phpunit Name`
- **Run narrowest set:** `php artisan test --filter=TestName`

### Git Workflow
- **Branch:** `master` (main branch)
- **Remote:** `origin` → `https://github.com/jltaboada/probando-laravel`
- **Commits:** Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`)
- **Never commit:** `.runtime/`, `.env`, `vendor/`, `node_modules/`, `public/build/`

---

## Installed MCPs & Skills

### MCP Servers (configured in OpenCode)
| MCP | Purpose | Status |
|-----|---------|--------|
| **context7** | Up-to-date library docs | ⚠️ Needs auth (`opencode mcp auth context7`) |
| **laravel-boost** | Laravel-specific tools (DB, docs, errors) | ✅ Active |

### Skills (auto-loaded by Boost)
| Skill | Domain | Path |
|-------|--------|------|
| `laravel-best-practices` | Backend PHP, Eloquent, security, performance | `.agents/skills/laravel-best-practices/` |
| `tailwindcss-development` | Frontend UI, Tailwind v4 | `.agents/skills/tailwindcss-development/` |
| `testing-best-practices` | Test design, Pest/PHPUnit | `.agents/skills/testing-best-practices/` |
| `deploying-to-cloud` | Laravel Cloud deployment | `.agents/skills/deploying-to-cloud/` |
| `infer-conventions` | Detect project conventions | `.agents/skills/infer-conventions/` |
| `impeccable` | UI/UX design, critique, polish | `.agents/skills/impeccable/` |

**Skill locations:** `.agents/skills/`, `.claude/skills/`, `.pi/skills/`

---

## Common Workflows

### Starting Development
```powershell
# 1. Ensure portable PHP in PATH
$env:PATH = "D:\probandolaravel\.runtime\php;D:\probandolaravel\.runtime;" + $env:PATH

# 2. Install deps (if fresh clone)
composer install
npm install

# 3. Environment
cp .env.example .env
php artisan key:generate
php artisan migrate

# 4. Start servers (two terminals)
# Terminal 1: Backend
php artisan serve
# Terminal 2: Frontend
npm run dev
```

### Making Changes
1. **Read relevant skill** for the domain (e.g., `laravel-best-practices` for backend)
2. **Search docs** via `search-docs` (Boost) or `context7` for library APIs
3. **Use Artisan generators:** `php artisan make:model|controller|migration|request|policy|test`
4. **Run tests:** `php artisan test --filter=RelevantTest`
5. **Format code:** `vendor/bin/pint --format agent`
6. **Commit:** Conventional commit message

### Adding Dependencies
```powershell
# PHP package
composer require vendor/package
composer require --dev vendor/package

# JS package
npm install package-name
npm install -D package-name
```

### Database Operations
```powershell
php artisan migrate                    # Run migrations
php artisan migrate:fresh --seed       # Reset + seed
php artisan make:migration name        # New migration
php artisan make:model Model -m        # Model + migration
php artisan make:factory ModelFactory  # Factory
php artisan make:seeder NameSeeder     # Seeder
```

### Using Laravel Boost Tools (MCP)
- `database-schema` — Inspect tables before writing migrations/models
- `database-query` — Read-only queries for debugging
- `search-docs` — Laravel/package documentation
- `get-absolute-url` — Resolve full URLs
- `browser-logs` — Recent browser errors

---

## Project-Specific Notes

### Database
- **Default:** SQLite (`database/database.sqlite`)
- **Migrations:** 3 initial (users, cache, jobs)
- **User model:** `App\Models\User` with factory

### Environment
- `.env.example` committed, `.env` gitignored
- `APP_KEY` must be generated (`php artisan key:generate`)
- Configure `APP_URL`, `DB_CONNECTION`, mail, etc. in `.env`

### Frontend
- **Entry:** `resources/js/app.js`, `resources/css/app.css`
- **Vite config:** `vite.config.js` (Laravel plugin + Tailwind)
- **Build output:** `public/build/` (gitignored)
- **Dev server:** `npm run dev` (Vite HMR)

### Key Files for Agents
| File | Purpose |
|------|---------|
| `AGENTS.md` | This file — always read first |
| `README.md` | Project overview, setup |
| `ROADMAP.md` | Task tracking with checkboxes |
| `CHANGELOG.md` | Keep a Changelog format |
| `boost.json` | Boost configuration |
| `.mcp.json` | MCP server config (OpenCode) |
| `opencode.json` | OpenCode config |

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `php` not found | Use full path: `.runtime\php\php.exe` or add to PATH |
| `composer` not found | Use `.runtime\php\php.exe .runtime\composer.phar` |
| Vite manifest error | Run `npm run build` or `npm run dev` |
| DB locked | Delete `database/database.sqlite` and re-migrate |
| Tests fail | Run `php artisan migrate:fresh --seed` first |
| Context7 not working | Run `opencode mcp auth context7` in browser |
| Port 8000 in use | `php artisan serve --port=8001` |

---

## Quick Reference: Artisan Commands

```bash
php artisan list                    # All commands
php artisan route:list              # Routes
php artisan route:list --method=GET # Filter
php artisan config:show app.name    # Config value
php artisan make:model Model -mcr   # Model, migration, controller, resource
php artisan make:request Name       # Form request
php artisan make:policy Name --model=Model
php artisan test --compact          # Compact output
php artisan test --filter=Name      # Single test
php artisan pint --format agent     # Fix style
```