#!/usr/bin/env bash
# Part H, second half: remove the lock first, then both policy assignments, then confirm.
# Capture your screenshots before running this, and before the sandbox is deleted.
# Usage: bash scripts/08-cleanup.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

az lock delete --name no-delete --resource-group "$RG" --resource-name vnet-psa \
  --resource-type Microsoft.Network/virtualNetworks
az policy assignment delete --name psa-allowed-locations --scope "$RGID"
az policy assignment delete --name psa-require-owner --scope "$RGID"

echo "--- Locks remaining (expect: 0)"
az lock list --resource-group "$RG" -o tsv | wc -l
echo "--- Policy assignments remaining (expect: 0)"
az policy assignment list --resource-group "$RG" --query "length(@)"
