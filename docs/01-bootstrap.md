az account set --subscription "sub-platform-management-001"
az group create --name "rg-tfstate-prod-gwc-001" --location "germanywestcentral"
az storage account create \
  --name "sttfstatealzgwc001" \
  --resource-group "rg-tfstate-prod-gwc-001" \
  --location "germanywestcentral" \
  --sku "Standard_ZRS" \
  --min-tls-version "TLS1_2" \
  --allow-blob-public-access false
az role assignment create \
  --assignee "$(az ad signed-in-user show --query id -o tsv)" \
  --role "Storage Blob Data Contributor" \
  --scope "$(az storage account show --name "sttfstatealzgwc001" --resource-group "rg-tfstate-prod-gwc-001" --query id -o tsv)"
az storage container create --name "tfstate" --account-name "sttfstatealzgwc001" --auth-mode login
