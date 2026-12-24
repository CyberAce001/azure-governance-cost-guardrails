#!/usr/bin/env bash
# Part G: look up retail prices for B1s and B2s Linux VMs in the sandbox region.
# Uses the public Azure Retail Prices API (no sign-in). Monthly figure = hourly price x 730 hours.
# Prices change over time; the report shows the figures from December 2026.
# Usage: bash scripts/06-pricing.sh
source "$(dirname "${BASH_SOURCE[0]}")/00-variables.sh"

curl -s -G "https://prices.azure.com/api/retail/prices" \
  --data-urlencode "\$filter=serviceName eq 'Virtual Machines' and armRegionName eq '$LOC' and priceType eq 'Consumption' and (skuName eq 'B1s' or skuName eq 'B2s')" \
  | jq -r '.Items[] | select(.productName | test("Windows") | not) | select(.meterName | test("Spot|Low Priority") | not) | "\(.skuName)   $\(.retailPrice) per hour   about $\(.retailPrice * 730 * 100 | round / 100) per month"'
