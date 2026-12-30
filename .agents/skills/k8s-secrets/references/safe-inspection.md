# Safe Secret Inspection

Never display values. Disable shell tracing before processing secrets.

## Local keys

    sed -nE 's/^([A-Za-z_][A-Za-z0-9_]*)=.*/\1/p' "$file" | sort

## Duplicate keys

    sed -nE 's/^([A-Za-z_][A-Za-z0-9_]*)=.*/\1/p' "$file" | sort | uniq -d

## Empty values

    sed -nE 's/^([A-Za-z_][A-Za-z0-9_]*)=$/\1/p' "$file"

## Malformed lines (line numbers only)

    awk '!/^[[:space:]]*(#|$)/ && !/^[A-Za-z_][A-Za-z0-9_]*=/ {
      print NR
    }' "$file"

## Cluster keys

    kubectl --context "$context" -n "$namespace" \
      get secret "$secret" \
      -o go-template='{{range $k,$v := .data}}{{$k}}{{"\n"}}{{end}}'

Adapt validation to the actual env-file parser.
These snippets do not validate every possible dotenv format.

Never expose raw manifests, command traces, or unsanitized errors.
