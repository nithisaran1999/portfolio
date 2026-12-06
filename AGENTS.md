# Agent development guide

## Scope and safety

- This is an Astro portfolio using TypeScript, Tailwind CSS, and Bun. English and Thai routes share components and project data.
- Inspect `git status` and relevant code/specs before editing. Preserve unrelated work, existing specifications, active changes, and archived history.
- Keep changes scoped to the request. Do not change application UX/UI or business logic for workflow-only work.
- Do not modify Docker, Dev Container, or Workmux configuration unless explicitly requested.
- Do not add dependencies merely to provide missing workflow commands.
- Do not commit, merge, push, deploy, or archive a change without explicit human authorization.

## Commands

Use `just` as the primary development command runner. `package.json` remains the source of underlying application commands.

| Command | Purpose |
| --- | --- |
| `just` | List recipes |
| `just setup` | Install dependencies with Bun's frozen lockfile |
| `just dev` | Start the Astro development server |
| `just check` | Astro/TypeScript diagnostics |
| `just build` | Production build |
| `just spec` | List active changes and strictly validate all current specs and active changes |
| `just verify` | Run check, build, and spec gates |

`just install` and `just typecheck` remain available for compatibility. Preserve `bun.lockb` and the existing binary-lockfile configuration. No lint, format, or test tools/scripts are configured: do not invent passing placeholder recipes or treat `check` as a test suite. Add recipes only when supported tooling exists and its addition is authorized.

## Spec-driven workflow (required)

Use OpenSpec for every new feature and significant change, including behavior changes, architecture changes, and substantial refactors. Small documentation corrections and narrowly scoped fixes that restore already specified behavior may proceed without a new change; if scope is uncertain, ask the human first. Workflow-only maintenance explicitly requested by the human does not require a retrospective product specification.

1. Read `openspec/config.yaml`, relevant `openspec/specs/`, and active changes (`just spec`). Existing specs are the baseline; do not rewrite or delete history.
2. In Pi, use `/skill:openspec-explore` for discovery if needed, then `/skill:openspec-propose <description>` to create the proposal, spec deltas, design where needed, and tasks. Project skills live in `.agents/skills/`.
3. Validate the proposal with `just spec`, present scope and acceptance criteria, and **stop for human review before implementation**. Resume only on an explicit request to apply the plan.
4. Use `/skill:openspec-apply-change <change-name>` to implement the approved tasks. Keep the plan and task completion status accurate; seek approval for significant scope changes.
5. Run `just verify` and manually check relevant acceptance scenarios, including English/Thai routes and responsive/keyboard behavior when applicable. Spec validation checks document structure, not implementation conformance.
6. Report changed files, command outcomes, manual checks, and limitations. Stop for human review. Only after authorization, use `/skill:openspec-archive-change <change-name>` to reconcile deltas into main specs and preserve the completed change in the archive.

The generated skills may show workflow aliases for other agents; Pi's explicit `/skill:<name>` syntax is the portable invocation here. Start Pi at the repository root; use `/reload` after skill updates. Refresh generated integration files deliberately with `openspec init --tools pi --scope project` (or the appropriate OpenSpec update command), and review the diff rather than hand-editing generated skills.
