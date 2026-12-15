# Profile: TypeScript / React

A Fieldkit profile for TypeScript and React front ends: a map of current options and the stack-specific practices each phase adds. It informs choices; it does not make them. Where the front end meets a server, it works through the API contract and holds whatever the server's language or platform; for a TypeScript server, see `typescript-node.md`. Tags are defined in `standards/index.md`.

## How to use

- **Existing project:** its dependencies, agent context file, and ADRs decide. Use the landscape to place what it uses and spot legacy.
- **New project or capability:** start from Default options, weigh them against constraints, and record the choice in the agent context file or an ADR.
- **New dependency:** apply the dependency criteria in (`standards/3-plan.md` §3.1) plus the checks below.
- **Build level:** practices apply at the build level the item set (`SKILL.md` § Depth and build). At minimal, take only what the code needs: no workspace split, store, router, or design-token layer before there is a second use.

## Status

| Status | Meaning |
|---|---|
| Default | Modern, widely adopted, strong fit; a sound starting point |
| Established | Mature and common; keep where present |
| Niche | Best for a specific need |
| Emerging | Gaining adoption; adopt with an exit path |
| Legacy | Deprecated or superseded; do not introduce; migrate when the work touches it |

Rows are ordered by status. Statuses are as of 2026-09; re-check Emerging and Legacy before relying on them.

## Dependency checks

| Check | Question |
|---|---|
| Types | First-party types, good inference, strict-mode clean? |
| Platform | ESM, React 19, and Server Components compatible where relevant? |
| Adoption | Download trend and survey standing (State of JS, State of React) rising or falling? |
| Accessibility | For UI, follows WAI-ARIA APG with keyboard and screen-reader support? |
| Exit | Removable, or wrappable behind a thin project interface? |

## Landscape

### Language and types

| Option | Status | Notes |
|---|---|---|
| TypeScript, `strict` | Default | Add `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes`, `verbatimModuleSyntax` where the codebase allows |
| Schema-inferred types (Zod, Valibot, ArkType) | Default | One source of truth for runtime validation and static types |
| JavaScript, with JSDoc types for checking | Niche | Small scripts and gradual migration |
| Standard Schema interface | Emerging | Lets forms, routers, and APIs accept any compliant validator |
| PropTypes | Legacy | Replaced by TypeScript; removed from React 19 function components |

### Toolchain, packages, and monorepos

| Option | Status | Notes |
|---|---|---|
| mise (runtimes and tasks) | Default | One file pins runtimes and defines tasks for people, CI, and agents |
| pnpm | Default | Fast, strict, disk-efficient workspaces |
| npm workspaces | Established | Universal and built in |
| Makefiles as task entry | Established | Common in polyglot repos |
| Yarn (Berry) | Established | Plug'n'Play or node_modules modes |
| Turborepo, Nx | Established | Worth it once remote caching or a large package graph pays for it |
| Volta, nvm, asdf | Established | Runtime pinning without task running |
| Bun | Emerging | Runtime, package manager, bundler, and test runner in one |

### Build and bundling

| Option | Status | Notes |
|---|---|---|
| Vite | Default | Dev server and production builds; the base for most modern frameworks |
| tsup, tsdown | Default | Library builds |
| `tsc --noEmit` | Default | Type checking stays separate from transpiling |
| Metro | Default | React Native bundler |
| esbuild, SWC | Established | Fast transpilers inside other tools and test runners |
| webpack | Established | Large existing apps and Module Federation; not a first pick for new work |
| Rolldown, Rspack | Emerging | Rust bundlers; Rspack is a near drop-in replacement for webpack |
| Babel | Legacy | For TypeScript transpiling; keep only for plugins with no SWC or Vite equivalent |

### Frameworks and rendering

| Option | Status | Notes |
|---|---|---|
| React 19 | Default | Actions, `use`, form actions, ref as a prop |
| React Compiler | Default | Automatic memoization; reduces hand-written `useMemo` and `useCallback` |
| Vite SPA | Default | Apps behind login, dashboards, tools |
| Next.js (App Router) | Established | Server Components, streaming, full-stack on one host |
| React Router 7 (framework mode) | Established | Successor to Remix; SSR with loaders and actions |
| Astro | Niche | Content sites with islands of React |
| TanStack Start | Emerging | Full-stack, type-safe, built on TanStack Router |
| Class components | Legacy | Keep only for error boundaries or until touched |

