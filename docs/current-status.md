# Current Status

_Last reviewed: 2026-06-13_

## Current project state

The application is **functional** on a modernized library stack. A first
modernization pass has updated the build, dependencies, and dev server, and
restored working CSS/JS. The codebase remains a layered Spring MVC + JDBC CRUD
app on the `javax.*` namespace. The larger Spring 6 / Jakarta migration and
several correctness/security fixes are still outstanding.

## Features completed

- Full contact CRUD: list, create, edit, delete.
- Server-side Bean Validation on all contact fields (required fields, lengths,
  email format, two-letter state, 5-digit ZIP).
- Soft-delete model with active/deleted status filtering.
- Reused create/edit form view.
- Static CSS and JS served via Spring MVC resource mappings; delete-confirmation
  prompt in the browser.
- Full circa-2014 visual theme across all views: gradient hero header/footer,
  glossy gradient buttons, Font Awesome icons, Google web fonts, striped/hover
  tables, focus glows, and CSS keyframe animations.
- Builds with `mvn package`; runs locally with `mvn jetty:run` (embedded Jetty 10,
  port 8081).

## Features in progress

None actively in code. The work below is identified but not yet started — see
[roadmap.md](roadmap.md).

## Known issues

- **SQL injection risk** — `getContact`, `getContacts`, `update`, and `delete` in
  `ContactDAOImpl` build SQL by string concatenation instead of binding the `id`.
- **No transactions** — create and update perform two writes each with no
  transaction; a partial failure leaves orphaned/inconsistent rows (TODOs in code).
- **Hardcoded DB config** — datasource settings (incl. the optional PostgreSQL
  credentials) are committed in `contactmanager-dispatcher-servlet.xml`, not
  externalized.
- **No automated tests.**
- **No migration tooling** — H2 auto-loads `schema.sql`; the PostgreSQL path still
  requires applying `contactmanager.sql` by hand.
- **Aging descriptors** — Servlet 2.4 `web.xml` and `javax.*` namespace limit the
  runtime to Jakarta EE 8–era containers.

## Recent major changes

UI theming pass (2026-06-13):

- Replaced the 3-line stub stylesheet with a full circa-2014 theme in
  `contactmanager.css`: diagonal gradient background, glossy gradient hero
  header/footer, card layout, glossy 3D buttons (with color variants and a
  press animation), inset focus-glow form fields, and striped/hover tables.
- Added Font Awesome 4.2 and Google Fonts (Lato, Montserrat) via CDN in
  `layout.tag`, plus a branded header bar and footer chrome shared by all pages.
- Added icons, button classes, and an empty-state to `index.jsp`; labelled,
  icon-prefixed fields to `create.jsp`; and a styled confirmation panel to
  `delete.jsp`. Behavior (routes, validation, delete confirm) is unchanged.

Embedded-database pass (2026-06-13):

- Added an embedded in-memory **H2** database as the default datasource so the app
  runs with no external database. Schema and seed data load on startup from
  `src/main/resources/schema.sql` and `data.sql`.
- Kept PostgreSQL as an opt-in alternative (commented `DriverManagerDataSource`
  bean in the dispatcher config).
- Replaced PostgreSQL-only `INSERT ... RETURNING id` in `ContactDAOImpl.create()`
  with a Spring `KeyHolder`, which works on both H2 and PostgreSQL.
- Verified end-to-end on H2: list/seed, create, and soft-delete all work; static
  assets return `200`.

From the prior modernization pass (Codex):

- Updated the Maven stack in [`pom.xml`](../contactmanager/pom.xml): Java 17 target,
  Spring 5.3.39, modern compiler/WAR plugins, PostgreSQL JDBC 42.7.7, embedded
  Jetty 10 on port 8081.
- Added Spring MVC static resource mappings (`/css/**`, `/js/**`) in the
  dispatcher servlet config.
- Loaded CSS and JS from the shared `layout.tag`.
- Added `contactmanager.js` with a delete-confirmation hook, wired via a
  `data-confirm-delete` attribute in `delete.jsp`.
- Verified: `mvn package` succeeds; `mvn jetty:run` serves the app and both
  static assets return `200 OK`.

> Note: this status reflects the reported results of that pass; the build was not
> re-run as part of producing this documentation.

## Open technical concerns

- The security and data-integrity issues (SQL injection, missing transactions)
  are the highest-priority items and predate the modernization.
- The `javax.*` → `jakarta.*` migration is a deliberate, larger second step and
  should not be mixed into incremental cleanups.
- Configuration is not environment-aware, which blocks clean dev/prod separation.

## Recommended next actions

1. Replace SQL string concatenation with bound parameters in `ContactDAOImpl`
   (security; small, isolated change).
2. Add `@Transactional` around create/update/delete at the service layer.
3. Externalize the database configuration to environment variables / a properties
   file.
4. Introduce schema migrations (Flyway or Liquibase) and a local DB path
   (e.g. Docker Compose for PostgreSQL).
5. Stand up a basic automated test foundation.
6. Plan the Spring 6 / Jakarta EE migration as a separate, deliberate effort.
