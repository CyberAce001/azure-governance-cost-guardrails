# Troubleshooting Log

Faults met while building this project, with cause and fix. Some happened in the final sandbox and some in earlier attempts at the same build.

| # | Symptom | Cause | Resolution | Seen in |
|---|---|---|---|---|
| 1 | `argument --policy: expected one argument` (or `--resource-group`) | The variable was empty: Cloud Shell had reconnected and cleared it, or the command ran before the variable was set | Run `source scripts/00-variables.sh` again, check the values with echo, then repeat the command | Several sessions; [evidence 20](../evidence/20-earlier-attempt-empty-variable.png) is from an earlier attempt |
| 2 | Cloud Shell reconnected in the middle of a command, so it was unclear whether the resource had been created | The session closed while the command was running | List the resources or assignments first, and re-run only what is missing | Several sessions |
| 3 | `PolicyDefinitionNotFound` when assigning the owner-tag policy | The definition ID did not match a real built-in definition, and a retry using the full resource-ID form also failed | List the built-in definitions, copy the exact ID, and pass the plain ID to `--policy` | Earlier attempt; [evidence 21](../evidence/21-earlier-attempt-policy-definition-not-found.png) and [22](../evidence/22-earlier-attempt-full-path-form-fails.png) |
| 4 | `RequestDisallowedByAzure`: the selected region is currently not accepting new customers | Azure restricted West Europe for this subscription. The message names no policy. | Not a policy fault. Test with another region (East US gave `RequestDisallowedByPolicy`) | Final sandbox and an earlier attempt; [evidence 23](../evidence/23-region-refused-by-azure.png) |
| 5 | The test in my own region printed nothing and the NSG was created | The request obeyed both policies, so nothing was refused. `-o none` hides success. | Move the test to a different region and keep the tag, so only one rule is broken | Earlier attempt (no screenshot kept) |
| 6 | Listing policy assignments at resource-group and subscription scope returned nothing | No assignments were visible to this role. This is a result, not an error. | Record the empty list as an observation and carry on | Earlier attempt and the start of the final sandbox |
| 7 | Display names of the two assignments use different styles | They were typed at different times | Cosmetic. The assignment names are consistent, so no action was needed. | Final sandbox |

## Look up a built-in policy ID

If `PolicyDefinitionNotFound` appears, the ID is wrong by even one character. List the built-in definitions that match a display name and copy the Name value:

```bash
az policy definition list --query "[?policyType=='BuiltIn' && contains(displayName,'Require a tag')].{Name:name, Display:displayName}" -o table
```

## Error codes seen

| Code | Raised by | What to do |
|---|---|---|
| `RequestDisallowedByPolicy` | An Azure Policy assignment; the message names the assignment and definition | Change the request to comply (region, tag), or review the policy |
| `ScopeLocked` | A resource lock on the resource or a parent | Remove the lock deliberately first, if the deletion is really intended |
| `RequestDisallowedByAzure` | Azure itself (for example a region not accepting new customers); no policy assignment is named | Choose another region; a policy change will not help |
| `PolicyDefinitionNotFound` | The policy ID in the command does not exist | Look up the exact ID of the built-in definition and retry |

## Habit

Before running any command that uses `$RG`, `$LOC`, `$RGID`, `$POLICY` or `$TAGPOL`, run echo on the variable. If a value is blank, set it first. After a reconnect, list what exists before re-running a create command.