### Routing

| Option | Status | Notes |
|---|---|---|
| React Router 6 and 7 | Default | Most widely used; data APIs and framework mode |
| TanStack Router | Default | Fully typed routes and search params with schema validation |
| Next.js file routing | Established | When using Next.js |
| React Router 5 | Legacy | Migrate through the v5 compatibility package to v6 and then v7 |

### Server state and data fetching

| Option | Status | Notes |
|---|---|---|
| TanStack Query | Default | Caching, invalidation, optimistic updates, retries |
| Typed API clients (openapi-typescript, orval) | Default | Generated from the API contract (OpenAPI, GraphQL schema), whatever the server's language; never hand-written |
| Apollo Client, urql | Established | GraphQL clients; pair with GraphQL Code Generator |
| SWR | Established | Lighter cache-and-revalidate |
| RTK Query | Established | When the app already uses Redux Toolkit |
| Relay | Niche | Large GraphQL apps with fragment colocation |
| Fetching in `useEffect` without a cache layer | Legacy | Races, waterfalls, no deduplication; move to a query library or framework loaders |

### Client state

| Option | Status | Notes |
|---|---|---|
| Local state, `useReducer`, context | Default | First choice; most global-state needs turn out to be URL, server, or form state |
| Zustand | Default | Small, hook-based stores |
| Redux Toolkit | Established | Large apps with complex shared state and devtools needs |
| Jotai | Established | Atomic state |
| MobX | Established | Observable state |
| XState | Niche | Explicit state machines for complex flows |
| RxJS | Niche | Event-stream heavy domains |
| TanStack Store | Emerging | Framework-agnostic store behind the TanStack libraries |
| Redux with `react-redux`, reselect, thunks (hand-written) | Legacy | Common in older large apps; move slices to Redux Toolkit when touched |
| Immutable.js | Legacy | Superseded by plain objects with Immer or structural sharing |

### Forms and validation

| Option | Status | Notes |
|---|---|---|
| React Hook Form | Default | Most adopted; uncontrolled by default |
| TanStack Form | Default | Fully typed, framework-agnostic, Standard Schema validators |
| React 19 form actions | Default | Simple forms, progressive enhancement |
| Zod | Default | Most adopted schema library |
| Valibot, ArkType | Established | Smaller bundles or faster validation |
| Yup | Legacy | Superseded by Zod and peers |
| Formik | Legacy | Largely unmaintained |

### UI primitives and components

| Option | Status | Notes |
|---|---|---|
| Base UI | Default | Headless and unstyled; successor effort from the Radix and MUI teams |
| React Aria | Default | Strongest accessibility and internationalization behavior |
| Floating UI | Default | Positioning for popovers, tooltips, menus |
| Downshift, React Aria combobox, Base UI combobox | Default | Accessible select and autocomplete |
| Radix Primitives | Established | Widely used headless primitives |
| shadcn/ui | Established | Copy-in components over Radix or Base UI with Tailwind |
| MUI, Mantine, Chakra | Established | Full component suites with their own design language |
| react-select | Established | Feature-rich select; check accessibility and bundle cost |
| In-house design system packages | Established | Follow the system's contribution rules |
| React Bootstrap | Legacy | Tied to Bootstrap's CSS; migrate toward headless primitives |
| Tippy.js | Legacy | Superseded by Floating UI |

### Styling

| Option | Status | Notes |
|---|---|---|
| CSS Modules with custom properties | Default | Modern CSS (nesting, cascade layers, container queries, `:has()`), no runtime cost |
| Tailwind CSS 4 | Default | Most adopted utility approach; CSS-first configuration |
| `clsx`, `classnames` | Default | Conditional class names |
| Stylelint | Default | CSS linting where Biome's CSS support is not enough |
| Zero-runtime CSS-in-TS (vanilla-extract, Panda CSS, StyleX) | Established | Typed styles compiled to static CSS |
| Sass / SCSS | Established | Still common; native CSS now covers nesting and variables |
| styled-components, Emotion (runtime CSS-in-JS) | Legacy | styled-components is in maintenance mode; runtime cost and poor fit with Server Components |

