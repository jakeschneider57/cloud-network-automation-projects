# Self-Hosted Automation Stack Hardening

**Context:** The production backend for my freelance [voice-AI booking agent](https://github.com/jakeschneider57/ai-voice-booking-agent): workflow automation that handles live call tool-requests and CRM updates.

## The stack

- Ubuntu 24.04 VPS
- **n8n** on Docker Compose, with **PostgreSQL 16** as its database
- **Nginx** as the HTTPS reverse proxy
- A health dashboard and a **Discord bot** (Node.js, run under systemd) for alerts and approvals

## Hardening I applied

| Area | Control |
|---|---|
| Web access | Nginx HTTPS only; editor UI restricted to allow-listed IPs |
| Host firewall | UFW default-deny, with explicit rules for the Docker subnet. Docker can publish ports around UFW unless you plan for it |
| SSH | ED25519 keys only; password authentication disabled |
| Database | Postgres reachable only on the internal Docker network |
| Secrets | n8n encryption key backed up separately from the database |

## Current work (in progress)

- **Silent alert failure.** The dashboard registers services as down, but the Discord bot doesn't fire. I'm tracing the hand-off between the health check and the bot.
- **Major-version upgrade of n8n.** Planned safely: pin the image version, back up Postgres **and** the encryption key, and audit workflows for deprecated nodes before upgrading. See [`n8n-safe-upgrade.md`](../runbooks/n8n-safe-upgrade.md).

## Takeaways

- An alert pipeline that fails silently is worse than none. Test it by breaking something on purpose.
- With Docker, check what's really exposed (`ss -tlnp`, `docker ps`) rather than trusting the firewall rules.

Script: [`check-vps-baseline.sh`](../scripts/check-vps-baseline.sh)
