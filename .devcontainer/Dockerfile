FROM node:24-trixie-slim AS node-runtime
FROM oven/bun:1 AS bun-runtime

FROM mcr.microsoft.com/devcontainers/base:trixie

USER root

# Node.js and npm
COPY --from=node-runtime /usr/local/bin/node /usr/local/bin/node
COPY --from=node-runtime /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm

RUN ln -sf /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
    && ln -sf /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

# Bun runtime
COPY --from=bun-runtime /usr/local/bin/bun /usr/local/bin/bun

# Standard development tools
RUN apt-get update \
    && apt-get install -y --no-install-recommends just \
    && rm -rf /var/lib/apt/lists/*

# Development environment
ENV BUN_INSTALL=/home/vscode/.bun
ENV PATH="/home/vscode/.bun/bin:${PATH}"

# Persistent directories
RUN mkdir -p \
        /home/vscode/.local/state/bash \
        /home/vscode/.pi/agent \
        /home/vscode/.agents \
    && chown -R vscode:vscode \
        /home/vscode/.local \
        /home/vscode/.pi \
        /home/vscode/.agents

USER vscode

ENV HOME=/home/vscode

# Standard AI development tools
RUN bun add -g @fission-ai/openspec@2.2.0 \
    && bun add -g --ignore-scripts @earendil-works/pi-coding-agent

# Verify development tools
RUN git --version \
    && node --version \
    && npm --version \
    && bun --version \
    && just --version \
    && openspec --version \
    && pi --version
