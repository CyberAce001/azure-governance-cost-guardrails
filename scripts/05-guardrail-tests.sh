#!/usr/bin/env bash
# Part F: test the policies, changing one variable at a time.
# Usage: bash scripts/05-guardrail-tests.sh
# Use a test region other than your own. If a region returns RequestDisallowedByAzure,
# Azure itself refused it (not your policy); pick another region, for example centralus.
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"
TEST_REGION="${TEST_REGION:-eastus}"

echo "--- Wrong region, tag present (expect: RequestDisallowedByPolicy, PSA allowed locations)"
az network nsg create --resource-group "$RG" --name nsg-eastus --location "$TEST_REGION" \
  --tags owner="$OWNER_TAG" -o none

echo "--- Right region, tag missing (expect: RequestDisallowedByPolicy, PSA-require-owner-tag)"
az network nsg create --resource-group "$RG" --name nsg-notag --location "$LOC" -o none

echo "--- Right region, tags present (expect: Succeeded)"
az network nsg create --resource-group "$RG" --name nsg-tagged --location "$LOC" \
  --tags owner="$OWNER_TAG" env=lab --query NewNSG.provisioningState -o tsv
