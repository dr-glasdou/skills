---
name: k8s-secrets
description: Update Kubernetes secrets from local env files and rollout-restart every workload that consumes them. Use when the user asks to update, rotate, or add a secret key, apply k8s secrets, redeploy or restart pods after env changes, or run make secrets / secrets-apply / secrets-restart. Works with repos that keep env files under k8s/secrets/ and Makefile targets that apply + restart.
---

# K8s secrets update + redeploy

Edit secret env files (keys only), apply them to the cluster, and restart consumers so they pick up new values.

## Hard rules

- **Never ask for, accept, echo, or log secret values**: not in chat, commands, diffs, or summaries.
- You manage **keys only**. The user types values. If a value is needed: "Add the value for `KEY_NAME` in `<file>` yourself, then tell me when it's ready."
- **Never display the env file.** Don't `cat`/`head`/`grep` it unfiltered, and don't use file-view or `str_replace`-style tools on it (they echo content). Edit only with bash (`sed`, `printf >>`) and inspect only with the key-listing command below.
- Never print `kubectl get secret -o yaml|json` or decode base64.
- If a value ever appears in chat or tool output, don't repeat it. Tell the user and recommend rotating that secret.
- Never commit secret env files (see Preflight).
- Prefer the repo's Make targets over raw `kubectl`.
- Always pass the namespace explicitly (`-n`) in raw `kubectl` commands.

## Safe snippets (print no values)

- List keys:
  `sed -n 's/^\([A-Za-z_][A-Za-z0-9_]*\)=.*/\1/p' <file> | sort`
- Duplicate keys: same command, then `| uniq -d`
- Keys with empty values: `sed -n 's/^\([A-Za-z_][A-Za-z0-9_]*\)=$/\1/p' <file>`
- Quoted values (stored literally by `--from-env-file`):
  `sed -n "s/^\([A-Za-z_][A-Za-z0-9_]*\)=[\"'].*/\1/p" <file>`
- CRLF count: `grep -c $'\r' <file>` (count only)
- Malformed lines (line numbers only):
  `grep -nEv '^\s*(#|$)|^[A-Za-z_][A-Za-z0-9_]*=' <file> | cut -d: -f1`
- Keys in cluster Secret (names only):
  `kubectl get secret <SECRET> -n <NS> -o go-template='{{range $k,$v := .data}}{{$k}}{{"\n"}}{{end}}'`

## Key source of truth (templates)

Naming convention: each env file has a committed template with the same name plus `.example`.

| Env file (git-ignored, holds values) | Template (committed, keys only) |
| ------------------------------------ | ------------------------------- |
| `.env.stg`                           | `.env.stg.example`              |
| `.env.prod`                          | `.env.prod.example`             |

The template defines which keys exist. The env file holds the values. Always derive the template path as `<env-file>.example`. If it doesn't exist, ask the user for the key list. Never infer keys from the cluster Secret or from another environment's file.

**Read key names from a template (never `cat` it)**

- Active keys (handles `export KEY=` and indentation):
  `sed -nE 's/^[[:space:]]*(export[[:space:]]+)?([A-Za-z_][A-Za-z0-9_]*)=.*/\2/p' <env-file>.example | sort -u`
- Optional keys documented as comments (`# KEY=`). Report them but never add them automatically:
  `sed -nE 's/^#[[:space:]]*([A-Z_][A-Z0-9_]*)=.*/\1/p' <env-file>.example | sort -u`

**Compare template and env file (names only, needs bash)**

- In the template but missing from the env file (candidates to add):
  `comm -23 <(TEMPLATE_KEYS) <(ENV_KEYS)`
- In the env file but not in the template (stale or undocumented):
  `comm -13 <(TEMPLATE_KEYS) <(ENV_KEYS)`
  `TEMPLATE_KEYS` and `ENV_KEYS` are the key-listing commands above (template and env file respectively), each ending in `sort -u`.

**Rules**

- Treat templates like secret files for display: no `cat`, no file-view tools, no unfiltered `grep`. They can contain real values by mistake, or placeholders like `changeme`.
- Placeholder values are not real values. Never apply them. When creating the env file from its template, blank the values:
  `sed -E 's/^([[:space:]]*(export[[:space:]]+)?[A-Za-z_][A-Za-z0-9_]*)=.*/\1=/' .env.prod.example > .env.prod`
- When adding a new key, add it to **both** `.env.<env>` and `.env.<env>.example`, with an empty value in the template. If the key is shared across environments, update every `.env.*.example` and ask before touching ones the user didn't mention.
- Don't remove a key from the template unless the user confirms the app no longer reads it.
- A key in the env file but not in the template is a warning, not an error. Report it and ask before deleting.
- If the template has a key the user didn't mention, report it as "missing from env file". Don't add it silently.

## Discover (per repo)

