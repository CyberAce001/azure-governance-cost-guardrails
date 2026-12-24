# Azure Governance and Cost Guardrails

**Least-privilege access, Azure Policy, resource locks and budget design for a startup where everyone is Owner, built and verified with Azure CLI.**

A 15-person startup has one subscription and everyone is Owner. In one month a developer deleted the production database by mistake, and the bill rose from $800 to $4,000 because large VMs were left running. This project applies and tests the controls that would have stopped both, and designs the rest.

| | |
|---|---|
| **Author** | Awe Oluwasanmi Mayokun, cybersecurity (cloud security fundamentals) |
| **Programme** | Digital Training Academy (DTA), Federal Ministry of Education: Proactive Security (Advanced) |
| **Platform** | Microsoft Azure (Pluralsight Azure sandbox), region West US |
| **Tools** | Azure CLI, Azure Cloud Shell (Bash), Azure Portal, Azure Retail Prices API (curl and jq) |
| **Date** | December 2026 |

## What this project demonstrates

- **Prevention before detection.** Azure Policy refused non-compliant deployments at the moment they were attempted.
- **Least privilege.** Review of what the built-in Contributor role cannot do, and a role-to-group-to-scope model for the startup.
- **Protection of critical resources.** A CanNotDelete lock blocked deletion of a network and its subnets while still allowing normal changes.
- **Cost awareness.** Real VM prices turned into budgets and alert thresholds.
- **Evidence-based work.** Every control was proved with an attempt that should fail and one that should succeed, and every fault was recorded with its cause and fix.

## Architecture

![Governance design](docs/images/architecture.png)

Solid green items were built and tested in the sandbox. Dashed blue items are designed for a production tenant.

## Results at a glance

| Area | Outcome | Script |
|---|---|---|
| Base network | `vnet-psa` (10.10.0.0/16) with `snet-web` and `snet-data` created, state Succeeded | `01-network.sh` |
| Access review | Learner role found at resource-group scope; actions Contributor cannot perform listed | `02-access-review.sh` |
| Azure Policy | Require a tag on resources and Allowed locations assigned, enforcement mode `Default` | `03-policy.sh` |
| Resource lock | `CanNotDelete` lock created; subnet delete refused (`ScopeLocked`); tag update still allowed | `04-lock.sh` |
| Guardrail tests | East US refused; untagged resource refused; tagged resource in West US created | `05-guardrail-tests.sh` |
| Cost reference | B1s about $9.05 and B2s about $36.21 per month in West US | `06-pricing.sh` |
| Audit and cleanup | Both resources tagged; lock and both assignments removed (0 and 0) | `07-audit.sh`, `08-cleanup.sh` |

### What was built and what is design

