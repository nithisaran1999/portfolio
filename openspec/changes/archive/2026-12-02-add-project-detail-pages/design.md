# Design

## Context

The portfolio is a static Astro site with two thin home-page route wrappers, a shared `Layout`, and bilingual content in `src/data/site.ts` and `src/i18n/ui.ts`. All six projects currently lack identifiers suitable for URLs. Project cards own their rendering, while `Header` assumes home-page fragment links and locale switches to `/` or `/th/`. See `proposal.md` for motivation and `specs/project-details/spec.md` for observable requirements.

## Goals / Non-Goals

**Goals:**

- Keep one typed project collection as the source for cards and detail routes.
- Generate explicit static URLs with thin Astro route wrappers and reusable detail markup.
- Make URL construction and locale-aware navigation consistent without adding a routing library.
- Reuse the existing layout, theme, motion preferences, typography, and responsive styling.

**Non-Goals:**

- Do not introduce Astro content collections, a CMS, a backend, or client-side routing.
- Do not create a custom 404 page, redirects, canonical URL changes, or new metadata infrastructure.
- Do not duplicate project copy across route files or expand project claims beyond existing data.

## Decisions

### 1. Add explicit slugs to the existing project model

Extend `Project` with a required `slug` and assign short, readable, unique kebab-case values to all six entries. Use those values directly in `getStaticPaths`; do not derive slugs from localized titles, which would make URLs change when copy changes.

**Alternative considered:** Auto-generating slugs from English titles. Rejected because titles are long and editorial changes would silently break published URLs.

### 2. Use two static dynamic routes and one shared detail component

Add `src/pages/projects/[slug].astro` and `src/pages/th/projects/[slug].astro`. Each route maps the existing `projects` collection into static paths and passes the selected project and fixed language to a shared `ProjectDetail` component. Unknown slugs receive no generated path and therefore use normal static-host not-found handling.

**Alternative considered:** Separate hand-authored pages per project. Rejected because twelve copies would drift and duplicate content. A single catch-all locale route was also rejected because the existing `/` and `/th/` structure is already explicit and simple.

### 3. Centralize localized URL construction

Add small route helpers for localized home paths, project paths, and home-section fragments. Use them in project cards, detail pages, and `Header` so trailing slashes and the Thai prefix remain consistent. Keep home-page navigation as local fragments; prefix fragments with the localized home path only on detail pages.

**Alternative considered:** Repeating string interpolation in each component. Rejected because card links, back links, and locale links must agree exactly across both locales.

### 4. Pass project context through the shared layout

Extend `Layout` and `Header` with optional project context. When present, desktop and mobile language controls link to the same slug in the other locale, and header section links target the localized home page. When absent, preserve existing home-page locale and fragment behavior, including hash preservation. Do not append the current fragment when switching between project pages.

**Alternative considered:** Infer project context from `Astro.url` inside `Header`. Rejected because explicit props are easier to type, test, and reason about than pathname parsing in a shared component.

### 5. Render detail pages from current data and shared UI strings

Build a semantic detail view with one `h1`, a back-to-projects link, existing logo or icon and tag, localized title and description, technology list, and optional live-demo/source actions. Pass localized project title and description into the existing `Layout` metadata props. Add only necessary interface strings to `ui.en` and `ui.th`.

Reuse existing surface, border, ink, vivid-color, focus, and responsive utility patterns. External links retain `target="_blank"` with `rel="noopener noreferrer"`.

**Alternative considered:** Creating a second visual theme or adding placeholder case-study sections. Rejected because it would add maintenance cost and unsupported content without improving the requested navigation behavior.

### 6. Verify through static build output and focused browser checks

Use the existing `bun run check` and `bun run build` commands. Assert that all twelve expected `index.html` files exist, that generated pages contain the correct localized project data, and that no duplicate project slugs exist. Manually check card links, direct URLs, language switching, back/header links, keyboard focus, dark mode, reduced motion, and narrow/wide layouts. No test framework is present, so none will be added for this change.

## Risks / Trade-offs

- [Duplicate or renamed slugs create collisions or broken bookmarks] → Require explicit slugs, verify uniqueness during implementation, and treat released slugs as stable public identifiers.
- [Shared header changes regress home-page navigation] → Keep the no-project branch unchanged and verify both desktop and mobile controls on home and detail routes.
- [Two route wrappers drift over time] → Keep wrappers limited to static-path generation and delegate all rendering to the shared component.
- [Existing short descriptions make initial detail pages sparse] → Accept this limitation; richer verified case-study content can extend the same model later without changing routes.
- [Build-only route checks miss visual or keyboard defects] → Perform focused browser checks at narrow and wide sizes in both languages and themes.

## Migration Plan

1. Add slugs and shared route/UI support, then generate the new pages without changing existing URLs.
2. Run type checks and the production build; verify the twelve new output routes and existing home pages before deployment.
3. Deploy through the existing Netlify static build. No data migration or redirect deployment is required.
4. Roll back by reverting the change and redeploying; only the newly introduced detail URLs are removed.
