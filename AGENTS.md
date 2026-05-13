# LaunchAssembly POC Agent Instructions

## Goal

Build a narrow, demoable vertical slice for the LaunchAssembly recruitment POC.

This is NOT a full recruitment platform.
This is NOT a generic ATS.
This is NOT a production SaaS.

Success = a clean Loom/demo path that proves consulting judgment, Rails/Hotwire delivery ability, AI-assisted speed, and scope control.

## Rails Command Environment

- This project expects Ruby `3.4.9` from `.ruby-version` / `.tool-versions` and Bundler `2.6.9` from `Gemfile.lock`.
- Use `mise` to activate the project toolchain before Rails/Bundler work:
  - run `mise install` if Ruby 3.4.9 is not installed;
  - run commands through `mise exec -- ...` when the shell has not already activated mise, e.g. `mise exec -- ruby -v`, `mise exec -- bundle exec rails test`.
- Do **not** run Rails/Bundler commands with macOS system Ruby (`/usr/bin/ruby`, currently 2.6.x). It causes misleading errors such as `windows is not a valid platform` and missing Bundler `2.6.9`.
- Before running `bin/rails`, `bundle exec rails`, `bundle`, or test commands, verify:
  - `mise exec -- ruby -v` (or `ruby -v` in an activated mise shell) reports Ruby 3.4.9;
  - `mise exec -- bundle -v` (or `bundle -v` in an activated mise shell) reports Bundler 2.6.9.
- If the shell is using the wrong Ruby, use `mise exec -- ...`; if that still fails, stop and report the environment issue instead of continuing with Rails commands.
- Prefer `mise exec -- bundle exec rails ...` or `mise exec -- bin/rails ...` unless you have already verified mise is active.
- If a failed Rails/Bundler command mutates `Gemfile.lock` by adding a local platform, revert that unrelated lockfile change unless the user explicitly requested it.

## Demo Scope

Only build:

1. Applicant opens application form.
2. Applicant submits basic details.
3. Applicant selects one or more stores.
4. Applicant uploads or attaches a short intro video placeholder.
5. Store owner/admin sees applicant list.
6. Store owner/admin opens applicant detail and reviews video/details.
7. README/demo notes explain real vs stubbed vs next.

Do NOT add unless explicitly requested:

- payments/subscriptions beyond placeholder fields;
- complex auth;
- multi-role permission system;
- notifications;
- scheduling;
- advanced applicant pipeline;
- generic admin platform;
- polished design system;
- external integrations.

## Architecture Rules

- Human owns architecture and scope. Agent implements inside these boundaries.
- Prefer boring Rails conventions.
- Keep controllers thin.
- Put domain logic in models/services only when needed.
- Do not create god objects, giant controllers, or large mixed-responsibility files.
- If a file grows beyond obvious single responsibility, stop and propose a split.
- Adding a feature must not require unrelated rewrites.
- Adding a new capability should usually mean adding a small focused file, not expanding a central object.

## State Ownership Rules

- Do not add global state for feature-specific behavior.
- Keep state owned by the relevant model/controller/view flow.
- Do not make one controller action handle unrelated modes with conditionals.
- Do not use string flags as a substitute for clear models, enums, or named methods.
- If a change requires touching many unrelated paths, stop and ask.

## Data Rules

- Use explicit domain models, not loose hashes/arrays.
- Core model names should reflect the domain:
  - Applicant
  - Store
  - JobApplication or StoreApplication
  - Video attachment / ActiveStorage attachment when simple
- Avoid positional data like `row[3]`, array columns, or magic indexes.
- Use named fields and enums where useful.
- Convert data to strings only at the view/render boundary.

## Side Effect Rules

- Keep POC flows simple and deterministic.
- Do not hide important state transitions in callbacks or background jobs unless necessary.
- For this POC, prefer synchronous behavior over async machinery.
- If video/upload/subscription behavior is stubbed, label it clearly in UI or README.
- Demo-visible state must be easy to reset with seeds.

## Scope Control

Before coding any new feature, answer:

1. Does this improve the Friday Loom/demo path?
2. Does this prove LaunchAssembly can trust us with referred work?
3. Can it be explained in one sentence?
4. Is there a cheaper stub?

If no, do not build it.

## Deliverables

Produce:

- working Rails app;
- seeded demo data;
- clean demo path;
- README with setup/run steps;
- demo script;
- assumptions;
- real/stubbed/next section;
- known limitations;
- AI workflow summary if useful.

## Stop Conditions

Stop and ask before:

- expanding beyond the agreed vertical slice;
- adding production auth/payments;
- introducing a new framework/gem unless necessary;
- making broad refactors;
- changing unrelated files;
- building features mainly because they are easy with AI.

## First Response Required

Before coding, produce:

1. exact demo path;
2. minimum data model;
3. routes/controllers/views needed;
4. real vs stubbed boundaries;
5. implementation sequence;
6. files expected to change;
7. risks to the Loom/demo path.

Wait for approval before implementing.