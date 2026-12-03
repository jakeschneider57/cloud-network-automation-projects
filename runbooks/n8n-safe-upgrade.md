# Safe n8n Major-Version Upgrade (Docker Compose + Postgres)

## Before
- [ ] Read the release notes and the breaking-changes / migration guide for the target version.
- [ ] **Pin** the current image tag in `docker-compose.yml` (never upgrade from `latest` to `latest`).
- [ ] Back up the database:
  ```bash
  docker compose exec -T postgres pg_dump -U n8n -d n8n > n8n-$(date +%F).sql
  ```
- [ ] Back up the **encryption key** (`N8N_ENCRYPTION_KEY` or `~/.n8n/config` in the volume). Without it, restored credentials can't be decrypted.
- [ ] Export workflows and list nodes flagged as deprecated or removed in the new version.
- [ ] Note which workflows are live (webhooks, schedules) and plan a quiet window.

## Upgrade
- [ ] Change the image tag to the exact target version.
- [ ] `docker compose pull && docker compose up -d`
- [ ] `docker compose logs -f n8n`: wait for database migrations to finish.

## After
- [ ] Open each production workflow; fix deprecated nodes.
- [ ] Trigger a test run of every webhook-driven workflow.
- [ ] Confirm the monitoring/alerting path still fires (stop a test service on purpose).

## Rollback
Restore the previous image tag **and** the pre-upgrade database dump together. Migrations aren't reversible by changing the tag alone.
