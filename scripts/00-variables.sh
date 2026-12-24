#!/usr/bin/env bash
# Shared variables for every script in this folder.
# Run it with "source", not "bash", so the variables stay in your shell:
#   source scripts/00-variables.sh
# Cloud Shell forgets variables when it reconnects, so source this file again after a reconnect.

# The sandbox supplies one resource group; its name changes in every sandbox.
RG=$(az group list --query "[0].name" -o tsv)
LOC=$(az group show --name "$RG" --query location -o tsv)
RGID=$(az group show --name "$RG" --query id -o tsv)

# Value of the owner tag. Change it, or set OWNER_TAG before sourcing this file.
OWNER_TAG="${OWNER_TAG:-Awe_Oluwasanmi}"

# Built-in policy definition IDs (identical in every tenant).
POLICY=e56962a6-4747-49cd-b67b-bf8b01975c4c   # Allowed locations
TAGPOL=871b6d14-10aa-478d-b590-94f262ecfa99   # Require a tag on resources

export RG LOC RGID OWNER_TAG POLICY TAGPOL
echo "RG=$RG  LOC=$LOC"
echo "POLICY=$POLICY"
echo "TAGPOL=$TAGPOL"
echo "OWNER_TAG=$OWNER_TAG"
