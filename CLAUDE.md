# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
bin/setup                          # Install dependencies, create and seed database
bin/rails server                   # Start server on http://localhost:3000
bin/rails test                     # Run unit tests (Minitest)
bin/rails test:system              # Run system tests (Capybara + Selenium)
bin/rails test test/controllers/home_controller_test.rb  # Run a single test file
bin/rails db:test:prepare          # Prepare test database
bin/rubocop -f github              # Lint with RuboCop (Omakase style)
bin/brakeman --no-pager            # Security scan (Rails)
bin/bundler-audit                  # Check for vulnerable gems
bin/importmap audit                # Audit JavaScript dependencies
```

## Architecture

Rails 8.1 app using **Hotwire** (Turbo + Stimulus) with **Propshaft** for assets and **importmap-rails** for JavaScript (no Node.js/bundler). SQLite3 is used for all environments, including production via **Solid Stack** (Solid Cache, Solid Queue, Solid Cable) stored in separate database files.

### Key patterns
- JavaScript goes in `app/javascript/controllers/` as Stimulus controllers, pinned via `config/importmap.rb`
- No ActiveRecord models exist yet — `ApplicationRecord` is the base with `primary_abstract_class`
- `ApplicationController` enforces modern browsers (`allow_browser versions: :modern`) and invalidates ETags on importmap changes (`stale_when_importmap_changes`)
- Routes are all GETs under `HomeController`; calculator passes params via query string (`/result?num1=X&num2=Y`)

### Routes
| Path | Controller#Action |
|---|---|
| `/` | `home#index` |
| `/hello` | `home#hello` |
| `/calculator` | `home#calculator` |
| `/result` | `home#result` |
| `/up` | `rails/health#show` |

## CI

GitHub Actions runs 5 jobs on push/PR: `scan_ruby` (Brakeman + bundler-audit), `scan_js` (importmap audit), `lint` (RuboCop), `test` (Minitest), and `system-test` (Capybara/Selenium). All must pass. Failed system test screenshots are uploaded as artifacts.
