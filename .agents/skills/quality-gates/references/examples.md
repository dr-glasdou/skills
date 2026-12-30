# Lefthook configurations

Choose a stack profile and adapt it for the actual workspace and tool versions. These are example configurations, not installed hooks. Use one root hook configuration for a monorepo; route jobs per package when required. Check existing hook manager and core.hooksPath before installation; do not replace unmanaged hooks without authorization.

## Shared semantic validator
Copy check-commit-msg.sh from this directory to scripts/check-commit-msg.sh in the project. Invoke with sh; this works in Git Bash on Windows, provided the relevant tools are on PATH. Semantic subjects include optional scope and !; nonsemantic merge/fixup/squash subjects are rejected by default. If the project deliberately supports generated integration commits, establish and test an explicit policy rather than bypassing hooks. For an existing Commitlint installation, use its local commitlint --edit {1} command instead, with the project's Conventional Commit configuration and allowed types.

Each example uses Lefthook's doublestar matcher for root-level and nested files, check-only jobs, and parallel execution only between independent readers. Pin a compatible Lefthook version supporting the matcher; otherwise adapt globs to its documented syntax. Never automatically re-stage.

## NestJS / Bun / Oxlint / Oxfmt

For a new compatible backend add Lefthook, oxlint and oxfmt as dev dependencies using Bun and lock versions. Use JSON/JSONC Oxc configuration for Bun compatibility; choose lint rules and ignore generated output. Define package scripts, merging rather than overwriting existing ones:

```json
{
  "scripts": {
    "lint": "oxlint",
    "format": "oxfmt",
    "format:check": "oxfmt --check",
    "hooks:install": "lefthook install"
  }
}
```

```yaml
glob_matcher: doublestar
pre-commit:
  parallel: true
  commands:
    lint:
      glob: ["**/*.ts", "**/*.js", "**/*.tsx", "**/*.jsx", "**/*.mts", "**/*.cts", "**/*.mjs", "**/*.cjs"]
      run: bun run lint {staged_files}
    format:
      glob: ["**/*.{ts,js,tsx,jsx,mts,cts,mjs,cjs,json,jsonc,yaml,yml,md}"]
      run: bun run format:check {staged_files}
commit-msg:
  commands:
    semantic:
      run: sh scripts/check-commit-msg.sh {1}
```

Use bun run hooks:install once after dependency setup. Verify lint, format:check and relevant typecheck/test/build. Type-aware linting is optional; it does not replace compiler checks.

## Go

Use gofmt for formatting and go vet ./... or a pinned golangci-lint run ./... for static analysis. In golangci-lint v2 an enabled gofmt/goimports formatter can be checked by run; don't change existing gofmt conventions unnecessarily. Package-wide analysis must run in the relevant module, not across arbitrary staged file arguments. Copy check-gofmt.sh to scripts/check-gofmt.sh.

```yaml
glob_matcher: doublestar
pre-commit:
  parallel: true
  commands:
    format:
      glob: "**/*.go"
      run: sh scripts/check-gofmt.sh {staged_files}
    lint:
      glob: ["**/*.go", "**/go.mod", "**/go.sum"]
      run: go vet ./...
commit-msg:
  commands:
    semantic:
      run: sh scripts/check-commit-msg.sh {1}
```

For a project with golangci-lint use golangci-lint run ./... instead of go vet. Keep gofmt or configure the equivalent formatter in golangci-lint; do not rely solely on formatting. Pin Go and lint tool versions in project docs/tooling. Run go test ./... when appropriate and use stable installation of Lefthook.

## Angular / Bun / ESLint / Prettier

Use angular-eslint compatible with the Angular version, configured for TS and both external and inline templates. Prefer Prettier with Angular template parser (use an override for component HTML if needed); Oxfmt is acceptable after verifying framework syntax and relevant plugins. ESLint must retain Angular template rules. Package scripts: lint = eslint (use explicit files or configure project-wide invocation), format = prettier --write, format:check = prettier --check. Use installed compatible versions.

```yaml
glob_matcher: doublestar
pre-commit:
  parallel: true
  commands:
    lint:
      glob: ["**/*.ts", "**/*.html"]
      run: bun run lint {staged_files}
    format:
      glob: ["**/*.{ts,html,css,scss,json,jsonc,yaml,yml,md}"]
      run: bun run format:check {staged_files}
commit-msg:
  commands:
    semantic:
      run: sh scripts/check-commit-msg.sh {1}
```

For a workspace using ng lint rather than bare eslint, call its existing project-wide lint command rather than passing staged files to a builder that doesn't support them. Respect angular-eslint/prettier ignore rules and workspace-specific file filters. Run build/typechecks and important tests separately.

## Flutter / Dart

```yaml
glob_matcher: doublestar
pre-commit:
  parallel: true
  commands:
    format:
      glob: "**/*.dart"
      exclude: ["**/*.g.dart", "**/*.freezed.dart"]
      run: dart format --output=none --set-exit-if-changed {staged_files}
    lint:
      glob: ["**/*.dart", "**/pubspec.yaml", "**/analysis_options.yaml"]
      run: flutter analyze
commit-msg:
  commands:
    semantic:
      run: sh scripts/check-commit-msg.sh {1}
```

Adjust generated-file conventions; lint checks should use project's analysis_options.yaml. For a pure Dart package use dart analyze. In multi-package repos route to package roots. Run flutter test where relevant.

## Kotlin / Android

This example assumes the project has a compatible ktlint Gradle plugin configured. If it uses Spotless, substitute the actual spotlessCheck task and appropriate configuration. Add Android Lint coverage via lint task; for large projects use targeted module tasks or a separate required CI run.

```yaml
pre-commit:
  commands:
    format-and-style:
      run: ./gradlew ktlintCheck
    android-lint:
      run: ./gradlew lint
commit-msg:
  commands:
    semantic:
      run: sh scripts/check-commit-msg.sh {1}
```

ktlintCheck covers formatting and style rules; Android Lint provides Android-specific analysis. Respect generated sources and Gradle task names; Detekt may be included where complexity justifies it. Avoid concurrent Gradle builds in hooks. If Windows requires gradlew.bat, use the platform-compatible launcher. Run module unit tests and builds separately when important.

## Bootstrap and verify
- Run lefthook install (e.g., through the project dependency/script) and confirm actual Git hook paths. Hook managers can be installed per repository; check local hook policy before changing config.
- Run project lint and format check commands before finishing work even without a commit. Use a temporary message file with valid/invalid subjects and invoke lefthook run commit-msg with that file per installed version's CLI (or test the validator directly). Do not create a real commit for a smoke test.
- CI should run full format and lint checks, relevant tests and optional commit-range validation. Never use a hook bypass to claim success.

Official docs: https://lefthook.dev/configuration/run/ ; https://lefthook.dev/configuration/glob_matcher/ ; https://oxc.rs/docs/guide/usage/formatter ; https://oxc.rs/docs/guide/usage/linter/cli ; https://golangci-lint.run/docs/configuration/cli/ ; https://github.com/angular-eslint/angular-eslint
