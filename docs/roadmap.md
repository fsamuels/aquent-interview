# Roadmap

This roadmap continues the modernization of the Contact Manager app. Items are
grouped by horizon and roughly ordered by priority within each group. See
[current-status.md](current-status.md) for what is already done.

## Prioritized upcoming work (next pass)

1. **Fix SQL injection** — bind parameters instead of concatenating the `id` and
   status values in `getContact`, `getContacts`, `update`, and `delete`
   (`ContactDAOImpl`). High impact, low risk.
2. **Add transactions** — wrap create/update/delete with `@Transactional` at the
   service layer so multi-statement writes are atomic.
3. **Externalize DB configuration** — move connection URL/username/password out of
   `contactmanager-dispatcher-servlet.xml` into environment variables or a
   properties file.

## Short-term goals

- **Schema migrations** — adopt Flyway or Liquibase so schema is versioned and
  applied automatically, and to keep the H2 `schema.sql` and the PostgreSQL
  `contactmanager.sql` from diverging.
- **Local PostgreSQL parity** — provide a Docker Compose PostgreSQL service so the
  optional PostgreSQL path is also one command (the default H2 path already needs
  no setup).
- **Test foundation** — add unit tests for the service/DAO layers and at least one
  controller/integration test; wire a `src/test` source tree.
- **Add a `.gitignore`** — exclude `target/` and IDE/Eclipse metadata that is
  currently committed.

## Medium-term goals

- **Spring 6 / Jakarta EE migration** — the `javax.*` → `jakarta.*` jump onto a
  modern container (Tomcat 10+ or Jetty 12) and Spring 6. Treat as a single
  deliberate effort, not mixed into incremental cleanups.
- **Continuous integration** — a CI pipeline that builds and runs tests on each
  change.
- **Modernize the web descriptor** — update the Servlet 2.4 `web.xml` (or move to
  Java/annotation-based config) as part of the Jakarta migration.

## Long-term goals

- **Reconsider the view layer** — evaluate replacing JSP with a modern templating
  engine (e.g. Thymeleaf) or a separate front end + REST API.
- **Spring Boot** — consider migrating to Spring Boot to replace the XML
  configuration and embedded-server plumbing.
- **Production deployment story** — containerized image, environment-specific
  config, and a documented deploy/rollback path.

## Technical debt items

- SQL string concatenation in DAO reads/deletes (also tracked above as a security
  fix).
- No transaction boundaries on multi-statement writes.
- Hardcoded DB credentials committed to source control.
- No automated tests.
- No schema migration tooling.
- Servlet 2.4 descriptor and `javax.*` namespace on an otherwise modern stack.
- Committed build output (`target/`) and Eclipse project files; no `.gitignore`.
- Vestigial empty `@SessionAttributes` on `ContactController`.
- Code TODOs: add created/modified audit timestamps to tables; automate database
  creation as part of the build.

## Nice-to-have enhancements

- Audit columns (created/modified timestamps) on `person` and `address`.
- Support for multiple addresses or phone numbers per contact.
- Pagination, search, and sorting on the contact list.
- Client-side validation and improved styling beyond the current minimal CSS.
- Hard-delete/restore tooling to complement the soft-delete model.
