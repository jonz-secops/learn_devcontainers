FROM debian:12-slim

LABEL org.opencontainers.image.title="local/dev-base" \
      org.opencontainers.image.version="2024.01" \
      org.opencontainers.image.description="Local base image for dev containers"

RUN apt-get update -y && apt-get install -y \
    bash ca-certificates curl git \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash dev

RUN printf "DEV_BASE=2024.01\nBUILT=%s\n" "$(date -I)" > /etc/devcontainer-release

RUN mkdir -p /workspace && chown dev:dev /workspace

WORKDIR /workspace
USER dev