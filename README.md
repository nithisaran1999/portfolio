# Portfolio

A bilingual English/Thai portfolio built with Astro, TypeScript, and Tailwind CSS.

## Development

Install [Bun](https://bun.sh/), [just](https://just.systems/), [OpenSpec](https://openspec.dev/), and [Pi Coding Agent](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent). Keep these developer tools on your PATH; they are not additional application dependencies. The workflow integration was generated with OpenSpec 2.2.0 and just recipes were validated with just 1.40.0.

Use **just as the primary command runner** from the repository root:

```sh
just setup    # Install dependencies from bun.lockb without updating it
just dev      # Start the development server (Astro defaults to localhost:4321)
```

The existing dev script binds to all interfaces (`--host`), so use it only on trusted networks.

| Command | What it does |
| --- | --- |
| `just` | List available recipes |
| `just setup` | `bun install --frozen-lockfile` |
| `just dev` | `bun run dev` |
| `just check` | `bun run check` (Astro/TypeScript diagnostics) |
| `just build` | `bun run build` (production output in `dist/`) |
| `just spec` | List active OpenSpec changes, then validate all current specs and active changes in strict, non-interactive mode |
| `just verify` | Run check, build, and spec validation; stop on failure |

`just install` is a compatibility name for setup; `just typecheck` runs the same diagnostics as check. The underlying scripts live in `package.json`. Preserve the binary `bun.lockb` lockfile; do not switch lockfile formats as part of ordinary setup.

There is currently **no configured linter, formatter, or automated test suite**, so no `lint`, `format`, or `test` recipes are provided. A successful build and type check are not substitutes for testing relevant behavior manually. Build/check commands may refresh ignored `dist/` and `.astro/` output.

## Spec-driven development with Pi and OpenSpec

New features and significant changes require an OpenSpec change **before implementation**. This includes behavior changes, architecture changes, and substantial refactors. Small documentation corrections, narrowly scoped fixes restoring specified behavior, and explicitly requested workflow-only maintenance do not need a new product specification. Ask for review when scope is uncertain. See [AGENTS.md](AGENTS.md) for agent instructions.

OpenSpec is already initialized. Its existing content must be preserved:

- `openspec/specs/`: current behavior specifications.
- `openspec/changes/<name>/`: proposals, delta specs, designs, and tasks for active work.
- `openspec/changes/archive/`: completed change history.
- `openspec/config.yaml`: project schema and OpenSpec configuration.
- `.agents/skills/`: generated, repository-local OpenSpec skills discoverable by Pi.

### Workflow

1. Start Pi from the repository root. Read the relevant specs and run `just spec` to inspect active changes and validate the baseline.
2. Explore if useful, then propose a change in Pi:

   ```text
   /skill:openspec-explore
   /skill:openspec-propose Describe the feature or significant change
   ```

3. Run `just spec` to validate the proposal. Review its scope, spec deltas, design, and tasks with a human. **Stop before implementation and wait for explicit approval.**
4. On a new request to implement the reviewed plan:

   ```text
   /skill:openspec-apply-change <change-name>
   ```

5. Run `just verify`. Check the implementation against its acceptance scenarios manually, including affected English/Thai routes and keyboard/responsive behavior. Report results and limitations, and stop for human review.
6. Only with explicit authorization, synchronize the delta specs and archive the completed change using:

   ```text
   /skill:openspec-archive-change <change-name>
   ```

`just spec` validates spec/change structure; it does not prove implementation correctness or revalidate archived change documents. It never creates, applies, syncs, or archives a change automatically. Commits, deployments, merges, and pushes are separate human-authorized actions.

### Maintaining the integration

No initialization is needed on a normal clone: the Pi skills are checked in. If they must be regenerated, run:

```sh
openspec init --tools pi --scope project
```

The explicit project scope keeps skills in the repository instead of relying on a developer's global skill directory. Review generated changes and preserve all existing specs and changes. Restart Pi or use `/reload` to discover updated skills; invoke them using `/skill:<name>` rather than assuming another agent's slash-command aliases. If a skill fails to load, check Pi's startup diagnostics and tool versions.
