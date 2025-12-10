resource virtualNetwork 'Microsoft.Network/virtualNetworks@2019-11-01' = {
  name: 'app-network'
  location: 'North Europe'
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    subnets: [
      {
        name: 'SubnetA'
        properties: {
          addressPrefix: '10.0.0.0/24'
        }
      }
      {
        name: 'SubnetB'
        properties: {
          addressPrefix: '10.0.1.0/24'
        }
      }
    ]
  }
}

resource publicIPAddress 'Microsoft.Network/publicIPAddresses@2019-11-01' = {
  name: 'app-ip'
  location: 'North Europe'
  properties: {
    publicIPAllocationMethod: 'Dynamic'
 } 
 tags:{
  id: virtualNetwork.id
 }
}

resource networkInterface 'Microsoft.Network/networkInterfaces@2020-11-01' = {
  name: 'app-interface'
  location: 'North Europe'
  properties: {
    ipConfigurations: [
      {
        name: 'app-ip'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          subnet: {
             id: resourceId('Mircrosoft.Network/virtualNetwork/subnets','app-network','SubnetA')
           }
            publicIPAddress:{
              id: publicIPAddress.id
             }
          }
        }
    ]
    networkSecurityGroup:{
      id: networkSecurityGroup.id
    }
  }
}

resource networkSecurityGroup 'Microsoft.Network/networkSecurityGroups@2019-11-01' = {
  name: 'app-nsg'
  location: 'North Europe'
  properties: {
    securityRules: [
      {
        name: 'Allow-RDP'
        properties: {
          description: 'description'
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '3389'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          access: 'Allow'
          priority: 200
          direction: 'Inbound'
        }
      }
    ]
  }
}

resource storageaccount 'Microsoft.Storage/storageAccounts@2021-02-01' = {
  name: 'storageaccount123456789'
  location: 'North Europe'
  kind: 'StorageV2'
  sku: {
    name: 'standerd_LRS'
  }
}

resource windowsVM 'Microsoft.Compute/virtualMachines@2020-12-01' = {
  name: 'appvm'
  location: 'North Europe'
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2_v2'
    }
    osProfile: {
      computerName: 'appvm'
      adminUsername: 'adminUser'
      adminPassword: 'admin@1234'
    }
    storageProfile: {
      imageReference: {
        publisher: 'MicrosoftWindowsServer'
        offer: 'WindowsServer'
        sku: '2012-R2-Datacenter'
        version: 'latest'
      }
      osDisk: {
        name: 'OsStorage'
        caching: 'ReadWrite'
        createOption: 'FromImage'
      }
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterface.id
        }
      ]
    }
    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
        storageUri: reference(resourceId('Microsoft.Storage/storageAccounts/',toLower('storageaccount123456789'))).primaryEndpoints.blob
      }
    }
  }
}

