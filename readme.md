# workday-graphql

This is an npm module wrapping some of the existing Workday APIs (REST) into graphql. 
It also provides an HTTP server which exposes GraphiQL to make it easily explorable.

## how to get it running?

You need nodejs and npm installed. 

You also need a running Workday tenant, an exposed REST API on the given tenant, and
an access token to the API. Then perform these commands in your commandline:

`ash
npm install
`

You need to place the tenant information into config.json:

`json
{
  "endpoint": "<endpoint>",
  "tenant": "<tenant>",
  "accessToken": "<accessToken>",
  "timeout": 10000
}
`

Once that's done, simply hit in your terminal

`ash
npm start
`
Now you can access and query the GraphiQL interface:

http://localhost:8080/graphql

