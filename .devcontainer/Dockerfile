# ─────────────────────────────────────────────────────────────────────────────
# Universele dev-basis — Node + pnpm + Task + gh + Claude Code
# Gebruik als startpunt voor elk Node/pnpm-project.
# Aanpassen: NODE_VERSION (in devcontainer-image tag) en PNPM_VERSION
# ─────────────────────────────────────────────────────────────────────────────
FROM mcr.microsoft.com/devcontainers/javascript-node:1-22-bookworm

ARG PNPM_VERSION=10.32.1
ARG TASK_VERSION=v3.42.1

# pnpm via corepack

RUN apt-get update && apt-get install -y \
    curl \
    git \
    openssh-client \
    ca-certificates \
    jq \
    ripgrep \
    fd-find \
    tree \
    less \
    procps \
    && rm -rf /var/lib/apt/lists/*

RUN corepack enable && corepack prepare pnpm@${PNPM_VERSION} --activate

# Task (go-task)
RUN curl -fsSL https://github.com/go-task/task/releases/download/${TASK_VERSION}/task_linux_amd64.tar.gz \
    | tar -xz -C /usr/local/bin task

# GitHub CLI
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
       | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg \
    && chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
       > /etc/apt/sources.list.d/github-cli.list \
    && apt-get update \
    && apt-get install -y gh \
    && rm -rf /var/lib/apt/lists/*

# Claude Code CLI
RUN npm install -g @anthropic-ai/claude-code
