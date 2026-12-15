# Profile: TypeScript / Node

A Fieldkit profile for TypeScript services on Node, the server half of full-stack TypeScript: a map of current options and the stack-specific practices each phase adds. It informs choices; it does not make them. Pair it with `typescript-react.md` for the client. Tags are defined in `standards/index.md`.

## How to use

- **Existing project:** its dependencies, agent context file, and ADRs decide. Use the landscape to place what it uses and spot legacy.
- **New service or capability:** start from Default options, weigh them against constraints, and record the choice in the agent context file or an ADR.
- **New dependency:** apply the dependency criteria in (`standards/3-plan.md` §3.1) plus the checks below.
- **Build level:** practices apply at the build level the item set (`SKILL.md` § Depth and build). At minimal: one package, layers as folders, no workspace split, no queue, no realtime, no generated client. Hardening, the error contract, and auth tests apply at every level once a service is reachable from a network.

## Status

| Status | Meaning |
|---|---|
| Default | Modern, widely adopted, strong fit; a sound starting point |
| Established | Mature and common; keep where present |
| Niche | Best for a specific need |
| Emerging | Gaining adoption; adopt with an exit path |
| Legacy | Deprecated or superseded; do not introduce; migrate when the work touches it |

Rows are ordered by status. Statuses are as of 2026-11, checked against npm downloads and registry metadata, release notes, and State of JS 2025; re-check Emerging and Legacy before relying on them.

## Dependency checks

| Check | Question |
|---|---|
| Types | First-party types, good inference, strict-mode clean, no casts needed at the call site? |
| Platform | ESM, current Node LTS, and the chosen framework's plugin model compatible? |
| Native code | Prebuilt binaries for every deploy target, or a pure-JS fallback? |
| Security | Advisory history, maintainer count, install scripts, and `npm audit --omit=dev` clean? |
| Adoption | Download trend and survey standing rising or falling; releases in the last six months? |
| Exit | Removable, or wrappable behind a thin project interface (e.g., a repository or `can()`)? |

## Landscape

### Runtime and toolchain

| Option | Status | Notes |
|---|---|---|
| Node active LTS | Default | 26 is active LTS from 2026-10-28 to 2029-04-30; 24 is in maintenance until 2028-04-30; 22 ends 2027-04-30. Move once dependencies support the new line |
| `engines.node` with a matching `@types/node` major | Default | Keeps editor APIs in line with the runtime |
| mise (runtimes, env, tasks) | Default | Pins Node, holds non-secret env, defines tasks; secrets in a gitignored `mise.local.toml` |
| `tsx` | Default | Runs TypeScript in dev, watch, and scripts, including `paths` and non-erasable syntax |
| `tsc --noEmit` | Default | Type checking stays separate from running |
| pnpm | Default | Same as `typescript-react.md` |
| Docker Compose for local services | Default | Bind ports to 127.0.0.1, add healthchecks, start with `--wait` |
| npm | Established | Universal and built in; same standing as npm workspaces in `typescript-react.md` |
| Node native type stripping | Established | Stable since Node 24.12; erasable syntax only (set `erasableSyntaxOnly`), no `paths` or enums. Enough for scripts and simple services |
| Bun, Deno | Emerging | Alternative runtimes; check framework, driver, and native-module compatibility |

### HTTP framework

| Option | Status | Notes |
|---|---|---|
| Fastify 5 | Default | Node servers: schema-driven validation, encapsulated plugins, `inject()` testing, built-in pino logging |
| `fastify-type-provider-zod` | Default | With Fastify; Zod schemas type handlers and feed OpenAPI |
| Hono | Default | Edge or multi-runtime services; web-standard handlers |
| Express 5 | Established | Most used; weaker typing and validation story |
| NestJS | Established | Decorator-based DI framework; heavier, suits large teams already on it |
| Koa 3 | Established | Maintained middleware framework; small ecosystem for new work |
| hapi | Niche | Maintained, configuration-centric; mostly existing apps |
| Restify | Niche | Low adoption; not a pick for new work |

### Validation, contracts, and clients

| Option | Status | Notes |
|---|---|---|
| Zod 4 | Default | `z.strictObject`, `z.uuid`, `z.iso.datetime`, `z.stringbool`, `.meta({ id })` for named OpenAPI components |
| Code-first OpenAPI (Zod through the type provider into `@fastify/swagger`) | Default | Zod is the source; OpenAPI and JSON Schema are emitted |
| Generated clients (openapi-typescript, orval, Hey API) | Default | Client types and schemas come from the contract, never by hand |
| tRPC, oRPC | Default | TypeScript-only monorepos; skips OpenAPI, poor fit for other clients |
| Spec-first OpenAPI | Established | When the contract is owned outside the server |
| Joi | Established | Common with hapi; prefer Zod in new code |
| class-validator | Established | Common with NestJS; decorator-based |
| AsyncAPI | Emerging | Documents realtime and event channels |
| Yup | Legacy | Same as `typescript-react.md`; superseded by Zod and peers |

### Database, ORM, and migrations

