---
name: k8s-logs
description: Check Kubernetes pod/deployment logs per environment. The agent runs bounded, redacted reads to diagnose startup problems (missing or invalid secret keys, crash loops, failed rollouts) and gives the user the exact make logs command for live follow. Use when the user asks to check, tail, follow, or stream logs, see what a pod is saying, verify pods started after a secrets update or restart, debug CrashLoopBackOff, or run make logs. Read-only. Do not use for secret edits or redeploys (use k8s-secrets).
---

# K8s logs

Diagnose workloads from their logs, and hand the user the right command for live follow. Read-only: never edits secrets, restarts, or rolls back (use `k8s-secrets`).

## Hard rules

- Resolve `ENV`, namespace, workload, selector, and `POD=` support from the Makefile and manifests. Never guess or reuse values from another repo.
- Raw `kubectl` always includes `-n <NS>`.
- **Context must match `ENV`** (`kubectl config current-context`). On mismatch, stop and ask.
- **Anything the agent runs lands in the transcript.** So:
  - The agent never runs `make logs` or `kubectl logs -f` (unbounded). Give that command to the user.
  - Agent reads are bounded (`--since`, `--tail`), redacted (see Redaction), and capped (`head -n 60`).
  - Never paste raw log bodies. Report counts, categories, key **names**, and a few redacted lines.
- If a secret value appears in output, don't repeat it. Tell the user and recommend rotating it.
- Validate user-supplied `POD=` / container names against `^[a-z0-9]([-a-z0-9.]*[a-z0-9])?$` before using them.
- Cloud Logging is a fallback only (see Fallback).

## Discover (per repo)

1. Read the Makefile for the `logs` target and the shared `ENV` mapping. Resolve aliases, namespace, default workload, and whether `POD=` or flag passthrough is supported.
2. Preview: `make -n logs ENV=<ENV>`.
3. Resolve the selector (labels only):
   `kubectl get deploy <DEPLOY> -n <NS> -o jsonpath='{.spec.selector.matchLabels}'`
4. Show context, namespace, workload, and selector before the first command.

## Two modes

| Mode                        | Who runs it   | When                                                           |
| --------------------------- | ------------- | -------------------------------------------------------------- |
| **Diagnose** (bounded read) | Agent         | Verify startup, find missing/invalid keys, investigate crashes |
| **Live follow**             | User, locally | Watching behavior over time                                    |

Live follow commands (give in a code block, say `Ctrl+C` stops it):

- Deployment: `make logs ENV=<ENV>`
- One pod: `make logs ENV=<ENV> POD=<pod>`

## Diagnose (agent)

### Bounded read

```bash
kubectl logs -n <NS> -l <selector> --all-containers --prefix \
  --since=<window> --tail=200 --timestamps --max-log-requests=20 \
  | <REDACT> | head -n 60
```

- Use `-c <container>` to narrow. Prefer a selector over `deploy/<name>`, which reads only one pod.
- Set `<window>` to the time since the restart (default `10m`).

### Post-restart check (after `k8s-secrets`)

1. `kubectl rollout status <kind>/<NAME> -n <NS> --timeout=120s`
2. `kubectl get pods -n <NS> -l <selector>`: new pods Running/Ready, RESTARTS not climbing. Ignore old `Terminating` pods.
3. Bounded read for the window since the restart.
4. Count startup problems first, then show up to ~20 redacted matches:
   `... | grep -ciE 'error|fatal|panic|missing|not set|undefined|invalid|unauthorized|required'`
5. **Missing-key check (names only).** Take the key names from the env template (`<env-file>.example`, via the key-listing command in `k8s-secrets`) and count how many log lines mention each key name:
   `grep -c -F '<KEY_NAME>'` per key, on redacted output.
   Report only keys that appear alongside an error line. Never search for or print values.
6. Crash-looping pod (`CrashLoopBackOff`/`Error`):
   `kubectl logs <pod> -n <NS> --previous --tail=100 | <REDACT> | head -n 60`
   and `kubectl describe pod <pod> -n <NS>` (Events section only).

### Reading the result

| Symptom in logs                           | Likely cause                      | Action                                                                           |
| ----------------------------------------- | --------------------------------- | -------------------------------------------------------------------------------- |
| `KEY_X` missing / not set / required      | Key absent or empty in the Secret | Report key name, hand off to `k8s-secrets`                                       |
| auth / unauthorized / invalid credentials | Key present but wrong value       | Report the **category**, never the value. User checks the value in the env file. |
| No errors, pods Ready                     | Healthy                           | Report and stop                                                                  |
| Pod missing envFrom values entirely       | Secret name or consumer mismatch  | Check `envFrom.secretRef` names in the manifest                                  |
| Old config still in use                   | Pods not restarted                | Confirm pod AGE is newer than the apply, otherwise hand off to `k8s-secrets`     |

## Redaction (best-effort, not a guarantee)

```bash
sed -E \
 -e 's/(authorization:|bearer |token[=:]|password[=:]|passwd[=:]|secret[=:]|api[_-]?key[=:]|access[_-]?key[=:])[[:space:]]*[^[:space:]"&,}]+/\1[REDACTED]/Ig' \
 -e 's/eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+/[REDACTED_JWT]/g' \
 -e 's#(://[^:/@[:space:]]+:)[^@[:space:]]+@#\1[REDACTED]@#g'
```

Covers common patterns, JWTs, and URL credentials. It misses custom formats, and `I` needs GNU sed (`gsed` on macOS). Because it's best-effort, keep output small and never dump a full log.

## Command catalog (for the user)

| Intent            | Command                                                                                          |
| ----------------- | ------------------------------------------------------------------------------------------------ |
| Follow deployment | `make logs ENV=<ENV>`                                                                            |
| Follow one pod    | `make logs ENV=<ENV> POD=<pod>`                                                                  |
| List pods         | `kubectl get pods -n <NS>`                                                                       |
| Last N lines      | `kubectl logs -n <NS> deploy/<DEPLOY> --tail=100`                                                |
| All replicas      | `kubectl logs -n <NS> -l <selector> --all-containers --prefix --since=10m --max-log-requests=20` |
| Crashed container | `kubectl logs -n <NS> <pod> --previous --tail=100`                                               |
| Errors only       | `make logs ENV=<ENV> \| grep -iE 'error\|fatal\|panic'`                                          |

## Fallback: Cloud Logging

Use only when pods are gone, evicted, or rotated, or the user asks for history. Confirm `gcloud config get-value project` matches `ENV` first. Same redaction and size limits:

```bash
gcloud logging read \
  'resource.type="k8s_container" AND resource.labels.namespace_name="<NS>" AND severity>=ERROR' \
  --project=<PROJECT> --freshness=1h --limit=50 \
  --format='value(timestamp,severity,textPayload)' | <REDACT> | head -n 60
```

Structured logs may use `jsonPayload` instead of `textPayload`.

## Handoff

- From `k8s-secrets`: run the post-restart check with the same context, namespace, and workloads it reported.
- Missing or bad key found: report the key **name** and hand back to `k8s-secrets`. Don't edit secrets or restart from here.
- Bad rollout: offer `kubectl rollout undo <kind>/<NAME>` but don't run it from here. It reverts the pod template, not Secret data.

## Report

- Context + namespace + target (selector, deployment, or pod)
- Pod status: Ready count, restarts, age vs. the apply time
- Error counts and categories, key **names** implicated, at most a few redacted lines
- Verdict: healthy, or the likely cause with the next action
- The `make logs ENV=<ENV>` command for live follow, if useful
