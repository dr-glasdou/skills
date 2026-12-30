---
name: architecture
description: "Choose or evaluate feature-first architecture for backend and web or flexible domain-driven architecture for mobile; use when creating or reorganizing features."
---

# Architecture

## Backend and web
Make business capabilities apparent at the top level of application code. Inside a feature, group by responsibility only when the feature needs it. Avoid root-level controllers/services folders covering every feature. Use common (backend) or shared (web) for genuinely cross-feature components, utilities, constants and infrastructure. Put business-specific behavior in its owning feature. Avoid circular dependencies and cross-feature imports of private internals; use public boundaries or explicit composition. Shared code must not depend on business features.

## Mobile
Group by bounded feature/domain; prefer domain, data and presentation boundaries when complexity warrants them. Add application/use-case layers only when orchestration is meaningful. Keep domain rules independent of UI, database and networking; dependencies point toward the domain. Define repository contracts at the consuming boundary when substitution or isolation is needed; implementations live outside domain. Small features can stay flat without ceremonial entities or mappers.

## Adoption
Inspect actual conventions first. In legacy code, place new work idiomatically; don't reorganize entire projects without a requested migration. Examples in each stack skill are illustrative, not mandated folder counts. Preserve module/package boundaries and test them when meaningful.
