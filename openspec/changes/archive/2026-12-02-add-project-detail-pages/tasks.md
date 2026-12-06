# Tasks

## 1. Project and routing foundation

- [x] 1.1 Add a required `slug` to `Project` in `src/data/site.ts` and assign six unique, readable kebab-case slugs; run `bun run check` and a Bun assertion confirming six projects, unique slugs, and valid slug format.
- [x] 1.2 Add localized home, project, and home-section URL helpers plus English and Thai detail-navigation strings in `src/i18n/ui.ts`; run `bun run check` and verify helper outputs include `/`, `/th/`, trailing slashes, and the expected fragments.

## 2. Localized detail pages

- [x] 2.1 Create a shared `ProjectDetail` component using the selected project's existing localized content, visual identity, technologies, optional external links, and localized back link; run `bun run check` and inspect that the component has one `h1`, semantic sections, keyboard-accessible links, and safe external-link attributes.
- [x] 2.2 Add `src/pages/projects/[slug].astro` and `src/pages/th/projects/[slug].astro` with static paths from `projects`, project-specific metadata, and fixed route languages; run `bun run build` and assert all twelve expected detail `index.html` files exist, no unknown-slug detail file exists, and sampled English and Thai output contains the correct project copy and metadata.

## 3. Project and shared navigation

- [x] 3.1 Add a localized details action to every card in `src/components/Projects.astro` without removing optional external actions; run `bun run check && bun run build` and inspect generated English and Thai home HTML for six correct detail hrefs per locale.
- [x] 3.2 Extend `Layout` and `Header` with optional project context so detail-page language controls retain the slug and detail-page section links target the localized home page, while home-page fragment and hash-preservation behavior remains unchanged; run `bun run check && bun run build` and inspect generated detail and home hrefs for both desktop and mobile controls.
- [x] 3.3 Using the built site, verify direct detail visits, unknown-slug not-found handling, card-to-detail navigation, back-to-projects links, same-project language switching, and localized header section links; verify existing home navigation and language hash preservation show no regression.

## 4. Integration verification

- [x] 4.1 Run `bun run check` and `bun run build`, then assert route count, slug uniqueness, localized titles/descriptions, detail/back/locale/header hrefs, and absence of generated unknown project routes; record any failure and resolve it before completion.
- [x] 4.2 In a browser, check representative English and Thai detail pages at narrow and wide widths, in light and dark themes, with reduced motion and keyboard-only navigation; confirm readable content, no horizontal page overflow, visible focus, operable menus and controls, and preserved home-page behavior.
