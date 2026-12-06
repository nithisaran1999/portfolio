# project-details Specification

## Purpose

Provides a dedicated, directly linkable page for every portfolio project in both supported languages, with consistent navigation between projects, home-page sections, and locales.

## Requirements

### Requirement: Localized project detail routes
Every project SHALL have a unique stable slug and a detail page at `/projects/[slug]/` in English and `/th/projects/[slug]/` in Thai. Both routes SHALL support direct visits without depending on home-page state.

#### Scenario: All projects have both localized pages
- **WHEN** the site is built with the six projects currently in the project collection
- **THEN** twelve project detail pages are available, one English and one Thai page for each unique project slug

#### Scenario: Visitor opens a detail URL directly
- **WHEN** a visitor requests a valid project detail URL in either supported language
- **THEN** the matching project detail page is returned without requiring a prior home-page visit

### Requirement: Localized project content and metadata
A detail page SHALL present only its selected project and SHALL localize its title, description, navigation labels, document language, and page metadata. It SHALL show the project's technologies and visual identity, with external links only when configured.

#### Scenario: English project page
- **WHEN** a visitor opens an English project detail route
- **THEN** the page shows that project's English title and description, its technology list and visual identity, English interface labels, and project-specific English metadata

#### Scenario: Thai project page
- **WHEN** a visitor opens the Thai detail route for the same project
- **THEN** the page shows the equivalent Thai content and metadata while retaining the same project identity and technology list

#### Scenario: Project has optional external links
- **WHEN** a project has a live-demo URL, a source URL, or both
- **THEN** its detail page shows only the configured links and opens each external link without granting the destination access to the originating window

### Requirement: Project card navigation
Every project card SHALL link to the detail page for that project in the card's current language. Existing live-demo and source actions SHALL remain available when configured.

#### Scenario: Visitor opens details from an English card
- **WHEN** a visitor activates the details link on an English project card
- **THEN** the visitor reaches `/projects/[slug]/` for that card's project

#### Scenario: Visitor opens details from a Thai card
- **WHEN** a visitor activates the details link on a Thai project card
- **THEN** the visitor reaches `/th/projects/[slug]/` for that card's project

### Requirement: Equivalent project language switching
Language controls on a project detail page SHALL switch to the same project in the selected language. Language controls on the home page SHALL retain their existing behavior.

#### Scenario: Visitor switches project language
- **WHEN** a visitor selects Thai on an English project detail page or English on a Thai project detail page
- **THEN** the visitor reaches the detail page for the same project slug in the selected language

### Requirement: Return and shared navigation
A detail page SHALL provide a link back to the projects section of its localized home page. Shared header section links SHALL also target the localized home page when activated from a detail route.

#### Scenario: Visitor returns to the project collection
- **WHEN** a visitor activates the back-to-projects link on a detail page
- **THEN** the visitor reaches `#projects` on the home page matching the detail page's language

#### Scenario: Visitor uses a header section link
- **WHEN** a visitor activates any shared home-section link from a detail page
- **THEN** the visitor reaches the requested section on the home page matching the detail page's language

### Requirement: Responsive and keyboard-usable presentation
Project detail content and navigation SHALL remain readable and operable on narrow and wide viewports and through keyboard navigation. Existing reduced-motion and theme behavior SHALL continue to apply.

#### Scenario: Visitor uses a narrow viewport
- **WHEN** a visitor opens a detail page on a narrow viewport
- **THEN** project content and navigation remain readable without horizontal page overflow

#### Scenario: Visitor navigates by keyboard
- **WHEN** a visitor uses only a keyboard to traverse a detail page
- **THEN** all detail, external, language, back, and header controls remain reachable and activatable with visible focus

### Requirement: Unknown project routes
The site SHALL NOT present one project's content for an unrecognized project slug.

#### Scenario: Visitor requests an unknown slug
- **WHEN** a visitor requests a project detail URL whose slug is not in the project collection
- **THEN** the site returns its normal not-found response rather than a mismatched project page
