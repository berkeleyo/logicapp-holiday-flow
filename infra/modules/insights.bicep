param location string
param name string

resource ai 'Microsoft.Insights/components@2022-06-15' = {
  name: name
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    IngestionMode: 'LogAnalytics'
  }
}

output connectionString string = ai.properties.ConnectionString
