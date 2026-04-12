# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

# BloomCrew

Floral labor marketplace connecting floral professionals with freelance workers.

## Stack

- Ruby 4.0 + Rails 8.1 + SQLite (all environments)
- Hotwire (Turbo + Stimulus) — no JS frameworks
- Tailwind CSS via tailwindcss-rails — no other CSS frameworks
- Importmaps — no JS bundlers
- Solid Queue / Solid Cache / Solid Cable
- Minitest + fixtures — no RSpec, no FactoryBot
- Rails 8 built-in authentication — no Devise
- Pay gem + Stripe for payments
- Resend for transactional email (SMTP in both dev and production)
- Active Storage for file uploads (profile images)

## Commands

```
bin/dev                                    # Rails server + Tailwind watcher
bin/rails test                             # Run all tests
bin/rails test test/models/user_test.rb    # Run a single test file
bin/rails test test/models/user_test.rb:42 # Run a single test by line number
bin/rails test:system                      # Run system tests (Capybara + Selenium)
bin/rubocop                                # Lint (rubocop-rails-omakase)
bin/brakeman                               # Security scan
bundle exec bundler-audit                  # Gem vulnerability audit
bin/rails db:seed                          # Seed test accounts
```

## Domain

Users have roles: `professional` (posts jobs), `worker` (applies to jobs), or `both`.

Core flow: Professional posts job → Workers apply → Professional accepts/rejects → Job marked filled → completed.

## Models

- **User** — has_secure_password, roles, profile fields, has_one_attached :profile_image, pay_customer. Email verification via `generates_token_for :email_verification`.
- **Job** — belongs_to :user, statuses: open/filled/in_progress/completed/cancelled, types: installation/delivery/event_setup/breakdown/warehouse/design_assistant/other. Status changes go through model methods (mark_filled!, mark_completed!, mark_cancelled!) not direct updates.
- **JobApplication** — belongs_to :job + :user, statuses: pending/accepted/rejected/withdrawn, unique on [job_id, user_id]. State transitions: accept!, reject!, withdraw!.

## Auth Flow

- Root route is the sign-in page (`sessions#new`)
- Registration sends a verification email, does NOT auto-sign-in
- Unverified users cannot sign in (resends verification automatically)
- After sign-in, users land on the dashboard
- `allow_unauthenticated_access` + `resume_session` for public pages (jobs index/show)
- Sign-in helper for integration tests: `sign_in_as(users(:alice))` (in test/test_helpers/session_test_helper.rb)

## Key Patterns

- Thin controllers, business logic in models
- `params.expect()` for strong parameters (Rails 8 style)
- View helpers in `app/helpers/jobs_helper.rb` for status badge classes and time formatting
- Status transitions through dedicated `Jobs::StatusesController` (not via jobs#update)
- Nested resources: jobs > job_applications (with member routes for accept/reject)
- Singular resources: session, registration, profile, dashboard

## Test Accounts (from seeds)

- alice@example.com / password (professional)
- bob@example.com / password (worker)
- carol@example.com / password (both)

## Design System

See `DESIGN_SYSTEM.md` for the full typography scale, color system, button styles, form patterns, card patterns, and component reference. Always follow it when building new views or features.

## Conventions

- ERB templates only — no HAML/Slim
- Tailwind utilities in views — minimal custom CSS
- Stimulus for JS behaviors — Turbo for page updates
- Concerns only for cross-cutting behavior shared across multiple models
- Callbacks used sparingly (only set_applied_at in JobApplication)
- Resourceful routes — extra actions get their own controller

## Rails Doctrine

Follow DHH/37signals Rails patterns. When in doubt, do it the way Rails intended.

### Controllers
- One model, one controller. New concept = new controller (e.g., `Jobs::StatusesController` not a `status` action on `JobsController`).
- Actions are CRUD: index, show, new, create, edit, update, destroy. If you need a non-CRUD action, it probably wants its own controller.
- `before_action` for setup and authorization. No `ApplicationController` bloat.
- `params.expect()` for strong parameters (Rails 8 style). No raw `params[:foo]` for mass assignment.
- Use `rate_limit` for auth-related actions.
- Redirect after POST/PATCH/DELETE. Render on validation failure with `status: :unprocessable_entity`.

### Models
- Fat models, skinny controllers. Business logic lives in the model, not the controller.
- State changes through named methods (`mark_filled!`, `accept!`) not raw `update(status: "filled")`.
- Validations, scopes, and associations in the model. No logic in views.
- `normalizes` for input cleanup (email, handles).
- `generates_token_for` for verification/reset tokens. No hand-rolled token logic.
- No enums — use string columns with inclusion validation and explicit predicate methods.
- No STI unless there's genuinely different behavior per type.
- No concerns unless the behavior is shared across 2+ models. One model using it = inline it.

### Views
- Logic stays out of templates. Use helpers or model methods.
- Partials for repeated markup. `render @collection` for homogeneous lists.
- Turbo Frames for partial page updates. Turbo Streams only when Frames aren't enough.
- Stimulus for JS behavior — keep controllers tiny and single-purpose.
- No React, no Vue, no client-side routing. Hotwire handles it.

### Routes
- Resourceful routes only. Prefer nested resources over custom paths.
- Singular resources for things the user has one of (session, profile, dashboard).
- New behavior = new controller under a namespace (e.g., `jobs/checkouts`, `jobs/statuses`).

### Tests
- Minitest + fixtures. No RSpec, no FactoryBot.
- Controller tests for happy path + auth + authorization + validation failures.
- Model tests for validations, scopes, and state transitions.
- System tests for critical user flows.
- `sign_in_as(users(:fixture_name))` for authenticated tests.

### What NOT to Do
- No service objects, form objects, policy objects, interactors, or decorators.
- No Pundit/CanCanCan — authorize in the controller with a simple check.
- No Sidekiq — use Solid Queue.
- No Redis — use Solid Cache and Solid Cable.
- No extra gems when Rails has it built in.
- No JSON API endpoints — this is a server-rendered Hotwire app.
- No `respond_to` blocks — HTML only.

## Working Style

- Do the thing that was asked. Don't suggest refactors, optimizations, or "improvements" that weren't requested.
- Don't propose abstractions for things that only happen once.
- If a feature works and the tests pass, it's done. Move on.

## Related

- Marketing site is a separate Hugo project (not in this repo)
- The Rails app has no landing page — the Hugo site handles that
- Hugo site links to Rails app via `appURL` param in hugo.toml
