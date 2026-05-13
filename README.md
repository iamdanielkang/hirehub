# HireHub Demo POC

## Local setup

This repo pins Ruby like a Python project pins a virtualenv interpreter:

- Ruby: `3.4.9` via `.ruby-version` and `.tool-versions`
- Bundler: `2.6.9` via `Gemfile.lock`
- Gems install locally to `vendor/bundle` when you run `bin/setup`

Recommended fresh setup for a reliable demo state:

```sh
mise install
mise exec -- bin/setup --reset
```

`--reset` recreates the local database from `db/schema.rb` and runs `db/seeds.rb`, so every machine starts from the same seeded demo data. Keep the migrations in the repo; they are the normal Rails history, while schema + seeds define the intended demo starting state.

If you are updating an existing checkout and want to preserve local data, run:

```sh
mise exec -- bin/setup
```

If you use rbenv or asdf instead, install Ruby `3.4.9`, then run:

```sh
bin/setup
```

`bin/setup` fails fast if the shell is using the wrong Ruby version.

Prerequisite: a local PostgreSQL server must be running.

Useful standalone commands:

```sh
mise exec -- bundle exec rails db:reset
mise exec -- bin/dev
```

## Diagrams

- [Architecture and workflow diagrams](docs/diagrams.md)

## Demo logins

Store owner review area:

Each seeded store has its own visible one-click owner login on `/login`.
All store owner demo accounts use password `password123`:

- Morning Brew Café: `morning@hirehub.com`
- Urban Threads: `urban@hirehub.com`
- Flip Burger: `flip@hirehub.com`
- Harbour Homewares: `harbour@hirehub.com`
- Green Lane Grocer: `greenlane@hirehub.com`
- Night Owl Ramen: `nightowl@hirehub.com`

Super admin placeholder:

- Email: `admin@hirehub.com`
- Password: `password123`

Applicant application forms remain public.

## Demo path

1. Applicant opens `/apply`.
2. Applicant submits basic details, selected stores, and optional intro video.
3. Store owner logs in from that store's visible login card at `/login`.
4. Store owner reviews only that store's applicants at `/store_portal/applicants`.
5. Store owner opens an applicant detail page to review store, details, status, notes, and video.

## Demo boundary

Real for POC: public application flow, one seeded Devise store owner login per store, and owner-scoped review area.

Stubbed/not included: store owner signup/onboarding, production permissions beyond owner scoping, notifications, scheduling, payments.