| Option | Status | Notes |
|---|---|---|
| PostgreSQL | Default | Current major |
| Drizzle ORM with drizzle-kit | Default | Schema in TypeScript, SQL-like builder plus raw `sql`, generated SQL migrations that can be read and reviewed |
| node-postgres (`pg`) pool | Default | Default `max` is 10; set `statement_timeout`; end the pool on shutdown |
| UUID v7 ids | Default | Time-ordered, so they double as paging cursors |
| postgres.js | Established | Alternative driver |
| Prisma | Established | Own schema language and migrations; less SQL control |
| Kysely | Established | Typed query builder without a schema layer |
| TypeORM | Established | Revived with 1.0 in 2026; decorator entities; mostly existing apps |
| Sequelize | Legacy | v7 has been alpha for years and the project is seeking maintainers |

### Authentication and authorization

| Option | Status | Notes |
|---|---|---|
| Own sessions: scrypt from `node:crypto`, opaque 256-bit bearer tokens stored only as SHA-256 hashes, DB-backed expiry, logout revokes | Default | First-party APIs with password sign-in; no dependency |
| In-code `can(actor, action, subject)` over DB-backed roles | Default | RBAC first; answer 404, not 403, where a 403 would reveal existence |
| `openid-client` | Default | Sign-in through an identity provider |
| Argon2id (`@node-rs/argon2`) | Default | Alternative password hash; native dependency |
| Better Auth | Default | When needs outgrow own sessions: social sign-in, MFA, passkeys, organizations |
| Passport | Established | Strategy plugins, older style |
| CASL | Established | Swap in behind `can()` once rules grow, including attribute-based ones |
| JWTs as first-party sessions | Niche | Revocation is hard; prefer opaque tokens |
| Lucia | Legacy | Deprecated in 2025; now a learning resource |

### HTTP hardening

| Option | Status | Notes |
|---|---|---|
| `@fastify/helmet` | Default | Security headers |
| `@fastify/rate-limit` | Default | A global limit plus stricter per-route limits on sign-in |
| `@fastify/cors` | Default | Explicit origin allowlist from config; none by default |
| Server limits | Default | `bodyLimit`, `requestTimeout`, and DB `statement_timeout`, each set deliberately |
| `trustProxy` from config | Default | Off unless behind a known proxy |
| pino redaction | Default | Redact `authorization`, cookies, and secrets |

### Errors, config, and observability

| Option | Status | Notes |
|---|---|---|
| Problem details (RFC 9457, `application/problem+json`) | Default | One mapper for every error, including 404 and the framework's own 4xx |
| Zod-validated config loaded at boot | Default | Fail fast on missing or malformed env |
| Node `--env-file` or mise env | Default | In place of dotenv |
| pino | Default | Structured logs; built into Fastify |
| OpenTelemetry Node SDK | Default | Traces and metrics once more than one service or instance matters |
| dotenv | Established | Keep where present |

### Testing

| Option | Status | Notes |
|---|---|---|
| Vitest | Default | Same as `typescript-react.md` |
| `fastify.inject()` | Default | HTTP tests without a socket |
| PGlite with the real migration files | Default | Fast in-process Postgres for tests; not for production |
| Testcontainers | Default | Real Postgres where PGlite differs (extensions, performance) |
| supertest | Established | HTTP tests where `inject()` is unavailable |
| Jest | Established | Same as `typescript-react.md` |

### Jobs, realtime, and messaging

| Option | Status | Notes |
|---|---|---|
| Postgres-backed jobs (pg-boss, graphile-worker) | Default | A queue without new infrastructure |
| Polling list endpoints from the client | Default | First answer to "live" data; no server change |
| Server-Sent Events with Postgres `LISTEN/NOTIFY` | Default | One-way push; simplest server side |
| WebSockets (`ws`, `@fastify/websocket`) | Established | Two-way sync; needs a protocol, tickets, Origin checks, limits, and resync |
| Transactional outbox | Established | Reliable events from the same transaction as the write |
| Redis, NATS fan-out | Niche | Only once there are several instances |

### Lint, format, and architecture rules

| Option | Status | Notes |
|---|---|---|
| Biome; ESLint 9 with typescript-eslint; knip; lefthook | Default | Same as `typescript-react.md` |
| dependency-cruiser, `eslint-plugin-boundaries` | Default | Enforce layer import direction in CI |

## Practices by phase

Stack-specific additions to the `standards/` phase files.

### 1. Init

| Practice | Tags |
|---|---|
| Pin Node with mise, and set `engines` and `@types/node` to the same major | `Development` |
| Expose `setup`, `db:up`, `db:generate`, `db:migrate`, `db:check`, `dev`, `typecheck`, `test`, `audit`, and a combined `check` | `Development` · `Operations` |
| Use a strict `tsconfig` (see `typescript-react.md` § Language and types) with `noEmit`, plus `erasableSyntaxOnly` if Node runs the source directly | `Development` |
| Keep secrets out of the repo: a gitignored `mise.local.toml` or the platform's secret store, and a committed env example | `Security` |
| Record the chosen library per landscape category in the agent context file | `AI` · `Docs` |

### 2. Intake

