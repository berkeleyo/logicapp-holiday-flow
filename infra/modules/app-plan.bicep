param location string
param name string
param skuName string = 'Y1'

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: name
  location: location
  sku: {
    name: skuName
    tier: skuName == 'Y1' ? 'Dynamic' : 'ElasticPremium'
  }
  kind: 'functionapp'
}

output planId string = plan.id
