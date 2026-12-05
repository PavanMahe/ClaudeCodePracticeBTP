# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

A freshly scaffolded SAP CAP (Cloud Application Programming Model) project on Node.js, using `@sap/cds` ^9 and `express` ^4, with `@cap-js/sqlite` as a dev-only database. It is not a git repository. There are no tests and no build step.

## Commands

- `cds watch`: run locally with live reload (the README's recommended dev loop). It uses in-memory SQLite via `@cap-js/sqlite`.
- `npm start`: runs `cds-serve`, the production-style start with no watch.
- ESLint is configured in `eslint.config.mjs` by spreading `@sap/cds/eslint.config.mjs` recommended rules. There is no `lint` script, so run `npx eslint .`.

## Architecture

CAP convention-over-configuration layout. `cds` finds these folders by name, so keep the names:

- `db/`: domain models (`.cds`, e.g. `db/schema.cds`) and initial data (CSV).
- `srv/`: service definitions (`.cds`) and their handler implementations (`.js`/`.ts`) next to them.
- `app/`: UI frontends.

`app/`, `db/` and `srv/` are currently empty. Entities defined in `db/` are exposed through services in `srv/`, and `cds` serves them automatically. Do not hand-write Express routes unless a service needs custom middleware.

## Other

`Claude_sessions/` holds exported Claude Code conversations (e.g. `first_command.md`). It is not part of the application.