| Practice | Tags |
|---|---|
| For each endpoint, list the actor, the permission it needs, and who owns the data | `Security` · `Architecture` |
| State load and connection assumptions: pool size times instances must fit Postgres `max_connections` | `Performance` |
| For edge or serverless code, list platform quotas (requests, CPU time, subrequests) as requirements | `Performance` |

### 3. Plan

| Practice | Tags |
|---|---|
| Fix the layer map and its import direction (below) | `Architecture` |
| Use one schema per boundary and infer types from it: Zod for payloads and config, the DB schema for tables, model constants for both (e.g., a `pgEnum` built from the model's `ROLES`) | `Architecture` · `Data` |
| Keep the DB schema apart from API types: repositories return model types, and hand-written functions map them to DTOs | `Architecture` |
| Decide the error contract, paging style (opaque cursors, fetch limit + 1), id format, and auth model (sessions or tokens, where roles live) | `Architecture` |
| Plan each table change as a migration, with how its SQL will be reviewed and whether old code can run against it | `Data` |
| Tier every element (now, next, later) so cuts are decided before the work starts | `Product` |

Layer map: dependencies point inward only, api → app → store and platform → model. Model imports nothing from the project.

| Layer | Holds | Never holds | Tested by |
|---|---|---|---|
| model | Types, constants, invariants and rules (e.g., `canMoveTo`), pure model utilities | I/O, framework, DB, or HTTP types | Plain unit tests |
| platform | Config, the domain error type, crypto, authorization (`can`, `assertCan`), logging setup | Business workflows | Unit tests |
| store | DB schema, migrations, repository interfaces and implementations, transactions | HTTP concerns, authorization decisions | Integration tests on PGlite or Postgres |
| app | One function per use case: authorize, apply model rules, call repositories, map to DTOs; a context carries repositories and the actor | Request parsing, SQL | Tests with real repositories on PGlite, or fakes |
| api | Routes, request and response schemas, the auth hook, error-to-problem mapping | Business rules | `inject()` HTTP tests |
| composition root | `buildApp({ repos, config })` wires everything; `server.ts` owns the pool, listen, and graceful shutdown | Logic | API tests through `buildApp` |

### 4. Implement

| Practice | Tags |
|---|---|
| No `as`, `as unknown as`, `any`, or `@ts-ignore`; narrow unknown values with a schema, including headers such as `Authorization`. A framework decorator can stay typed through a getter backed by a `WeakMap` | `Development` · `Quality` |
| Throw the domain error type from model and app code; map errors to problem details once, in the api layer | `Development` |
| Keep sign-in constant-time with a dummy hash for unknown users, one message for both failures, and a strict rate limit | `Security` |
| Keep transactions in the store layer; repositories return model types, not rows | `Development` · `Data` |
| Set body limits, request timeouts, and statement timeouts; bound every input (lengths, counts, ranges) and reject unknown keys | `Security` · `Performance` |
| Shut down gracefully: on SIGTERM and SIGINT, close the server, then end the pool | `Operations` |
| Keep edge handlers framework-light: validate with the shared schema, set CORS explicitly, log structured errors | `Development` · `Security` |
| Build tests on shared helpers (e.g., `createTestDb`, `seedUser`, `buildTestApp`, `signIn`), and keep a security suite: enumeration-safe sign-in, rate limits, malformed and expired tokens, logout revocation, headers, and 400, 413, and 404 as problem details | `Testing` · `Security` |

### 5. Inspect

| Practice | Tags |
|---|---|
| Flag casts, `any`, and `@ts-ignore` or `@ts-expect-error` in the diff as blocking | `Development` · `Quality` |
| Check `db:check` passes and the generated migration SQL has been read | `Data` |
| Check layer direction with the architecture rules | `Architecture` · `Quality` |
| Check every new route has auth tests (401, 403 or 404) and bounded inputs | `Security` · `Testing` |
| Check `npm audit --omit=dev` is clean and logs redact credentials | `Security` |

### 6. Integrate

| Practice | Tags |
|---|---|
| Run migrations before new code serves traffic, and keep each one compatible with the code still running | `Data` · `Operations` |
| After edge or serverless deploys, check the platform's quota meters | `Performance` · `Operations` |
| Batch routine dependency updates behind `check` | `Process` |

## References

| Source | Use |
|---|---|
| Node.js release schedule (`nodejs/Release`) | LTS lines and end-of-life dates |
| Node.js TypeScript docs | What type stripping runs and refuses |
| Fastify docs: type providers, encapsulation, testing with `inject` | Framework practice |
| Zod 4 docs | Schemas, metadata, JSON Schema output |
| Drizzle ORM and drizzle-kit docs | Schema, queries, migrations |
| RFC 9457 | Problem details for HTTP APIs |
| OWASP ASVS; OWASP cheat sheets for password storage, session management, and authentication | Security requirements and checks |
| PostgreSQL docs: `statement_timeout`, `LISTEN/NOTIFY`, connection limits | Database behaviour |
| mise docs | Runtimes, env, and tasks |
| State of JS (back-end section); npm download trends | Checking landscape status |