| Item | Status |
|---|---|
| Allowed locations policy | Tested |
| Require owner tag policy | Tested |
| CanNotDelete lock | Tested |
| VM price reference | Measured |
| Entra ID groups and role assignments | Designed (needs rights above the sandbox role's scope) |
| Privileged Identity Management | Designed (needs tenant-level administration) |
| Allowed VM sizes policy | Designed |
| Budgets and alerts | Designed (apply at subscription level) |

The sandbox is time-boxed and its learner role reaches one resource group only. Where a control could be enforced under that role it was built and tested. Where it needed higher rights, it is delivered as a design with explicit roles, scopes and thresholds.

## Proof that the guardrails work

The East US request was refused by the location policy:

![Wrong region refused](evidence/13-wrong-region-refused.png)

Deleting a subnet of the locked network was refused:

![Delete blocked by the lock](evidence/11-delete-blocked-scopelocked.png)

All 23 numbered screenshots, with captions, are indexed in [evidence/README.md](evidence/README.md).

## The case in three answers

| Question | Short answer |
|---|---|
| Who gets which role, at which scope? | Four Entra ID groups with least-privilege roles and no standing Owner; elevated access only through time-limited Privileged Identity Management. |
| What stops the database being deleted again? | A CanNotDelete lock on production, no permanent delete rights, and tested backups. |
| What stops the next surprise bill? | An allowed VM sizes policy, owner tags for attribution, and budgets with alerts at 50%, 80% and 100%. |

The full plan (roles, guardrails and budgets) is in [docs/governance-plan.md](docs/governance-plan.md).

## Repository structure

```
azure-governance-cost-guardrails/
  README.md                          summary, architecture diagram, results
  LICENSE
  docs/
    Azure_Governance_and_Cost_Guardrails_Project_Brief.docx / .pdf    short brief for readers and recruiters
    Azure_Governance_and_Cost_Guardrails_Project_Report.docx / .pdf   full report with step-by-step guide
    governance-plan.md               access, guardrail and budget tables
    troubleshooting.md               faults, causes and fixes
    images/                          architecture, workflow and three-controls diagrams
  scripts/
    00-variables.sh                  shared variables (source this first)
    01-network.sh ... 08-cleanup.sh  the build, one part per script
  evidence/
    README.md                        index of screenshots with captions
    01-... to 23-...                 numbered screenshots
```

## How to reproduce

1. Start an Azure sandbox, sign in to the portal in a private window, and open **Cloud Shell in Bash**.
2. Get the scripts into Cloud Shell, for example `git clone https://github.com/CyberAce001/azure-governance-cost-guardrails.git` (adjust to your repository URL), then `cd azure-governance-cost-guardrails`.
3. Load the variables: `source scripts/00-variables.sh`. Set `OWNER_TAG` first if you want a different tag value, for example `OWNER_TAG=your-name`.
4. Run the scripts in order: `bash scripts/01-network.sh`, then `02`, `03`, `04`, `05`, `06`, `07`.
5. Take your screenshots, then run `bash scripts/08-cleanup.sh` and delete the sandbox.

Notes:

- Cloud Shell forgets variables when it reconnects. Run `source scripts/00-variables.sh` again after a reconnect.
- `04-lock.sh` deliberately ends with a failing delete (`ScopeLocked`). That is the correct result.
- In `05-guardrail-tests.sh`, use a test region other than your own. If a region returns `RequestDisallowedByAzure`, Azure itself refused it (not your policy), so set `TEST_REGION=centralus` and run it again.
- The full report ([docs](docs/)) explains each step, option and check in detail.

## Skills demonstrated

| Area | Skills |
|---|---|
| Cloud governance | Azure RBAC design, built-in role inspection, Azure Policy assignment, resource locks, tagging standards |
| Cloud security | Least privilege, just-in-time elevation (PIM), preventive controls, accidental-deletion protection |
| Cost management | VM price lookup with the Retail Prices API, budget sizing, alert thresholds, cost attribution through tags |
| Tooling | Azure CLI, Cloud Shell (Bash), JMESPath queries, curl and jq, Azure Portal verification |
| Professional practice | Verification-first testing, error-code analysis, clear separation of built versus designed work, evidence capture |

## Related project

[Secure Azure Cloud Foundation](https://github.com/CyberAce001/azure-secure-cloud-foundation): a private network, an internet-isolated VM and hardened storage, built and verified with Azure CLI.

## Acknowledgement

Carried out under the Proactive Security (Advanced) programme of the Digital Training Academy (DTA), Federal Ministry of Education, with instructor-led webinar sessions delivered by a Pluralsight instructor in a Pluralsight Azure sandbox. The commands, outputs and screenshots here come from my own sessions.

## Notes and disclaimer

- The sandbox was deleted after the work. Subscription IDs and resource names in screenshots belong to that deleted sandbox. Account names in the role listing are redacted.
- Prices are pay-as-you-go retail Linux prices retrieved in December 2026 and will change.
- No credentials are stored in this repository.

## License

Scripts are released under the MIT License (see [LICENSE](LICENSE)). The documents in `docs/` are shared for learning and portfolio purposes.
