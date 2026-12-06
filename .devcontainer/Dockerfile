FROM node:24-trixie-slim AS node-runtime

FROM ghcr.io/bare-devcontainer/bun:1-trixie

USER root

# Node.js runtime and npm
COPY --from=node-runtime /usr/local/bin/node /usr/local/bin/node
COPY --from=node-runtime /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm

RUN ln -sf /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -sf /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

# Common development tools
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        just \
    && rm -rf /var/lib/apt/lists/*

# Development environment
ENV BUN_INSTALL=/home/dev/.bun
ENV PATH="/home/dev/.bun/bin:${PATH}"

# Persistent directories
RUN mkdir -p \
        /home/dev/.local/state/bash \
        /home/dev/.pi/agent \
        /home/dev/.agents \
    && chown -R dev:dev \
        /home/dev/.local \
        /home/dev/.pi \
        /home/dev/.agents

USER dev

# Project specification tooling
RUN bun add -g @fission-ai/openspec@2.2.0

# Pi Coding Agent
RUN bun add -g --ignore-scripts @earendil-works/pi-coding-agent

# Verify development tools
RUN git --version \
    && node --version \
    && npm --version \
    && bun --version \
    && just --version \
    && openspec --version \
    && pi --version
