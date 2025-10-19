targetScope = 'subscription'

param location string
param env string
param baseName string = 'holidayflow'
param skuName string = 'Y1'

var rgName = 'rg-${baseName}-${env}'
var appPlanName = 'plan-${baseName}-${env}'
var appName = 'la-${baseName}-${env}'
var kvName = 'kv-${baseName}-${env}'
var aiName = 'ai-${baseName}-${env}'

resource rg 'Microsoft.Resources/resourceGroups@2024-03-01' = {
  name: rgName
  location: location
}

module plan './modules/app-plan.bicep' = {
  name: 'plan'
  scope: rg
  params: { location: location, name: appPlanName, skuName: skuName }
}

module kv './modules/keyvault.bicep' = {
  name: 'kv'
  scope: rg
  params: { location: location, name: kvName }
}

module ai './modules/insights.bicep' = {
  name: 'insights'
  scope: rg
  params: { location: location, name: aiName }
}

module la './modules/logicapp-standard.bicep' = {
  name: 'logicapp'
  scope: rg
  params: {
    location: location
    name: appName
    planId: plan.outputs.planId
    appInsightsConnectionString: ai.outputs.connectionString
  }
}

output resourceGroupName string = rgName
output appName string = appName
output keyVaultName string = kvName
