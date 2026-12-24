#!/usr/bin/env bash
# Part E: add a CanNotDelete lock, then prove it blocks deletion but allows changes.
# Usage: bash scripts/04-lock.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

echo "--- Creating the lock (expect: CanNotDelete)"
az lock create --name no-delete --lock-type CanNotDelete --resource-group "$RG" \
  --resource-name vnet-psa --resource-type Microsoft.Network/virtualNetworks --query level -o tsv
az lock list --resource-group "$RG" --query "[].{Lock:name, Level:level}" -o table

echo "--- Deleting a subnet (expect: ScopeLocked error, this is the correct result)"
az network vnet subnet delete --resource-group "$RG" --vnet-name vnet-psa --name snet-data

echo "--- Updating a tag (expect: yes, changes are still allowed)"
az network vnet update --resource-group "$RG" --name vnet-psa --set tags.reviewed=yes \
  --query tags.reviewed -o tsv
