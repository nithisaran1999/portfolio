# Display available commands.
default:
    @just --list

# Install dependencies with Bun.
install:
    bun install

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

# Display current OpenSpec changes.
spec:
    openspec list