1. Read the `Makefile` for `secrets` / `secrets-apply` / `secrets-restart`. Preview with `make -n secrets ENV=<ENV>`.
2. Resolve from the Makefile (don't guess): `ENV` aliases, env file path, Secret name, namespace, and Deployment name(s).
3. Find **every** consumer of the Secret: Deployments, StatefulSets, DaemonSets, CronJobs (via `envFrom.secretRef`, `secretKeyRef`, volume mounts). Restart all long-running ones. CronJobs and Jobs pick up changes on their next run.
4. If Sealed Secrets, External Secrets, or Vault manages the Secret, **stop**: direct apply is wrong or will be overwritten.
5. Check for repo overrides (see end).

## Preflight

1. `kubectl config current-context` and the namespace. Show both.
2. **Context must match `ENV`** (e.g. prod context for `prod`). On mismatch, stop and ask.
3. Env file is safe from git:
   `git check-ignore <file>` must succeed **and** `git ls-files --error-unmatch <file>` must fail (not tracked). Otherwise stop and warn.

## Steps

1. **Prepare file.** If missing: `cp <example> <env-file>`. Warn that all values will be empty and must not be applied until filled.
2. **Backup.** `cp <env-file> <env-file>.bak` (confirm `.bak` is also git-ignored), so there's a local rollback for Secret data.
3. **Edit keys only** via bash. Add, rename (move the value with `sed`, don't read it), or remove the requested keys and leave the rest untouched. New keys get an empty value for the user to fill.
4. **Validate** using the safe snippets: valid names, no duplicates, no malformed lines, no CRLF, no quoted values, and no empty values for keys the user said they filled.
5. **Diff key names** (local file vs. cluster Secret). `--from-env-file` replaces the whole Secret, so:
   - Keys that would be **removed** from the cluster: list them and confirm they're intended.
   - Existing keys that are **empty locally**: stop, since applying would blank them in the cluster.
6. **Production gate.** For prod, state context, namespace, Secret, key changes, and every workload to restart. Wait for an explicit "yes". No gate for non-prod unless the user asks.
7. **Apply + restart.**
   - Preferred: `make secrets ENV=<ENV>`
   - Split: `make secrets-apply ENV=<ENV>`, then `make secrets-restart ENV=<ENV>`
   - No Make:
     `kubectl create secret generic <SECRET> -n <NS> --from-env-file=<ENV_FILE> --dry-run=client -o yaml | kubectl apply --server-side --force-conflicts -f -`
     (plain `apply` stores the secret data in a `last-applied-configuration` annotation), then `kubectl rollout restart <kind>/<NAME> -n <NS>` per consumer.
8. **Confirm.** `kubectl rollout status <kind>/<NAME> -n <NS> --timeout=120s` for each workload.
9. **Keys landed.** Run the cluster key-listing snippet and compare it to the local key list (names only).

## Rollout failure

- Report the workload, pod status, and events (`get pods`, `describe pod`). Do **not** dump unfiltered logs; they can contain secrets.
- No auto-rollback. Offer `kubectl rollout undo <kind>/<NAME>`. Undo reverts the pod template, **not** Secret data. To restore old values, the user copies `<env-file>.bak` back and re-applies.

## Report

- Context + namespace
- Keys added/changed/removed (names only)
- Commands run and success/failure
- Per-workload rollout status
- Follow-ups (e.g. user still must fill `KEY_X`; `.bak` file left locally)
- Next: offer the `k8s-logs` post-restart check (same context, namespace, and workloads) to confirm the new pods started cleanly.

## Per-repo mapping (resolve, don't assume)

Resolve this table from the Makefile and manifests at the start of every run. Never reuse values from another repo or from memory.

| `ENV` (and aliases) | Env file                   | Template                           | K8s Secret      | Namespace     | Consumers            |
| ------------------- | -------------------------- | ---------------------------------- | --------------- | ------------- | -------------------- |
| `<env>` (`<alias>`) | `<secrets-dir>/.env.<env>` | `<secrets-dir>/.env.<env>.example` | `<secret-name>` | `<namespace>` | `<kind>/<name>`, ... |

**Where each value comes from**

- `ENV` aliases, `<secrets-dir>`, `<secret-name>`: Makefile variables or the `kubectl create secret` line in the `secrets` target.
- Template: always `<env-file>.example`.
- Namespace: the manifest's `metadata.namespace`, a Makefile variable, or the kubeconfig context. State which one you used.
- Consumers: found by scanning manifests for the Secret name (see Discover, step 3).

**Optional repo overrides.** If the repo has a `k8s/secrets/README.md` or a section in `AGENTS.md`/`CLAUDE.md` that documents this mapping, treat it as the source and confirm it against the Makefile. If they disagree, stop and ask.

Show the resolved table to the user before the first apply.
Keys live in `k8s/secrets/.env.*.example`. Pods load via `envFrom.secretRef`.
