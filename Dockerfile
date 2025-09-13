# ghcr.io/makenowthinklater/driah-ci:latest
FROM node:24-bookworm

SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

# OS tools + Docker CLI + Buildx plugin
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl git jq tar xz-utils \
 && install -m 0755 -d /etc/apt/keyrings \
 && curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc \
 && chmod a+r /etc/apt/keyrings/docker.asc \
 && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
          https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
      > /etc/apt/sources.list.d/docker.list \
 && apt-get update \
 && apt-get install -y --no-install-recommends docker-ce-cli docker-buildx-plugin \
 && rm -rf /var/lib/apt/lists/*

# dbmate (pin to latest 2025 release)
ARG DBMATE_V=2.28.0
RUN curl -fSL -o /usr/local/bin/dbmate \
      "https://github.com/amacneil/dbmate/releases/download/v${DBMATE_V}/dbmate-linux-amd64" \
 && chmod +x /usr/local/bin/dbmate \
 && dbmate --version

# kustomize + yq (latest 2025 versions)
ARG KUSTOMIZE_V=5.6.0
RUN curl -fSL -o /tmp/kustomize.tgz \
      "https://github.com/kubernetes-sigs/kustomize/releases/download/kustomize%2Fv${KUSTOMIZE_V}/kustomize_v${KUSTOMIZE_V}_linux_amd64.tar.gz" \
 && tar -xzf /tmp/kustomize.tgz -C /usr/local/bin kustomize \
 && chmod +x /usr/local/bin/kustomize

ARG YQ_V=4.47.2
RUN curl -fSL -o /usr/local/bin/yq \
      "https://github.com/mikefarah/yq/releases/download/v${YQ_V}/yq_linux_amd64" \
 && chmod +x /usr/local/bin/yq

# pnpm ready
RUN corepack enable && pnpm -v && node -v