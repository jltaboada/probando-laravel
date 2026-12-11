# Probando Laravel

A modern Laravel web application with a fully portable development environment.

## Requirements

- **Node.js** 22+ (for frontend tooling)
- **Git** (for version control)

**No global PHP or Composer required** — everything runs from the portable `.runtime/` directory.

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/jltaboada/probando-laravel.git
cd probando-laravel
```

### 2. Install frontend dependencies

```bash
npm install
```

### 3. Start development server

**Windows (PowerShell):**
```powershell
# Add portable PHP to PATH for this session
$env:PATH = "D:\probandolaravel\.runtime\php;D:\probandolaravel\.runtime;" + $env:PATH
php artisan serve
```

**Or use the Composer script (if configured):**
```bash
composer run dev
```

The application will be available at `http://localhost:8000`.

## Portable Runtime (`.runtime/`)

This project includes a fully self-contained PHP 8.3 + Composer environment in `.runtime/`:

- **PHP 8.3.37** (Thread Safe, x64) — Windows official build from php.net
- **Composer 2.11.4** — `composer.phar`
- **Extensions enabled:** `curl`, `fileinfo`, `mbstring`, `openssl`, `pdo_sqlite`, `pdo_mysql`, `zip`, `xml`, `bcmath`, `ctype`, `tokenizer`, `zip`, `zlib`

### Using portable PHP/Composer directly

```bash
# PHP
.runtime\php\php.exe artisan --version

# Composer
.runtime\php\php.exe .runtime\composer.phar install

# Or add to PATH for the session (PowerShell)
$env:PATH = ".\.runtime\php;.\.runtime;" + $env:PATH
php artisan serve
```

## Installed Packages

### Laravel Ecosystem
- **Laravel Framework** 13.x
- **Laravel Boost** (dev) — AI-assisted development with MCP, skills, and guidelines
- **Laravel Pint** — Code style
- **Laravel Pail** — Log viewer
- **Laravel Tinker** — REPL

### Development Tools
- **PHPUnit** 12.x — Testing
- **Pest** — Testing (via Laravel)
- **Vite** — Frontend bundling
- **Tailwind CSS** — Styling (via Vite)

### AI / Agent Tools
- **Context7 MCP** — Up-to-date library documentation
- **Impeccable** — UI/UX design and critique skill
- **Laravel Boost Skills:** `deploying-to-cloud`, `infer-conventions`, `laravel-best-practices`, `tailwindcss-development`, `testing-best-practices`

## Project Structure

```
probando-laravel/
├── .runtime/              # Portable PHP + Composer (NOT in git)
├── .agents/               # Agent skills (Impeccable, Laravel Boost)
├── .claude/               # Claude Code agents/skills
├── .pi/                   # Pi Coding Agent skills
├── app/                   # Application code
├── bootstrap/             # Framework bootstrap
├── config/                # Configuration files
├── database/              # Migrations, factories, seeders
├── public/                # Web root
├── resources/             # Views, CSS, JS
├── routes/                # Route definitions
├── storage/               # Logs, cache, sessions
├── tests/                 # PHPUnit/Pest tests
├── vendor/                # Composer dependencies (NOT in git)
├── .env.example           # Environment template
├── .gitignore
├── AGENTS.md              # Agent guidelines
├── CHANGELOG.md           # Keep a Changelog format
├── composer.json
├── composer.lock
├── package.json
├── phpunit.xml
├── README.md
├── ROADMAP.md
└── vite.config.js
```

## Environment Configuration

Copy `.env.example` to `.env` and configure:

```bash
cp .env.example .env
# Edit .env with your settings
```

Key settings:
- `APP_KEY` — Run `php artisan key:generate` to set
- `DB_CONNECTION` — Default: `sqlite` (file: `database/database.sqlite`)
- `APP_URL` — Your local/production URL

## Available Commands

```bash
# Laravel
php artisan list                    # All artisan commands
php artisan serve                   # Dev server
php artisan migrate                 # Run migrations
php artisan test                    # Run tests
php artisan pint                    # Fix code style
php artisan boost:install           # Re-run Boost setup

# Frontend
npm run dev                         # Vite dev server
npm run build                       # Production build

# Composer (portable)
php .runtime/composer.phar install
php .runtime/composer.phar update
```

## Deployment

Configured for **Laravel Cloud** (recommended) via `deploying-to-cloud` skill.

Other options:
- Docker (create `Dockerfile` using `.runtime/php` as base)
- Traditional VPS with PHP-FPM + Nginx
- Shared hosting with PHP 8.3+

## License

MIT License — see `LICENSE` file (add one if needed).