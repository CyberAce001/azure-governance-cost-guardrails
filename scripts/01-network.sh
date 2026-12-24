#!/usr/bin/env bash
# Part B: create the base network (vnet-psa with two subnets).
# Usage: bash scripts/01-network.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

echo "--- Creating virtual network and first subnet (expect: Succeeded)"
az network vnet create --resource-group "$RG" --name vnet-psa --location "$LOC" \
  --address-prefix 10.10.0.0/16 --subnet-name snet-web --subnet-prefixes 10.10.1.0/24 \
  --tags course=psa owner="$OWNER_TAG" env=lab \
  --query newVNet.provisioningState -o tsv

echo "--- Creating second subnet (expect: Succeeded)"
az network vnet subnet create --resource-group "$RG" --vnet-name vnet-psa --name snet-data \
  --address-prefixes 10.10.2.0/24 --query provisioningState -o tsv
