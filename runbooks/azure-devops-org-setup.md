# Runbook: Azure DevOps Organization on a Client's Entra Tenant

1. Sign in with a **client tenant** admin account (not your MSP account) and create the organization through the Azure DevOps sign-up. Confirm the org is connected to the client's directory (*Organization settings → Microsoft Entra*).
2. Create a **private** project: Git for version control, the Agile process for boards.
3. Entra → External Identities → *External collaboration settings*: confirm guests can be invited from the developers' domain.
4. Azure DevOps → *Organization settings → Policies*:
   - External guest access: **On**
   - Allow team and project administrators to invite new users: as required
   - (If invitations fail by domain) *Allow invitations to any domain*: **On**, or add the specific domain
5. Invite developers (*Organization settings → Users → Add users*):
   - Access level: **Basic** (Stakeholder does **not** include private Git repositories)
   - Project: the new project, group **Contributors**
6. Billing: the first 5 Basic users are free; Visual Studio subscribers get Basic automatically. Link an Azure subscription only if you need more paid users.
7. If a subscription is needed and the Global Admin can't manage it: Entra → *Properties* → *Access management for Azure resources* = **Yes**, sign out and back in, assign Owner on the subscription, then turn the toggle back off.

## Common errors
| Error | Fix |
|---|---|
| `TF909091` / 403 for a guest member | Step 4 policies |
| Developer can see boards but not Repos | Access level is Stakeholder; change to Basic |
