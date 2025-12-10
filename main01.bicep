resource storageaccount 'Microsoft.Storage/storageAccounts@2021-02-01' = {
  name: 'appstorage1234567'
  location:'north europe'
  kind: 'StorageV2'
  sku: {
    name: 'Standard_LRS'
  }
}