### Design tokens and theming

| Option | Status | Notes |
|---|---|---|
| CSS custom properties with primitive and semantic layers | Default | Themes override semantic tokens only |
| W3C Design Tokens (DTCG) format, Style Dictionary | Default | When tokens feed several platforms |
| OKLCH color | Default | Perceptually even ramps and predictable contrast |
| `prefers-color-scheme` with a pre-paint theme script | Default | Avoids a flash of the wrong theme |
| CSS variable ponyfills | Legacy | Unneeded on supported browsers |

### Icons

| Option | Status | Notes |
|---|---|---|
| Lucide | Default | Consistent, tree-shakeable |
| Iconify | Established | Many sets through one API |
| Material Design Icons (`@mdi/js`) | Established | Large set; import path data through a wrapper rather than a React component package |
| In-house icon sets | Established | Follow the design system |

### Motion

| Option | Status | Notes |
|---|---|---|
| CSS transitions and the View Transitions API | Default | Simple state changes and page transitions |
| Motion (`motion/react`) | Default | Layout and gesture animation; lazy-load features to control bundle size |
| React Spring | Established | Physics-based animation |
| AutoAnimate | Niche | Zero-config list transitions |

### Drag and drop

| Option | Status | Notes |
|---|---|---|
| Pragmatic drag and drop | Default | Framework-agnostic, small, native-DnD based |
| dnd-kit | Default | React-first, sortable presets, strong accessibility options |
| react-beautiful-dnd | Legacy | Deprecated; migrate to Pragmatic drag and drop or dnd-kit |
| react-dnd | Legacy | Low activity |

### Tables, lists, and virtualization

| Option | Status | Notes |
|---|---|---|
| TanStack Table | Default | Headless table logic |
| TanStack Virtual | Default | Headless virtualization for lists and grids |
| react-window | Established | Simple fixed or variable lists |
| AG Grid | Niche | Spreadsheet-grade enterprise grids |
| react-virtualized | Legacy | Superseded by react-window and TanStack Virtual |

### Internationalization

| Option | Status | Notes |
|---|---|---|
| `Intl` APIs (dates, numbers, plurals, relative time, lists) | Default | Native formatting; polyfill only for unsupported targets |
| FormatJS (`react-intl`) | Default | ICU MessageFormat with CLI extraction and lint rules |
| i18next (`react-i18next`) | Established | Large plugin ecosystem |
| Lingui, Paraglide | Emerging | Compile-time extraction and small runtimes |

### Dates and time

| Option | Status | Notes |
|---|---|---|
| date-fns | Default | Functional and tree-shakeable |
| Luxon | Established | Time zones and `Intl` integration |
| Day.js | Established | Small Moment-compatible API |
| chrono-node | Niche | Natural-language date parsing |
| Temporal (native or polyfill) | Emerging | The standard date-time API; prefer it where supported |
| Moment, moment-timezone | Legacy | In maintenance mode; migrate to Luxon, date-fns, or Temporal |

### Utilities

| Option | Status | Notes |
|---|---|---|
| Native JavaScript (`structuredClone`, `Object.groupBy`, `Array` methods, `AbortController`) | Default | Check Baseline before adding a utility |
| es-toolkit | Default | Modern, typed, tree-shakeable Lodash replacement |
| p-queue, p-limit | Niche | Concurrency control |
| Lodash | Legacy | Import per function if kept; prefer native or es-toolkit in new code |

### Content, rich text, and code

| Option | Status | Notes |
|---|---|---|
| TipTap | Default | Headless editor on ProseMirror with an extension model |
| unified (remark, rehype) | Default | Markdown pipelines with plugins and sanitization |
| Shiki | Default | Syntax highlighting with editor-grade grammars |
| Lexical | Established | Meta's editor framework |
| marked, markdown-it | Established | Fast Markdown to HTML; sanitize the output |
| highlight.js, Prism | Established | Lighter highlighting |

