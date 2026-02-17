# Event instrumentation spec (example)

This POC includes a minimal event schema meant to mirror how Product + Data would align on clean instrumentation.

## Core events
- `login`
- `project_created`
- `deploy`
- `integration_connected`
- `invite_sent`
- `billing_viewed`
- `error`

## Required fields (all events)
- `event_id` (string, unique)
- `event_ts` (timestamp, UTC)
- `user_id` (string, FK to `users.user_id`)
- `event_type` (enum)

## Recommended additions (not implemented in the synthetic data)
- `session_id` (string)
- `project_id` (string)
- `plan_tier` (string)
- `source` (e.g., web, api)
- `properties` (json) for flexible payloads, but keep a versioned contract for keys you rely on

## Governance rules
- Any schema change requires:
  1) a version bump in the event contract,
  2) an updated dbt seed/test,
  3) a backfill plan (or explicit no-backfill decision).
