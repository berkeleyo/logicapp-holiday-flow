param location string
param name string
param planId string
param appInsightsConnectionString string

resource site 'Microsoft.Web/sites@2023-12-01' = {
  name: name
  location: location
  kind: 'functionapp,workflowapp'
  properties: {
    httpsOnly: true
    siteConfig: {
      appSettings: [
        { name: 'FUNCTIONS_EXTENSION_VERSION', value: '~4' }
        { name: 'FUNCTIONS_WORKER_RUNTIME', value: 'node' }
        { name: 'AzureWebJobsStorage', value: 'SpecialSettingConfiguredByRuntime' }
        { name: 'APPINSIGHTS_CONNECTION_STRING', value: appInsightsConnectionString }
        { name: 'WEBSITE_RUN_FROM_PACKAGE', value: '1' }
      ]
    }
  }
  identity: { type: 'SystemAssigned' }
}

resource plan 'Microsoft.Web/serverfarms@2023-12-01' existing = { id: planId }
output principalId string = site.identity.principalId
