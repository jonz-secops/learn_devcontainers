FROM ubuntu:24.04

LABEL org.opencontainers.image.title="local/dev-base-ubuntu" \
      org.opencontainers.image.version="2024.01" \
      org.opencontainers.image.description="Ubuntu 24.04 base image for dev containers"

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update -y && apt-get install -y \
    bash \
    ca-certificates \
    curl \
    git \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Create dev user
RUN useradd -m -s /bin/bash dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Metadata for auditability
RUN printf "DEV_BASE=ubuntu-24.04\nBUILT=%s\n" "$(date -I)" > /etc/devcontainer-release

# Workspace setup
RUN mkdir -p /workspace && chown dev:dev /workspace

WORKDIR /workspace
USER dev