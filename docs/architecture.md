# Architecture

## Overview

Contact Manager is a classic single-module Spring MVC web application following a
layered architecture: **Controller → Service → DAO → PostgreSQL**. It renders
server-side JSP views and persists data with Spring's `JdbcTemplate`. There is no
client-side framework; the only JavaScript is a small delete-confirmation hook.

The entire application is the Maven module under [`contactmanager/`](../contactmanager/).

## Major components and responsibilities

| Layer | Type | Responsibility |
|-------|------|----------------|
| Web/MVC | `ContactController` | Maps HTTP routes to actions, binds/validates form input, selects views, redirects after writes. |
| Service | `ContactService` / `ContactServiceImpl` | Thin pass-through boundary between the controller and DAO. Intended home for transactional logic (not yet implemented). |
| Data access | `ContactDAO` / `ContactDAOImpl` | Executes SQL via `JdbcTemplate` against the `person` and `address` tables. |
| Mapping | `ContactRowMapper`, `ContactExtractor` | Translate a JDBC `ResultSet` row into a `Contact`. |
| Domain | `Contact` | Plain model object carrying Bean Validation annotations. Flattens `person` + `address` into one form-friendly object. |
| Views | `index.jsp`, `create.jsp`, `delete.jsp`, `layout.tag` | JSP/JSTL presentation. `create.jsp` is reused for both create and edit. |
| Static assets | `css/contactmanager.css`, `js/contactmanager.js` | Full circa-2014 visual theme (gradients, shadows, Font Awesome icons, web fonts, CSS animations) and the delete-confirmation prompt. |

### Routing

Defined by `@RequestMapping` annotations in `ContactController`:

| Route | Method | Action |
|-------|--------|--------|
| `/`, `/index` | GET | List active contacts |
| `/create` | GET / POST | Show create form / persist new contact |
| `/edit/{id}` | GET | Show edit form (reuses the create view) |
| `/edit` | POST | Persist edits |
| `/delete/{id}` | GET / POST | Show confirmation / soft-delete |

## Data flow

1. A request hits the `DispatcherServlet` (mapped to `/` in `web.xml`).
2. `ContactController` handles the route. For writes, Spring binds the form to a
   `Contact` and runs Bean Validation (`@Valid`); validation errors re-render the
   form with messages.
3. The controller calls `ContactService`, which delegates to `ContactDAOImpl`.
4. `ContactDAOImpl` runs SQL through `JdbcTemplate`; reads are mapped back to
   `Contact` objects via `ContactRowMapper` / `ContactExtractor`.
5. The controller returns a JSP view name (resolved as `/jsp/<name>.jsp`), or a
   `redirect:/` after a successful write (post/redirect/get).

### Persistence model

- Two tables: **`person`** (name, email, `status_id`, `address_id` FK) and
  **`address`** (street, city, state, ZIP). Schema in
  [`contactmanager.sql`](../contactmanager/contactmanager.sql).
- A `Contact` is a denormalized view of one `person` joined to its `address`.
- **Soft delete**: `status_id` distinguishes active (`1`) from deleted (`2`).
  Delete flips the status; it does not remove rows. All reads filter to active.
- Create inserts the `address` first (retrieving the generated id via a Spring
  `KeyHolder`) then the `person`.

## External integrations

- **Database.** By default the app runs an **embedded in-memory H2** database
  (`jdbc:embedded-database`), which loads `schema.sql` and `data.sql` from the
  classpath on startup — no external service required. **PostgreSQL** (via
  `DriverManagerDataSource`, JDBC driver 42.7.7) is an opt-in alternative,
  configured as a commented bean in
  [`contactmanager-dispatcher-servlet.xml`](../contactmanager/src/main/webapp/WEB-INF/contactmanager-dispatcher-servlet.xml).
- The DAO SQL is kept portable across both engines: `create()` uses a Spring
  `KeyHolder` for the generated key rather than PostgreSQL's `RETURNING`.
- **Front-end CDNs.** `layout.tag` pulls Font Awesome 4.2 and Google Fonts
  (Lato, Montserrat) from public CDNs for the themed UI. These are presentational
  only; with the CDNs unreachable the app still functions (icons/custom fonts
  degrade to system defaults).
- No other network services, message queues, caches, or third-party APIs.

## Deployment architecture

- Packaged as a **WAR** (`target/contactmanager.war`).
- For local development, the `jetty-maven-plugin` (Jetty 10) runs the app via
  `mvn jetty:run` on port `8081` at context path `/contactmanager`.
- The WAR targets the `javax.*` servlet namespace (Servlet 2.4 `web.xml`), so it
  deploys to Jakarta EE 8–era containers (e.g. Tomcat 9). It will **not** run on
  Jakarta EE 9+ containers (Tomcat 10+, Jetty 12) without the namespace migration.
- No containerization, CI/CD, or environment-specific config exists yet.

## Important design decisions

- **Layered Spring MVC with JdbcTemplate** rather than an ORM — direct SQL,
  minimal abstraction, appropriate for a small CRUD scope.
- **Soft deletes** preserve history and keep referential integrity simple.
- **Flattened `Contact` domain object** keeps the form and views simple by hiding
  the person/address split from the presentation layer.
- **Reused create/edit view** (`create.jsp`) driven by model attributes
  (`formAction`, `contactActionDisplay`) to avoid duplicate templates.
- **XML-based Spring configuration** (no Java config / Spring Boot).

## Technical constraints

- Tied to the `javax.*` namespace and Servlet 2.4 descriptor; bound to
  Spring 5.x until the Jakarta migration is undertaken.
- Single-address-per-contact data model.
- The optional PostgreSQL path requires the schema to be provisioned manually
  (`contactmanager.sql`) before the app runs; the default H2 path is automatic.

## Known architectural debt

- **No transactions.** Create and update each perform two writes (`address` +
  `person`) with no surrounding transaction, so a partial failure leaves
  inconsistent data. The intended fix is `@Transactional` at the service layer
  (TODOs are noted in `ContactDAOImpl`).
- **SQL injection risk.** `getContact`, `getContacts`, `update`, and `delete` in
  `ContactDAOImpl` concatenate values (the `id`, status constants) directly into
  SQL strings instead of binding parameters. Reads/deletes should use bound
  parameters like the create path already does.
- **Hardcoded configuration.** DB credentials live in committed XML rather than
  environment/properties files.
- **No automated tests** at any layer.
- **No schema migration tooling** (Flyway/Liquibase); schema lives in a static
  SQL dump.
- **Aging descriptors.** Servlet 2.4 `web.xml` and `javax.*` namespace predate
  the rest of the modernized stack.
- **`@SessionAttributes` is declared empty** on the controller with no apparent
  effect — likely vestigial.
