FROM node:24-trixie-slim AS node-runtime

FROM ghcr.io/bare-devcontainer/bun:1-trixie

USER root

# Node.js runtime for Pi Agent
COPY --from=node-runtime /usr/local/bin/node /usr/local/bin/node

# Environment
ENV PI_CODING_AGENT_DIR=/home/dev/.pi/agent
ENV PATH="/home/dev/.pi/agent/bin:${PATH}"

# Prepare persistent directories
RUN mkdir -p \
    /home/dev/.pi/agent \
    /home/dev/.local/state/bash \
    && chown -R dev:dev \
       /home/dev/.pi \
       /home/dev/.local

USER dev

RUN node --version && bun --version
