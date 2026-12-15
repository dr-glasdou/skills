---
name: k8s-logs
description: Read or follow Kubernetes pod/deployment logs per environment, preferring the repo's make logs target. Use when the user asks to tail, follow, stream, or check logs, see what a pod is saying, verify pods started cleanly after a secrets update or restart, debug CrashLoopBackOff or a failing rollout, or run make logs. Read-only. Do not use for secret edits or redeploys (use k8s-secrets).
---

# K8s logs

Inspect live stdout/stderr from workloads in the cluster. Read-only: never edits secrets, restarts, or rolls back. For those, use `k8s-secrets`.

## Hard rules

- Prefer `make logs` over hand-rolled `kubectl logs`.
- Resolve `ENV`, namespace, workload, and selector from the Makefile and manifests. Never guess from memory or reuse values from another repo.
- Always pass `-n <NS>` in raw `kubectl`.
- **Context must match `ENV`** (`kubectl config current-context`). On mismatch, stop and ask.
- **Anything the agent runs ends up in the transcript.** So:
  - The agent never runs an unbounded follow (`-f`). Live follow is for the user to run locally.
  - Agent-run reads are bounded (`--tail`, `--since`), filtered, and redacted (see Redaction).
  - Never paste raw log bodies into chat. Report counts, error categories, and a few redacted lines.
- If a secret appears in output, don't repeat it. Tell the user and recommend rotating it.
- `POD=` and other user-supplied names must match `^[a-z0-9]([-a-z0-9.]*[a-z0-9])?$` before use in a command.
- Cloud Logging (`gcloud logging read`) is a fallback only (see Fallback), never the default.

## Discover (per repo)

1. Read the Makefile for the `logs` target and the shared `ENV` mapping. Resolve aliases, namespace, default workload, and whether `POD=` is supported.
2. Preview: `make -n logs ENV=<ENV>` (and with `POD=<name>` if given).
3. Resolve the pod selector (labels only, no secrets):
   `kubectl get deploy <DEPLOY> -n <NS> -o jsonpath='{.spec.selector.matchLabels}'`
4. Show the resolved context, namespace, workload, and selector before the first command.

## Preflight

1. `kubectl config current-context` plus the namespace. Show both.
2. Confirm the context matches `ENV`. On mismatch, stop and ask.
3. Read-only, so no confirmation gate, even for prod. Still state the context.

## Modes

| Intent                     | Who runs it       | Command                                                                |
| -------------------------- | ----------------- | ---------------------------------------------------------------------- |
| Live follow (deployment)   | **User, locally** | `make logs ENV=<ENV>`                                                  |
| Live follow (one pod)      | **User, locally** | `make logs ENV=<ENV> POD=<pod>`                                        |
| Check pods started cleanly | Agent             | Post-restart check below                                               |
| Recent errors, bounded     | Agent             | Bounded read below                                                     |
| Crashed container          | Agent             | `kubectl logs <pod> -n <NS> --previous --tail=100`                     |
| Pod status                 | Agent             | `kubectl get pods -n <NS> -l <selector>` (names, READY, RESTARTS, AGE) |

If the session can't hold a follow open, give the user the exact `make logs` command to run themselves. Don't try to emulate it.

### Bounded read (agent)

```bash
# all replicas, all containers, recent window
kubectl logs -n <NS> -l <selector> --all-containers --prefix \
  --since=10m --tail=100 --timestamps --max-log-requests=20 \
  | <REDACT> | head -n 60
```

Use `-c <container>` to narrow. Prefer a selector over `deploy/<name>`, which reads only one pod.

### Post-restart check (after `k8s-secrets`)

1. `kubectl rollout status <kind>/<NAME> -n <NS> --timeout=120s`
2. `kubectl get pods -n <NS> -l <selector>`. Confirm the new pods are `Running`/Ready and RESTARTS isn't climbing. Ignore old pods that are `Terminating`.
3. Bounded read with `--since=<minutes since the restart>`.
4. Look for startup problems, reporting counts first:
   `... | grep -ciE 'error|fatal|panic|missing|not set|undefined|invalid|unauthorized'`
   Then up to ~20 redacted matching lines. To check a specific key, grep for the key **name** only (e.g. a missing `KEY_X`), never its value.
5. If a pod is in `CrashLoopBackOff`/`Error`, use `--previous` and `kubectl describe pod <pod> -n <NS>` (events section).

## Redaction (best-effort, not a guarantee)

Pipe agent-run output through a filter before it reaches the transcript:

```bash
sed -E \
 -e 's/(authorization:|bearer |token[=:]|password[=:]|passwd[=:]|secret[=:]|api[_-]?key[=:]|access[_-]?key[=:])[[:space:]]*[^[:space:]"&,}]+/\1[REDACTED]/Ig' \
 -e 's/eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+/[REDACTED_JWT]/g' \
 -e 's#(://[^:/@[:space:]]+:)[^@[:space:]]+@#\1[REDACTED]@#g'
```

This covers common patterns, JWTs, and URL credentials. It will miss custom formats, and `I` needs GNU sed (on macOS use `gsed`). Because it's best-effort, keep output small and never dump a full log.

## Fallback: Cloud Logging

Use only when pods are gone, evicted, or rotated, when you need history beyond the pod's logs, or when the user asks for it.

1. Confirm the project matches `ENV`: `gcloud config get-value project`. On mismatch, stop and ask.
2. Bounded, filtered query (same redaction, same size limits):
   ```bash
   gcloud logging read \
     'resource.type="k8s_container" AND resource.labels.namespace_name="<NS>" AND resource.labels.container_name="<CONTAINER>" AND severity>=ERROR' \
     --project=<PROJECT> --freshness=1h --limit=50 \
     --format='value(timestamp,severity,textPayload)' | <REDACT>
   ```
   Structured logs may use `jsonPayload` instead of `textPayload`.

## Handoff

- Coming from `k8s-secrets`: run the post-restart check against the same context, namespace, and workloads it reported.
- If the check shows the new pods failing because of a bad or missing key, report the key **name** and hand back to `k8s-secrets`. Don't edit secrets or restart from here.
- For a bad rollout, offer `kubectl rollout undo` as `k8s-secrets` does, but don't run it from here.

## Report

- Context + namespace + target (selector, deployment, or pod)
- Command run (user-run vs agent-run)
- Pod status summary: Ready/Running count, restarts
- Error counts and categories, with at most a few redacted lines
- Whether a follow was started, or the exact command for the user to run
- Follow-ups (e.g. "pods healthy", "`KEY_X` appears missing, use k8s-secrets")