### Charts and visualization

| Option | Status | Notes |
|---|---|---|
| Recharts, Visx, Nivo | Default | React-native chart components or primitives |
| ECharts | Established | Large datasets and many chart types |
| D3 | Established | Low-level scales, shapes, and geo; pair with React for rendering |
| Chart.js | Established | Canvas charts with a simple API |

### Testing

| Option | Status | Notes |
|---|---|---|
| Vitest | Default | Vite-native, Jest-compatible API, browser mode |
| React Testing Library, `user-event`, `jest-dom` | Default | Query by role and label; test what users do |
| Playwright | Default | Cross-browser E2E, tracing, component testing, `@axe-core/playwright` |
| MSW | Default | Network-level API mocking for tests and development |
| axe-core, `jest-axe`, `vitest-axe` | Default | Automated accessibility checks |
| Storybook | Default | Component workshop, interaction and visual tests |
| Console-error gates (e.g., fail-on-console) | Default | Unexpected console errors fail tests |
| Jest | Established | Keep where it exists; Vitest is the usual migration target |
| Cypress | Established | Mature E2E with strong developer experience; large existing suites |
| fetch-mock | Established | Fetch-level mocking where MSW is not in place |
| Enzyme | Legacy | Unmaintained and incompatible with modern React; migrate to Testing Library |
| `react-test-renderer`, `@testing-library/react-hooks` | Legacy | Deprecated; use Testing Library and its `renderHook` |

### Lint, format, and hooks

| Option | Status | Notes |
|---|---|---|
| Biome | Default | One fast tool for lint, format, and import sorting |
| ESLint 9 flat config with typescript-eslint | Default | Largest plugin ecosystem: React Hooks, jsx-a11y, Playwright, FormatJS |
| knip | Default | Unused files, exports, and dependencies |
| lefthook, lint-staged | Default | Git hooks |
| Prettier | Established | Formatting where Biome is not used |
| husky | Established | Git hooks |
| Oxlint | Emerging | Very fast linter, often run alongside ESLint |
| ESLint legacy config, `babel-eslint` | Legacy | Migrate to flat config and typescript-eslint |

### Mobile

| Option | Status | Notes |
|---|---|---|
| React Native with Expo | Default | Managed builds, updates, and native modules |
| Bottom sheets, safe-area, gesture libraries | Default | Platform-correct interaction |
| WatermelonDB | Niche | Offline-first local database |

### Browser storage and observability

| Option | Status | Notes |
|---|---|---|
| IndexedDB through idb-keyval or Dexie | Default | Structured client storage |
| `web-vitals` and OpenTelemetry browser SDK | Default | Field performance and traces |
| Privacy-preserving analytics (e.g., Plausible, Umami) | Default | No cookies, no personal data |
| Sentry | Established | Error tracking with source maps and replay |
| Customer data platforms (e.g., RudderStack, Segment) | Established | Product analytics pipelines; mind consent |
| localForage | Legacy | Low activity; prefer idb-keyval or Dexie |

## Practices by phase

Stack-specific additions to the `standards/` phase files.

### 1. Init

| Practice | Tags |
|---|---|
| Pin Node and the package manager (e.g., `mise.toml`, `.nvmrc`, `packageManager`), and expose `dev`, `build`, `test`, `test:e2e`, `lint`, `format`, `typecheck`, and a combined `check` | `Development` |
| With more than one deployable, separate deployables (e.g., `apps/*`) from shared code (e.g., `packages/*`), each with a `tsconfig.json` extending a strict root base | `Development` |
| Keep one lint and format configuration per repository | `Quality` |
| Treat any public-prefixed variable (`VITE_`, `NEXT_PUBLIC_`) as public; never put credentials in one | `Security` |
| Record the chosen library per landscape category in the agent context file | `AI` · `Docs` |

### 2. Intake

