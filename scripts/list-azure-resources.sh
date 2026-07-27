#!/usr/bin/env bash
# ==============================================================================
# Script: list-azure-resources.sh
# Description: Lists all active resources across your Azure subscription
# ==============================================================================

set -e

echo -e "\033[36mChecking Azure CLI authentication status...\033[0m"

if ! az account show > /dev/null 2>&1; then
    echo -e "\033[33mNot logged in to Azure CLI. Please log in first...\033[0m"
    az login
fi

SUB_NAME=$(az account show --query name -o tsv)
SUB_ID=$(az account show --query id -o tsv)

echo -e "\033[32m--------------------------------------------------\033[0m"
echo -e "\033[32mCurrent Subscription: ${SUB_NAME} (${SUB_ID})\033[0m"
echo -e "\033[32m--------------------------------------------------\033[0m"

echo -e "\n\033[36mFetching Azure resources...\033[0m\n"

az resource list --output table \
    --query "[].{Name:name, Type:type, ResourceGroup:resourceGroup, Location:location, ProvisioningState:provisioningState}"
