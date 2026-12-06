# Proposal

## Why

Project cards currently provide only a short summary, with no dedicated destination for visitors who want to focus on one project. A dedicated page for each project will make every portfolio item directly linkable and provide room for richer project information without overcrowding the home page.

## What Changes

- Add a stable slug to each of the six existing projects and generate a static detail page for every slug.
- Provide English routes at `/projects/[slug]/` and matching Thai routes at `/th/projects/[slug]/`.
- Add a clear, localized details link to every project card while preserving any existing live-demo and source links.
- Present the existing localized title, description, technology list, visual identity, and optional external links in a responsive detail-page layout with a link back to the localized projects section.
- Use project-specific page titles and descriptions, and preserve the current project when visitors switch between English and Thai detail pages.
- Make shared header navigation reach the correct localized home-page sections when used from a detail route.
- Keep detail content limited to verified information already present in the project data; adding new case-study copy, screenshots, or project claims is out of scope.

## Capabilities

### New Capabilities

- `project-details`: Localized, statically generated project pages with stable project URLs, card navigation, and equivalent language switching.

### Modified Capabilities

None.

## Impact

- Affected code: `src/data/site.ts`, `src/components/Projects.astro`, `src/components/Header.astro`, `src/i18n/ui.ts`, shared layout usage, and new Astro route/component files under `src/`.
- Generated output: twelve new static detail routes across English and Thai, with no change to existing home-page routes.
- Dependencies and infrastructure: no new runtime dependencies, backend services, content APIs, or deployment changes are expected.
