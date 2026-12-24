# Evidence

Numbered screenshots from the build, in the order of the steps in the report. Terminal screenshots are cropped to the terminal. Names of other accounts in the role listing are redacted, and the account name in the first screenshot is redacted. Images 20 to 22 come from an earlier attempt at the same build in a previous sandbox, and are marked as such.

| # | File | What it shows | Step in report |
|---|---|---|---|
| 01 | [01-cloud-shell-first-run.png](01-cloud-shell-first-run.png) | Cloud Shell first-run dialog: no storage account required, sandbox subscription selected | 2 |
| 02 | [02-variables-saved.png](02-variables-saved.png) | Resource group, region and group ID saved as variables (region westus) | 3 |
| 03 | [03-network-created.png](03-network-created.png) | `vnet-psa` and `snet-data` created, both returning Succeeded | 4 to 5 |
| 04 | [04-role-assignments-redacted.png](04-role-assignments-redacted.png) | Role assignments for the resource group (names redacted): custom role at resource-group scope | 6 |
| 05 | [05-contributor-excluded-actions.png](05-contributor-excluded-actions.png) | Actions the Contributor role cannot perform, including Microsoft.Authorization writes | 7 |
| 06 | [06-policy-ids-saved.png](06-policy-ids-saved.png) | Policy definition IDs saved as variables | 8 |
| 07 | [07-owner-tag-policy-assigned.png](07-owner-tag-policy-assigned.png) | Owner-tag policy assigned, enforcement mode Default | 9 |
| 08 | [08-location-policy-assigned.png](08-location-policy-assigned.png) | Location policy assigned (Default); assignments listed before and after | 10 |
| 09 | [09-assignments-confirmed.png](09-assignments-confirmed.png) | Both policy assignments present | 11 |
| 10 | [10-lock-created.png](10-lock-created.png) | CanNotDelete lock created on `vnet-psa` and listed | 12 |
| 11 | [11-delete-blocked-scopelocked.png](11-delete-blocked-scopelocked.png) | Subnet delete refused with ScopeLocked | 13 |
| 12 | [12-tag-update-allowed.png](12-tag-update-allowed.png) | Tag update on the locked network succeeds | 14 |
| 13 | [13-wrong-region-refused.png](13-wrong-region-refused.png) | East US request refused: RequestDisallowedByPolicy, PSA allowed locations | 15 |
| 14 | [14-missing-tag-refused.png](14-missing-tag-refused.png) | Untagged request refused: RequestDisallowedByPolicy, PSA-require-owner-tag | 16 |
| 15 | [15-compliant-request-succeeded.png](15-compliant-request-succeeded.png) | Compliant NSG created (Succeeded) | 17 |
| 16 | [16-vm-price-lookup.png](16-vm-price-lookup.png) | Retail prices for B1s and B2s in West US | 18 |
| 17 | [17-final-inventory.png](17-final-inventory.png) | Final inventory: two tagged resources and two active policy assignments | 19 |
| 18 | [18-cleanup.png](18-cleanup.png) | Lock and both assignments removed; lock count 0 | 20 |
| 19 | [19-cleanup-verified.png](19-cleanup-verified.png) | No policy assignments remain (0) | 21 |
| 20 | [20-earlier-attempt-empty-variable.png](20-earlier-attempt-empty-variable.png) | Earlier attempt: `--policy` had no argument because the variable was empty | Fault 1 |
| 21 | [21-earlier-attempt-policy-definition-not-found.png](21-earlier-attempt-policy-definition-not-found.png) | Earlier attempt: PolicyDefinitionNotFound for an ID that did not match | Fault 3 |
| 22 | [22-earlier-attempt-full-path-form-fails.png](22-earlier-attempt-full-path-form-fails.png) | Earlier attempt: the full resource-path form of the correct ID also failed | Fault 3 |
| 23 | [23-region-refused-by-azure.png](23-region-refused-by-azure.png) | RequestDisallowedByAzure: West Europe not accepting new customers; no policy named | Fault 4 |
