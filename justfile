# Display available commands.
default:
    @just --list

# Install the locked dependencies without changing bun.lockb.
setup:
    bun install --frozen-lockfile

# Compatibility name for setup.
install: setup

# Start the Astro development server.
dev:
    bun run dev

# Build the production site.
build:
    bun run build

# Type-check Astro and TypeScript files.
typecheck:
    bun run check

# Run all configured non-destructive quality gates.
check: typecheck

# List active changes and validate all current OpenSpec specs and changes.
spec:
    openspec list
    openspec validate --all --strict --no-interactive

# Run all quality gates and a production build before requesting review.
verify: check build spec
