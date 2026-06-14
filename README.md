# Contact Manager

A small CRUD web application for managing contacts (name, email, and a single
street address). It was originally built in April 2014 as an Aquent interview
exercise and is currently being modernized from its 2014 stack onto currently
supported library versions.

The application code lives in the [`contactmanager/`](contactmanager/) Maven module.

![Contact list view](docs/images/contact-list.png)

## Key features

- List all active contacts.
- Create, edit, and delete contacts.
- Server-side form validation (name, email, address, two-letter state, 5-digit ZIP).
- Soft deletes — deleting a contact flags it inactive rather than removing the row.
- Delete confirmation prompt in the browser.
- Styled, unapologetically circa-2014 UI — gradient hero header, glossy buttons,
  Font Awesome icons, Google web fonts, striped/hover tables, and CSS animations.

## Technology stack

| Area        | Technology |
|-------------|------------|
| Language    | Java 17 |
| Framework   | Spring MVC + Spring JDBC 5.3.39 |
| Validation  | Hibernate Validator 6.2.5 (Bean Validation 2.0, `javax.validation`) |
| Views       | JSP + JSTL 1.2, custom `layout.tag` |
| Styling     | Hand-written CSS3 (gradients, shadows, keyframe animations); Font Awesome 4.2 + Google Fonts via CDN |
| Persistence | Spring `JdbcTemplate`; embedded H2 by default (PostgreSQL driver 42.7.7 available) |
| Packaging   | WAR (Servlet 2.4 `web.xml`) |
| Dev server  | Embedded Jetty 10 (`jetty-maven-plugin`) on port 8081 |
| Build       | Maven |

> Note: the app still targets the `javax.*` servlet/validation namespace. A move
> to Spring 6 / Jakarta EE (`jakarta.*`) on a modern servlet container is planned
> but not yet started — see [docs/roadmap.md](docs/roadmap.md).

## Local development setup

Prerequisites: **JDK 17 and Maven only.** No external database is required.

By default the app uses an **embedded, in-memory H2 database**. On startup Spring
runs [`schema.sql`](contactmanager/src/main/resources/schema.sql) and seeds a few
sample contacts from [`data.sql`](contactmanager/src/main/resources/data.sql), so
the app is ready to use immediately. The data resets every time the app restarts.

### Using PostgreSQL instead (optional)

To run against PostgreSQL, edit
[`contactmanager-dispatcher-servlet.xml`](contactmanager/src/main/webapp/WEB-INF/contactmanager-dispatcher-servlet.xml):
comment out the `jdbc:embedded-database` bean and enable the commented
`DriverManagerDataSource` bean below it. Then create a `contactmanager` database
and load the schema:

```bash
createdb contactmanager
psql -d contactmanager -f contactmanager/contactmanager.sql
```

Adjust the URL/username/password in the bean to match your PostgreSQL instance.

## Build and run

All commands run from the [`contactmanager/`](contactmanager/) directory.

```bash
cd contactmanager

# Build the WAR
mvn package

# Run locally with embedded Jetty
mvn jetty:run
```

Then open <http://localhost:8081/contactmanager/>.

The built artifact is `target/contactmanager.war`, deployable to a Servlet
container that supports the `javax.*` (Jakarta EE 8 / Servlet 4 and earlier)
namespace.

## Testing

There is currently **no automated test suite** in the repository. Verification
is manual (run the app and exercise the create/edit/delete flows). Establishing
a test foundation is a near-term goal — see [docs/roadmap.md](docs/roadmap.md).

## Important configuration

- **Database** — defaults to embedded in-memory H2 (schema/seed auto-loaded);
  PostgreSQL is an opt-in alternative. Both are configured in the Spring XML config
  ([`contactmanager-dispatcher-servlet.xml`](contactmanager/src/main/webapp/WEB-INF/contactmanager-dispatcher-servlet.xml)).
  Connection settings are not yet externalized to environment variables or a
  properties file.
- **Dev server port / context path** — `jetty.http.port` (default `8081`) and
  the `/contactmanager` context path are set in
  [`pom.xml`](contactmanager/pom.xml).
- **Database schema** — defined in
  [`contactmanager.sql`](contactmanager/contactmanager.sql) and must be applied
  manually before first run.

## Repository structure

```
.
├── README.md                         # This file
├── docs/                             # Architecture, status, and roadmap docs
└── contactmanager/                   # Maven module (the application)
    ├── pom.xml
    ├── contactmanager.sql            # Original PostgreSQL schema (pg_dump)
    ├── AQUENT...Spec...pdf           # Original 2014 interview spec
    ├── specification email.txt       # Original assignment email
    └── src/main/
        ├── java/com/fsamuels/contactmanager/
        │   ├── controller/           # Spring MVC controller
        │   ├── service/              # Service layer (interface + impl)
        │   ├── dao/                  # Data access (JdbcTemplate)
        │   ├── jdbc/                 # RowMapper / ResultSetExtractor
        │   └── domain/               # Contact model
        ├── resources/                # H2 schema.sql + data.sql (auto-loaded)
        └── webapp/
            ├── WEB-INF/
            │   ├── web.xml
            │   ├── contactmanager-dispatcher-servlet.xml
            │   └── tags/layout.tag
            ├── jsp/                  # index / create / delete views
            ├── css/
            └── js/
```

## Additional documentation

- [docs/architecture.md](docs/architecture.md) — architecture, components, data flow, design decisions.
- [docs/current-status.md](docs/current-status.md) — what's done, in progress, and known issues.
- [docs/roadmap.md](docs/roadmap.md) — prioritized upcoming work and technical debt.
