# Azure DevOps on a Client's Entra Tenant for External Developers

**Context:** A manufacturer whose on-prem AD does **not** sync to Entra. An outside consulting firm was developing their ERP customizations and needed Git repositories and Agile boards owned by the client, not by the MSP or the consultants.

## Three blockers and their fixes

| Blocker | Root cause | Fix |
|---|---|---|
| "I can't find DevOps in the Azure portal" | Azure DevOps is a separate service from the Azure portal | Created the org through the Azure DevOps sign-up, connected to the **client's** Entra tenant |
| Global Admin couldn't manage the subscription | Entra Global Admin doesn't automatically get Azure RBAC rights | Enabled *Access management for Azure resources* in Entra properties, signed in again to refresh the token, then assigned **Owner** |
| External developers got `TF909091` (403) despite being members | Organization policy blocked guests | Enabled **External guest access** and **Allow invitations to any domain** in Azure DevOps organization policies |

## What I did

1. Created the organization on the client's tenant, plus a private project with Git and Agile boards.
2. Checked Entra external-collaboration settings, then invited the developers as **B2B guests** with **Basic** access and Contributor rights.
3. Cleared the RBAC and `TF909091` blockers and wrote a resolution report.
4. **Corrected a misunderstanding with sources.** An email claimed *Stakeholder* access was enough for code work.
   - **Basic** includes Repos/Git.
   - **Stakeholder** explicitly excludes private Git repos.
   - The free tier covers the first 5 Basic users, and Visual Studio subscribers get Basic at no cost.
   
   I backed this with Microsoft Learn citations so the client could make the decision themselves.

## Outcome

The organization and project were live with external developer access working. Core setup took about 15–20 minutes once the blockers were understood.

## Takeaways

- Entra roles and Azure RBAC are different permission systems. A Global Admin has to elevate on purpose.
- Put development orgs on the **client's** tenant so they keep the code if vendors change.
- When correcting a stakeholder, bring the documentation, not just your opinion.

Runbook: [`azure-devops-org-setup.md`](../runbooks/azure-devops-org-setup.md)
