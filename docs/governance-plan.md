# Governance and Budget Allocation Plan

This is the design for the startup in the case study: a 15-person company with one subscription where everyone is Owner. A developer deleted the production database by mistake, and the bill rose from $800 to $4,000 because large VMs were left running.

Group names and amounts are proposals, sized from the VM prices measured in the build (B1s about $9.05 and B2s about $36.21 per month in West US). The prefix `sg-` stands for security group (a Microsoft Entra ID group). It is unrelated to NSG, which means Network Security Group.

![Governance design](images/architecture.png)

## 1. Access: who gets which role, at which scope

| Group | Entra ID group | Role | Scope | Through PIM? |
|---|---|---|---|---|
| Developers | `sg-developers` | Contributor on development; Reader on production | `rg-dev` / `rg-prod` | Production write access, if ever needed, only through PIM |
| Operations | `sg-operations` | Reader (permanent); Contributor (eligible) | `rg-prod` | Yes, time-limited |
| Finance | `sg-finance` | Billing Reader | Subscription | No (read-only) |
| Admins (1 to 2 people) | `sg-admins` | Owner (eligible only) | Subscription | Yes, approval and time limit |

Roles go to groups, never to individuals, so a joiner or leaver changes group membership only. Contributor cannot create or remove locks or assign policy, so the production lock stays in place even for people who can build and change resources. Nobody holds permanent delete rights on production.

## 2. Guardrails: policies and locks

| Guardrail | Type | Scope | What it prevents |
|---|---|---|---|
| Allowed locations (tested) | Policy | Subscription | Resources created outside approved regions |
| Require owner tag (tested) | Policy | Subscription | Untagged resources, so cost cannot be traced to an owner |
| Allowed VM sizes (B-series in development; approved list in production) | Policy | `rg-dev` and `rg-prod` | Oversized VMs, the cause of the $4,000 bill |
| Production delete lock (tested on a virtual network) | Lock (CanNotDelete) | `rg-prod`, including the production database | Accidental deletion, like last month's incident |

A lock stops accidental deletion, but it does not protect against corruption or malicious changes to data. Production therefore also needs tested backups and a documented recovery procedure.

## 3. Budget allocation

| Budget scope | Monthly amount | Alerts at | Who is emailed | Based on |
|---|---|---|---|---|
| Production | $700 | 50%, 80%, 100% | Cloud operations team, resource owner, finance lead | Measured B2s price of about $36.21 per month covers the VMs; the rest covers the database, storage and backups |
| Development | $300 | 50%, 80%, 100% | Developer team lead, cloud operations team | Capped to B1s (about $9.05) and B2s (about $36.21); roughly 8 B2s fit within $300 |
| Whole subscription | $1,000 | 50%, 80%, 100% | Finance lead, admins | Sum of the production and development budgets; well under the $4,000 spike |

## 4. Operating the plan

- **New users and joiners.** Admins create users in Microsoft Entra ID, place them in one of the four groups, review membership quarterly and remove access the day someone leaves.
- **Privileged access approval.** A Privileged Identity Management request for Owner is approved by the other admin, not the requester, and expires automatically after a maximum of 4 hours.
- **After a 100% budget alert.** The resource owner and cloud operations team review spend by tag, find the resources responsible, decide whether the spend was expected, shut down or resize anything that was not, and tighten the policy that should have stopped it.

## 5. What was built and what is design

| Item | Status | Evidence or reason |
|---|---|---|
| Allowed locations policy | Tested | [evidence 08](../evidence/08-location-policy-assigned.png), [13](../evidence/13-wrong-region-refused.png) |
| Require owner tag policy | Tested | [evidence 07](../evidence/07-owner-tag-policy-assigned.png), [14](../evidence/14-missing-tag-refused.png) |
| CanNotDelete lock | Tested | [evidence 10](../evidence/10-lock-created.png), [11](../evidence/11-delete-blocked-scopelocked.png), [12](../evidence/12-tag-update-allowed.png) |
| VM price reference | Measured | [evidence 16](../evidence/16-vm-price-lookup.png) |
| Entra ID groups and role assignments | Designed | Needs rights above the sandbox role's scope |
| Privileged Identity Management | Designed | Needs tenant-level administration |
| Allowed VM sizes policy | Designed | Same method as the tested policies; to be assigned at subscription scope |
| Budgets and alerts | Designed | Apply at subscription level, above the sandbox role's scope |
