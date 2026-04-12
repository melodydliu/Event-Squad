# BloomCrew

Floral labor marketplace connecting floral professionals with freelance workers.

## Requirements

- Ruby 4.0.1
- SQLite 3

## Setup

```bash
bin/setup
```

This installs dependencies, prepares the database, and starts the dev server.

To set up without starting the server:

```bash
bin/setup --skip-server
```

To seed test accounts:

```bash
bin/rails db:seed
```

## Development

```bash
bin/dev
```

Runs the Rails server and Tailwind CSS watcher.

## Tests

```bash
bin/rails test          # All tests
bin/rails test:system   # System tests (requires Chrome)
```

## Test Accounts (after seeding)

| Email | Password | Role |
|-------|----------|------|
| alice@example.com | password | Professional |
| bob@example.com | password | Worker |
| carol@example.com | password | Both |

## Environment Variables

Set these in `.env` or Rails credentials:

- `RESEND_API_KEY` — for transactional email via Resend
- `STRIPE_PUBLIC_KEY` / `STRIPE_PRIVATE_KEY` — for job posting payments (optional, app works without them)
