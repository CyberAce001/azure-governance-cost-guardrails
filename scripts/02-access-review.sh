#!/usr/bin/env bash
# Part C: review who can do what.
# The first output contains account names; redact them before sharing a screenshot.
# Usage: bash scripts/02-access-review.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

echo "--- Role assignments that apply to the resource group, including inherited ones"
az role assignment list --resource-group "$RG" --include-inherited \
  --query "[].{Who:principalName, Role:roleDefinitionName, Scope:scope}" -o table

echo "--- Actions the built-in Contributor role cannot perform"
az role definition list --name Contributor --query "[0].permissions[0].notActions" -o tsv
