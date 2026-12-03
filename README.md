# Cloud, Network & Automation Projects

Cloud platform work, network troubleshooting, Apple/Intune device management, and automation/DevOps projects from MSP and freelance engagements.

Each case follows the same shape: **context → problem → root cause → what I did → outcome → takeaway.** In-progress work is marked as such.

> **Confidentiality:** Client names, tenant details, IP ranges, and internal hostnames are removed or generalized. Industries are kept for context only.

## Featured projects (their own repos)

| Project | What it is |
|---|---|
| [**ai-voice-booking-agent**](https://github.com/jakeschneider57/ai-voice-booking-agent) | Production outbound voice-AI agent (Vapi + n8n + CRM + Twilio) that qualifies leads and books in-home consultations. Architecture, scheduling engine, QA playbook, and tested example code. |
| [**serverless-erp-journal-automation**](https://github.com/jakeschneider57/serverless-erp-journal-automation) | Power Automate + Azure Functions (Python) pipeline that turns vendor and point-of-sale files into ERP journal imports, validated byte-for-byte against the legacy Perl implementation. |

## Cases in this repo

| # | Case | Core skills |
|---|---|---|
| 01 | [Azure DevOps on a client's Entra tenant for external developers](cases/01-azure-devops-external-developers.md) | Azure DevOps, Entra B2B, Azure RBAC, licensing |
| 02 | [FortiGate VPN: "down" while the GUI says "up"](cases/02-fortigate-vpn-diagnosis.md) | FortiOS CLI, IPsec, DPD, MTU |
| 03 | [Cisco ASA site-to-site subnet expansion](cases/03-cisco-asa-subnet-expansion.md) | ASA/ASDM, NAT exemption, change control |
| 04 | [Apple Business Manager + Intune Account-Driven Enrollment](cases/04-abm-intune-account-driven-enrollment.md) | ABM, Intune, Entra federation |
| 05 | [Self-hosted automation stack hardening](cases/05-self-hosted-automation-stack.md) | Linux, Docker Compose, Nginx, UFW, monitoring |
| 06 | [Proxmox malware-analysis sandbox](cases/06-proxmox-malware-sandbox.md) | Proxmox VE, network segmentation, LDAPS |

## Runbooks

- [Azure DevOps org on a client's Entra tenant](runbooks/azure-devops-org-setup.md)
- [FortiGate "tunnel up, users say down" ladder](runbooks/fortigate-vpn-ladder.md)
- [Site-to-site subnet addition checklist](runbooks/s2s-subnet-addition-checklist.md)
- [ABM + Intune Account-Driven Enrollment, six phases](runbooks/abm-intune-ade-guide.md)
- [Safe n8n major-version upgrade](runbooks/n8n-safe-upgrade.md)

## Scripts

| Script | Purpose |
|---|---|
| [`check-vps-baseline.sh`](scripts/check-vps-baseline.sh) | Read-only audit of an Ubuntu VPS against a hardening baseline (SSH, UFW, Docker port exposure, updates). |

## License

MIT. See [LICENSE](LICENSE).
