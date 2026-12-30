---
name: local-dev
description: "Configure development commands, Bun package management, Portless routing and local service setup."
---

# Local development

- Prefer Bun for new TypeScript projects; use the project's pinned Bun version and lockfile, frozen installs in CI. Do not mix package-manager lockfiles or migrate existing setups unless requested.
- Distinguish Bun package manager from Bun runtime; keep the runtime the project actually supports.
- Prefer Portless for stable local hostnames when appropriate. Inspect installed version and official usage before editing scripts; do not guess CLI flags. Keep a documented conventional port fallback for environments that cannot use it.
- Use .env.example with safe placeholders, never commit secrets. Make startup and database prerequisites clear. Reuse existing compose/services, use disposable test resources.
- Verify startup commands and local routes when possible; avoid changing system networking or installing global tooling without authorization.
