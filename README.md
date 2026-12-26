# ICB Radar — deployment templates

Standalone n8n-based Radar service. This repository is intentionally public and contains **only non-sensitive examples and operational documentation**. It does not contain live workflows, records, business contacts, credentials, production host addresses, database files, execution history, or private deployment configuration.

## Architecture

- Radar n8n: independent data directory and internal service network.
- Search and helper services: separate lifecycle; no shared application database with another n8n.
- Sales: per-card queue, explicit role classification, independent processing and same-ID evidence.
- Control: verifies the action receipt and records the result; completion cannot be inferred from a green workflow execution.
- Owner reporting: actual verified counts, no fabricated results; unknown is distinct from zero.

## Contents

- `compose.example.yaml` — isolated, local-only n8n deployment template (not the live Radar stack).
- `docs/migration.md` — safe direct migration and rollback checklist.
- `scripts/check-isolation.sh` — read-only verification of container separation.
- `.gitignore` — excludes operational data and secret-bearing file types.

Use pinned official images after verifying the source version. Keep credentials, database and all private settings on the authorized server; do not use this public repository as a backup destination. The example does not configure external sending or publish anything. Do not enable a second active instance before the source is stopped.

Migration and production acceptance require separate evidence; the presence of this repository does not establish a successful deployment.