| Practice | Tags |
|---|---|
| Classify each piece of new state by owner (URL, server cache, form, or local) before anyone proposes a global store | `Architecture` |

### 3. Plan

| Practice | Tags |
|---|---|
| Design routes and search-param schemas first; a feature is usually a route plus a schema, not a new store | `Architecture` |
| Define query keys through a typed factory per domain; decide invalidation with each mutation | `Architecture` |
| Treat the API contract as the shared source between client and server: generate client types and response schemas from it, and raise contract changes with the server's owners rather than patching around them | `Architecture` |
| Use one schema per client boundary (API responses, route params, forms, config, frontmatter) and infer types from it | `Architecture` |
| Model variants as discriminated unions on a `kind` field so additions are exhaustively checked | `Architecture` |
| Give each element one transform owner (drag library during drag, animation library after drop) | `Architecture` |
| Plan lazy routes, deferred heavy features, and per-function imports against the bundle budget | `Performance` |
| Decide E2E authentication up front: seeded sessions for automated runs, a manual check of the real sign-in per release | `Testing` |
| Keep secrets server-side; a single-page app uses PKCE and holds no client secret | `Security` |

### 4. Implement

| Practice | Tags |
|---|---|
| Follow the Rules of React: pure render, top-level hooks, effects only to sync with external systems, always cleaned up | `Development` |
| Derive instead of syncing: no effect that copies props or fetched data into state | `Development` |
| Wrap every React or library hook (`useState`, `useEffect`, `useQuery`, …) in a purpose-named custom hook rather than calling it inline in a component | `Development` · `Quality` |
| Read server data through query hooks where it is used, not by prop-drilling | `Development` |
| Use optimistic mutations with rollback, and surface stale-write conflicts (e.g., HTTP 409) | `Development` |
| Validate forms with the shared schema; read and write search params through the router's typed API | `Development` |
| Scope styles to components, reference semantic tokens by name, and style headless component state through its data attributes | `Development` · `UX` |
| Import icons through one wrapper that requires a label or marks the icon decorative | `Accessibility` |
| Respect reduced motion in both CSS and the animation library | `Accessibility` |
| Use `import type`, named exports from shared packages, and barrel files only for intended public surfaces | `Development` |
| No `any`, `as unknown as`, or `@ts-ignore` to get past a type mismatch; fix the types instead | `Development` · `Quality` |
| Test hooks with `renderHook`; give each query test a fresh client with retries off; give router tests memory history and assert typed params | `Testing` |

### 5. Inspect

| Practice | Tags |
|---|---|
| Lint for unused imports, exhaustive hook dependencies, explicit `any`, and accessibility | `Quality` · `Accessibility` |
| Challenge each new `useState`, store field, or context against URL, server, and form state | `Architecture` |
| Check each effect is justified, has complete dependencies, and syncs no data | `Development` |
| Flag components that call React or library hooks directly instead of a purpose-named custom hook | `Development` · `Quality` |
| Check query keys come from the factory, invalidation is set, and loading and error states render | `Development` |
| Check for `any`, unexplained non-null assertions, and types duplicated from schemas | `Development` |
| Flag `any`, `as unknown as`, and `@ts-ignore`/`@ts-expect-error` in the diff as blocking | `Development` · `Quality` |

### 6. Integrate

| Practice | Tags |
|---|---|
| Name the workspace in commit scopes (e.g., `feat(web):`, `fix(ui):`) | `Process` |
| Batch routine dependency updates; update exact pins deliberately, with a visual check | `Process` |

## References

| Source | Use |
|---|---|
| react.dev, including Rules of React and "You Might Not Need an Effect" | Canonical React guidance |
| TypeScript Handbook and TSConfig reference | Language and compiler options |
| TC39 proposals (e.g., Temporal) | What the language is adding |
| web.dev (Core Web Vitals) and Web Platform Baseline | Performance targets and browser support |
| WAI-ARIA Authoring Practices Guide | Accessible widget patterns |
| Testing Library guiding principles; the Testing Trophy | Frontend test strategy |
| State of JS and State of React surveys; npm download trends | Checking landscape status |
| Bulletproof React | A reference project structure |
