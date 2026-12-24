#!/usr/bin/env bash
# Part D: assign the two built-in policies to the resource group.
# Usage: bash scripts/03-policy.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

echo "--- Require an owner tag (expect: Default)"
az policy assignment create --name psa-require-owner --display-name "PSA-require-owner-tag" \
  --scope "$RGID" --policy "$TAGPOL" \
  --params '{"tagName":{"value":"owner"}}' --query enforcementMode -o tsv

echo "--- Allow only the sandbox region (expect: Default)"
az policy assignment create --name psa-allowed-locations --display-name "PSA allowed locations" \
  --scope "$RGID" --policy "$POLICY" \
  --params "{\"listOfAllowedLocations\":{\"value\":[\"$LOC\"]}}" --query enforcementMode -o tsv

echo "--- Assignments now on the resource group"
az policy assignment list --resource-group "$RG" --query "[].displayName" -o tsv
echo "New assignments can take a few minutes to start enforcing."
