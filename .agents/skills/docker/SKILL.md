---
name: docker
description: "Create or optimize Docker development and production files, multistage builds, caching, runtime size, security and smoke tests."
---

# Docker

For new containerized services use exactly the two Dockerfile variants: Dockerfile for development and Dockerfile.prod for production. Follow established casing/path in existing projects; .dockerignore and compose files may accompany them.

- Dev: install development dependencies, support reload/debug and bind mounts where appropriate; avoid hiding needed dependencies behind source mounts.
- Prod: separate dependency, build and runtime stages as beneficial; copy only built artifacts and runtime dependencies. Pin compatible versions and use lockfiles/frozen installs. Copy manifests and lockfiles before source; use BuildKit cache mounts when beneficial and supported.
- Choose distroless or scratch if runtime compatibility allows (Go static binary is a candidate); otherwise use a minimal supported runtime image. Verify CA certificates, time zones, dynamic libraries, architecture, asset paths and executable permissions as needed. Bun native dependencies may need a compatible runtime rather than forced distroless.
- Run as non-root where possible, avoid unnecessary packages/capabilities, use exec-form entrypoint and graceful shutdown, don't embed secrets in ARG/ENV or image layers. Use build secret mounts when needed. Maintain .dockerignore.
- Balance size, build speed and security; don't claim optimization without measurement. Build both variants (docker build -f Dockerfile . and docker build -f Dockerfile.prod .), smoke-test runtime with disposable config, confirm non-root and compare size/cache behavior where applicable. If Docker unavailable, report limitation.
