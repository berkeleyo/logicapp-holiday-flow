# RUNBOOK — Holiday Flow (Logic App Standard)

This runbook details **Discovery → Cutover → Verification → Rollback** for the holiday request automation.

## 1) Discovery
- **Connectors & Permissions**: Graph (Calendars.ReadWrite, Users.Read), Teams (send message), SharePoint (list scope). Prefer **Managed Identity** with least privilege.
- **Inputs**: Request form/card schema, date rules (notice period, no overlap, blackout days), approver mapping.
- **Non-Functionals**: SLOs (latency < Xs, success rate > 99%), alert routes, observability dashboards.
- **Backout Plan**: Legacy request route remains available; ability to disable new triggers instantly.

**Deliverables**: Updated architecture, parameter files (`infra/parameters/*.json`), environment access verified.

## 2) Cutover (time-boxed)
- Freeze unrelated changes; confirm approvals and change window.
- Deploy **infra** (what-if → deploy) and **app** (zip deploy) to `dev`.
- Grant MI roles and validate Key Vault references.
- Switch the **request source** in dev (e.g., channel card source) and run smoke tests.
- Promote to `test`, repeat validation.
- **Production cutover**: adjust low TTL or toggle routing where applicable; announce “change in progress”.

## 3) Verification
- Trigger a request; approve and verify: calendar event created, SharePoint row added, confirmations sent.
- Observe logs/metrics; ensure alerts are quiet during a 30–60 min window.
- Confirm autoscale, backup, and app settings are in effect.

## 4) Rollback
- **Trigger**: SLO breach, persistent error, or data integrity risk.
- **Actions**: Revert request source to legacy; disable new workflow trigger; redeploy last known good if needed.
- Validate legacy flow health; communicate rollback and RCA steps.
- Capture run history and logs for analysis.
