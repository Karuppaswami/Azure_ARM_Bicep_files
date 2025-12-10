resource virtualNetwork 'Microsoft.Network/virtualNetworks@2019-11-01' = {
  name: 'appnetwork'
  location: 'North Europe'
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    subnets: [for i in range(0,3):{
        name: 'Subnet${i}'
        properties: {
          addressPrefix: '10.0.0.0/24'
        }
      } ]
  }
}

