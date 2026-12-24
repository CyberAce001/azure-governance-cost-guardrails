#!/usr/bin/env bash
# Part H, first half: audit what exists and which policies are active.
# Usage: bash scripts/07-audit.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

echo "--- Resources with their owner and env tags"
az resource list --resource-group "$RG" --query "[].{Name:name, Owner:tags.owner, Env:tags.env}" -o table
echo "--- Active policy assignments"
az policy assignment list --resource-group "$RG" --query "[].displayName" -o tsv
