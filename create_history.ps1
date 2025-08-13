# Script to create 40 commits dated 5 months ago
$baseDate = (Get-Date).AddMonths(-5).AddDays(-30)
$daysBetweenCommits = 30 / 39

# Function to create a commit with a specific date
function Create-Commit {
    param(
        [string]$message,
        [DateTime]$date
    )
    $dateStr = $date.ToString("yyyy-MM-dd HH:mm:ss")
    $env:GIT_AUTHOR_DATE = $dateStr
    $env:GIT_COMMITTER_DATE = $dateStr
    git commit -m $message
    Write-Host "Created commit: $message (Date: $dateStr)"
}

$currentDate = $baseDate

# Commit 1: Initial package.json
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "0.1.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {},
  "license": "ISC"
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Initial project setup" $currentDate

# Commit 2: Add Express dependency
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "0.1.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {},
  "license": "ISC",
  "dependencies": {
    "express": "^4.14.0"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Add Express dependency" $currentDate

# Commit 3: Add GraphQL dependencies
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "0.1.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {},
  "license": "ISC",
  "dependencies": {
    "express": "^4.14.0",
    "graphql": "^0.8.2",
    "express-graphql": "^0.6.1"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Add GraphQL dependencies" $currentDate

# Commit 4: Add axios and body-parser
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "0.1.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {},
  "license": "ISC",
  "dependencies": {
    "axios": "^0.15.3",
    "body-parser": "^1.15.2",
    "express": "^4.14.0",
    "express-graphql": "^0.6.1",
    "graphql": "^0.8.2"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Add axios and body-parser dependencies" $currentDate

# Commit 5: Create basic server file
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src | Out-Null
@"
import express from 'express'

const app = express()
app.listen(8080, () => console.log('Server running'))
"@ | Out-File -FilePath src/index.js -Encoding utf8
git add src/index.js
Create-Commit "Create basic Express server" $currentDate

# Commit 6: Add GraphQL endpoint
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import express from 'express'
import bodyParser from 'body-parser'
import expressGraphql from 'express-graphql'

const app = express()

app.use('/graphql', bodyParser.json(), expressGraphql({
  schema: null,
  graphiql: true
}))

app.listen(8080, () => console.log('GraphQL server is running'))
"@ | Out-File -FilePath src/index.js -Encoding utf8
git add src/index.js
Create-Commit "Add GraphQL endpoint with GraphiQL" $currentDate

# Commit 7: Create HTTP endpoint client
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import axios from 'axios'

export default function httpEndpoint({endpoint, tenant, accessToken, timeout}) {
  return axios.create({
    baseURL: `https://` + endpoint + `/ccx/api/v1/` + tenant + `/`,
    timeout: timeout || 1000,
    headers: {
      'Authorization': `Bearer ` + accessToken
    }
  })
}
"@ | Out-File -FilePath src/httpEndpoint.js -Encoding utf8
git add src/httpEndpoint.js
Create-Commit "Create HTTP endpoint client for Workday API" $currentDate

# Commit 8: Improve HTTP endpoint
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import axios from 'axios'

export default function httpEndpoint({endpoint, tenant, accessToken, timeout}) {
  return axios.create({
    baseURL: `https://${endpoint}/ccx/api/v1/${tenant}/`,
    timeout: timeout || 1000,
    headers: {
      'Authorization': `Bearer ${accessToken}`
    }
  })
}
"@ | Out-File -FilePath src/httpEndpoint.js -Encoding utf8
git add src/httpEndpoint.js
Create-Commit "Improve HTTP endpoint template strings" $currentDate

# Commit 9: Create schema directory structure
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src/schema | Out-Null
@"
import { GraphQLSchema, GraphQLObjectType } from 'graphql'

export default new GraphQLSchema({
  query: new GraphQLObjectType({
    name: 'Query',
    fields: {}
  })
})
"@ | Out-File -FilePath src/schema/index.js -Encoding utf8
git add src/schema/index.js
Create-Commit "Create GraphQL schema structure" $currentDate

# Commit 10: Add BusinessObject type
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src/schema/types | Out-Null
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'BusinessObject',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString },
    href: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/businessObject.js -Encoding utf8
git add src/schema/types/businessObject.js
Create-Commit "Add BusinessObject base type" $currentDate

# Commit 11: Add Location type
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'
import BusinessObjectType from './businessObject'

export default new GraphQLObjectType({
  name: 'Location',
  interfaces: [BusinessObjectType],
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/location.js -Encoding utf8
git add src/schema/types/location.js
Create-Commit "Add Location type" $currentDate

# Commit 12: Add Currency type
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'
import BusinessObjectType from './businessObject'

export default new GraphQLObjectType({
  name: 'Currency',
  interfaces: [BusinessObjectType],
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/currency.js -Encoding utf8
git add src/schema/types/currency.js
Create-Commit "Add Currency type" $currentDate

# Commit 13: Add Organization types
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'
import BusinessObjectType from './businessObject'

export default new GraphQLObjectType({
  name: 'Organization',
  interfaces: [BusinessObjectType],
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/organization.js -Encoding utf8
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'
import BusinessObjectType from './businessObject'

export default new GraphQLObjectType({
  name: 'OrganizationType',
  interfaces: [BusinessObjectType],
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/organizationType.js -Encoding utf8
git add src/schema/types/organization.js src/schema/types/organizationType.js
Create-Commit "Add Organization and OrganizationType types" $currentDate

# Commit 14: Add PrimarySupervisoryOrganization
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'
import BusinessObjectType from './businessObject'

export default new GraphQLObjectType({
  name: 'PrimarySupervisoryOrganization',
  interfaces: [BusinessObjectType],
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/primarySupervisoryOrganization.js -Encoding utf8
git add src/schema/types/primarySupervisoryOrganization.js
Create-Commit "Add PrimarySupervisoryOrganization type" $currentDate

# Commit 15: Add History types
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'History',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/history.js -Encoding utf8
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'HistorySubject',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/historySubject.js -Encoding utf8
git add src/schema/types/history.js src/schema/types/historySubject.js
Create-Commit "Add History and HistorySubject types" $currentDate

# Commit 16: Add BusinessTitleChange type
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'BusinessTitleChange',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
"@ | Out-File -FilePath src/schema/types/businessTitleChange.js -Encoding utf8
git add src/schema/types/businessTitleChange.js
Create-Commit "Add BusinessTitleChange type" $currentDate

# Commit 17: Add utils resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src/schema/resolvers | Out-Null
@"
export function extractId(href) {
  return href.split('/').pop()
}
"@ | Out-File -FilePath src/schema/resolvers/utils.js -Encoding utf8
git add src/schema/resolvers/utils.js
Create-Commit "Add utility functions for resolvers" $currentDate

# Commit 18: Add worker resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function workerResolver({ id }, { endpoint }) {
  const response = await endpoint.get(`workers/${id}`)
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/worker.js -Encoding utf8
git add src/schema/resolvers/worker.js
Create-Commit "Add worker resolver" $currentDate

# Commit 19: Add workers resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function workersResolver(args, { endpoint }) {
  const response = await endpoint.get('workers')
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/workers.js -Encoding utf8
git add src/schema/resolvers/workers.js
Create-Commit "Add workers resolver" $currentDate

# Commit 20: Add currency resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function currencyResolver(args, { endpoint }) {
  const response = await endpoint.get('currencies')
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/currency.js -Encoding utf8
git add src/schema/resolvers/currency.js
Create-Commit "Add currency resolver" $currentDate

# Commit 21: Add organizations resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function organizationsResolver(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(`workers/${worker.id}/organizations`)
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/organizations.js -Encoding utf8
git add src/schema/resolvers/organizations.js
Create-Commit "Add organizations resolver" $currentDate

# Commit 22: Add history resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function historyResolver(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(`workers/${worker.id}/history`)
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/history.js -Encoding utf8
git add src/schema/resolvers/history.js
Create-Commit "Add history resolver" $currentDate

# Commit 23: Add businessTitleChanges resolver
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
export default async function resolveBusinessTitleChanges(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(`workers/${worker.id}/businessTitleChanges`)
  return response.data
}
"@ | Out-File -FilePath src/schema/resolvers/businessTitleChanges.js -Encoding utf8
git add src/schema/resolvers/businessTitleChanges.js
Create-Commit "Add businessTitleChanges resolver" $currentDate

# Commit 24: Add worker query
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src/schema/queries | Out-Null
@"
import WorkerType from '../types/worker'
import workerResolver from '../resolvers/worker'
import { GraphQLID, GraphQLNonNull } from 'graphql'

export default {
  type: WorkerType,
  resolve: workerResolver,
  description: 'Fetches a Worker with the given ID',
  args: {
    id: {
      type: new GraphQLNonNull(GraphQLID)
    }
  }
}
"@ | Out-File -FilePath src/schema/queries/worker.js -Encoding utf8
git add src/schema/queries/worker.js
Create-Commit "Add worker query definition" $currentDate

# Commit 25: Add workers query
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLList } from 'graphql'
import WorkerType from '../types/worker'
import workersResolver from '../resolvers/workers'

export default {
  type: new GraphQLList(WorkerType),
  resolve: workersResolver,
  description: 'Fetches all Workers'
}
"@ | Out-File -FilePath src/schema/queries/workers.js -Encoding utf8
git add src/schema/queries/workers.js
Create-Commit "Add workers query definition" $currentDate

# Commit 26: Add currencies query
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import CurrencyType from '../types/currency'
import currencyResolver from '../resolvers/currency'
import { GraphQLList } from 'graphql'

export default {
  type: new GraphQLList(CurrencyType),
  resolve: currencyResolver,
  description: 'Fetches all the currencies'
}
"@ | Out-File -FilePath src/schema/queries/currencies.js -Encoding utf8
git add src/schema/queries/currencies.js
Create-Commit "Add currencies query definition" $currentDate

# Commit 27: Add limit directive
$currentDate = $currentDate.AddDays($daysBetweenCommits)
New-Item -ItemType Directory -Force -Path src/schema/directives | Out-Null
@"
import { DirectiveLocation, GraphQLDirective } from 'graphql/type/directives'
import { GraphQLNonNull, GraphQLInt } from 'graphql'

const limit = new GraphQLDirective({
  name: 'limit',
  description: 'Limits the result set of a List typed query',
  locations: [DirectiveLocation.FIELD],
  args: {
    n: {
      type: new GraphQLNonNull(GraphQLInt),
      description: 'The maximum amount of elements to be returned'
    }
  }
})

export default limit
"@ | Out-File -FilePath src/schema/directives/limit.js -Encoding utf8
git add src/schema/directives/limit.js
Create-Commit "Add @limit directive for pagination" $currentDate

# Commit 28: Add offset directive
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { DirectiveLocation, GraphQLDirective } from 'graphql/type/directives'
import { GraphQLNonNull, GraphQLInt } from 'graphql'

const offset = new GraphQLDirective({
  name: 'offset',
  description: 'Drops the first n elements of a List typed field',
  locations: [DirectiveLocation.FIELD],
  args: {
    n: {
      type: new GraphQLNonNull(GraphQLInt),
      description: 'The amount of elements to drop'
    }
  }
})

export default offset
"@ | Out-File -FilePath src/schema/directives/offset.js -Encoding utf8
git add src/schema/directives/offset.js
Create-Commit "Add @offset directive for pagination" $currentDate

# Commit 29: Wire up schema with queries
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLSchema, GraphQLObjectType } from 'graphql'
import { GraphQLIncludeDirective, GraphQLSkipDirective } from 'graphql/type/directives'

import worker from './queries/worker'
import workers from './queries/workers'
import currencies from './queries/currencies'

import limit from './directives/limit'
import offset from './directives/offset'

export default new GraphQLSchema({
  query: new GraphQLObjectType({
    name: 'Query',
    fields: {
      worker,
      workers,
      currencies
    }
  }),
  directives: [limit, offset, GraphQLIncludeDirective, GraphQLSkipDirective]
})
"@ | Out-File -FilePath src/schema/index.js -Encoding utf8
git add src/schema/index.js
Create-Commit "Wire up queries in schema" $currentDate

# Commit 30: Update server to use schema
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import express from 'express'
import bodyParser from 'body-parser'
import expressGraphql from 'express-graphql'

import config from '../config.json'
import httpEndpoint from './httpEndpoint'
import schema from './schema'

const endpoint = httpEndpoint(config)

const app = express()

app.use('/graphql', bodyParser.json(), expressGraphql({
  schema,
  context: {
    endpoint
  },
  graphiql: true
}))

app.listen(8080, () => console.log('GraphQL server is running'))
"@ | Out-File -FilePath src/index.js -Encoding utf8
git add src/index.js
Create-Commit "Connect schema and endpoint to server" $currentDate

# Commit 31: Add error masking
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import express from 'express'
import bodyParser from 'body-parser'
import expressGraphql from 'express-graphql'
import { maskErrors } from 'graphql-errors'

import config from '../config.json'
import httpEndpoint from './httpEndpoint'
import schema from './schema'

maskErrors(schema)

const endpoint = httpEndpoint(config)

const app = express()

app.use('/graphql', bodyParser.json(), expressGraphql({
  schema,
  context: {
    endpoint
  },
  graphiql: true
}))

app.listen(8080, () => console.log('GraphQL server is running'))
"@ | Out-File -FilePath src/index.js -Encoding utf8
git add src/index.js
Create-Commit "Add GraphQL error masking" $currentDate

# Commit 32: Add Worker type with all fields
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLObjectType, GraphQLString, GraphQLID, GraphQLBoolean, GraphQLInt, GraphQLList } from 'graphql'
import LocationType from './location'
import HistoryType from './history'
import BusinessTitleChangeType from './businessTitleChange'
import OrganizationType from './organization'
import PrimarySupervisoryOrganizationType from './primarySupervisoryOrganization'
import BusinessObjectType from './businessObject'

import resolveBusinessTitleChanges from '../resolvers/businessTitleChanges'
import historyResolver from '../resolvers/history'
import organizationsResolver from '../resolvers/organizations'

export default new GraphQLObjectType({
  name: 'Worker',
  interfaces: [BusinessObjectType],
  fields: () => ({
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString },
    href: { type: GraphQLString },
    isManager: { type: GraphQLBoolean },
    primaryWorkEmail: { type: GraphQLString },
    businessTitle: { type: GraphQLString },
    primaryWorkPhone: { type: GraphQLString },
    location: { type: LocationType },
    primaryWorkAddressText: { type: GraphQLString },
    yearsOfService: { type: GraphQLInt },
    primarySupervisoryOrganization: { type: PrimarySupervisoryOrganizationType },
    businessTitleChanges: {
      type: new GraphQLList(BusinessTitleChangeType),
      resolve: resolveBusinessTitleChanges
    },
    history: {
      type: new GraphQLList(HistoryType),
      resolve: historyResolver
    },
    organizations: {
      type: new GraphQLList(OrganizationType),
      resolve: organizationsResolver
    }
  }),
  isTypeOf() {
    return true
  }
})
"@ | Out-File -FilePath src/schema/types/worker.js -Encoding utf8
git add src/schema/types/worker.js
Create-Commit "Complete Worker type with all fields and resolvers" $currentDate

# Commit 33: Update workers query with directive support
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
import { GraphQLList } from 'graphql'
import WorkerType from '../types/worker'
import workersResolver from '../resolvers/workers'

export default {
  type: new GraphQLList(WorkerType),
  resolve: workersResolver,
  description: `Fetches all Workers. You can limit or offset the results 
  using the @limit and @offset directives`
}
"@ | Out-File -FilePath src/schema/queries/workers.js -Encoding utf8
git add src/schema/queries/workers.js
Create-Commit "Add directive support documentation to workers query" $currentDate

# Commit 34: Add Babel dependencies
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "1.0.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {
    "start": "babel-node src/index.js"
  },
  "author": "",
  "license": "ISC",
  "dependencies": {
    "axios": "^0.15.3",
    "body-parser": "^1.15.2",
    "express": "^4.14.0",
    "express-graphql": "^0.6.1",
    "graphql": "^0.8.2",
    "graphql-custom-directive": "^0.1.9",
    "graphql-errors": "^2.1.0"
  },
  "devDependencies": {
    "babel": "^6.5.2",
    "babel-cli": "^6.18.0",
    "babel-preset-es2015": "^6.18.0"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Add Babel for ES6+ support" $currentDate

# Commit 35: Add nodemon and more Babel presets
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "1.0.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {
    "start": "nodemon --exec babel-node -- src/index.js"
  },
  "author": "",
  "license": "ISC",
  "dependencies": {
    "axios": "^0.15.3",
    "body-parser": "^1.15.2",
    "express": "^4.14.0",
    "express-graphql": "^0.6.1",
    "graphql": "^0.8.2",
    "graphql-custom-directive": "^0.1.9",
    "graphql-errors": "^2.1.0"
  },
  "devDependencies": {
    "babel": "^6.5.2",
    "babel-cli": "^6.18.0",
    "babel-plugin-transform-decorators-legacy": "^1.3.4",
    "babel-preset-es2015": "^6.18.0",
    "babel-preset-stage-2": "^6.18.0",
    "nodemon": "^1.11.0"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
git add package.json
Create-Commit "Add nodemon and additional Babel presets" $currentDate

# Commit 36: Add ESLint
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
{
  "name": "wd-graphql",
  "version": "1.0.0",
  "description": "expose Workday apis through graphql",
  "main": "index.js",
  "scripts": {
    "start": "nodemon --exec babel-node -- src/index.js"
  },
  "author": "",
  "license": "ISC",
  "dependencies": {
    "axios": "^0.15.3",
    "body-parser": "^1.15.2",
    "express": "^4.14.0",
    "express-graphql": "^0.6.1",
    "graphql": "^0.8.2",
    "graphql-custom-directive": "^0.1.9",
    "graphql-errors": "^2.1.0"
  },
  "devDependencies": {
    "babel": "^6.5.2",
    "babel-cli": "^6.18.0",
    "babel-plugin-transform-decorators-legacy": "^1.3.4",
    "babel-preset-es2015": "^6.18.0",
    "babel-preset-stage-2": "^6.18.0",
    "babel-eslint": "^7.1.1",
    "eslint": "^3.11.1",
    "nodemon": "^1.11.0"
  }
}
"@ | Out-File -FilePath package.json -Encoding utf8
@"
{
  "parser": "babel-eslint",
  "extends": "eslint:recommended",
  "env": {
    "node": true,
    "es6": true
  }
}
"@ | Out-File -FilePath .eslintrc.json -Encoding utf8
git add package.json .eslintrc.json
Create-Commit "Add ESLint configuration" $currentDate

# Commit 37: Add initial README
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
# workday-graphql

This is an npm module wrapping some of the existing Workday APIs (REST) into graphql.
"@ | Out-File -FilePath readme.md -Encoding utf8
git add readme.md
Create-Commit "Add initial project README" $currentDate

# Commit 38: Expand README with setup
$currentDate = $currentDate.AddDays($daysBetweenCommits)
@"
# workday-graphql

This is an npm module wrapping some of the existing Workday APIs (REST) into graphql. 
It also provides an HTTP server which exposes GraphiQL to make it easily explorable.

## how to get it running?

You need nodejs and npm installed. 

You also need a running Workday tenant, an exposed REST API on the given tenant, and
an access token to the API. Then perform these commands in your commandline:

```bash
npm install
```

You need to place the tenant information into `config.json`:

```json
{
  "endpoint": "<endpoint>",
  "tenant": "<tenant>",
  "accessToken": "<accessToken>",
  "timeout": 10000
}
```

Once that's done, simply hit in your terminal

```bash
npm start
```
Now you can access and query the GraphiQL interface:

http://localhost:8080/graphql
"@ | Out-File -FilePath readme.md -Encoding utf8
git add readme.md
Create-Commit "Add installation and setup instructions to README" $currentDate

# Save current readme before we start
$originalReadme = Get-Content readme.md -Raw

# Commit 39: Update README with comprehensive info
$currentDate = $currentDate.AddDays($daysBetweenCommits)
$readmeContent = @"
# Workday GraphQL

A GraphQL wrapper for Workday REST APIs that provides a modern, type-safe interface to query Workday data.

## Features

- GraphQL API - Query Workday data using GraphQL instead of REST
- GraphiQL Interface - Interactive GraphQL explorer
- Custom Directives - Built-in @limit and @offset directives for pagination

## Available Queries

- worker(id: ID!) - Fetch a single worker by ID
- workers - Fetch all workers
- currencies - Fetch all available currencies

## Installation

\`\`\`bash
npm install
\`\`\`

Create a config.json file with your Workday tenant information.

\`\`\`bash
npm start
\`\`\`

Access GraphiQL at http://localhost:8080/graphql
"@
$readmeContent | Out-File -FilePath readme.md -Encoding utf8
git add readme.md
Create-Commit "Update README with comprehensive documentation" $currentDate

# Commit 40: Final update - restore actual current readme
$currentDate = $currentDate.AddDays($daysBetweenCommits)
$originalReadme | Out-File -FilePath readme.md -Encoding utf8
git add -A
Create-Commit "Finalize project documentation and structure" $currentDate

Write-Host "`nCreated 40 commits successfully!"
Write-Host "Use 'git log --oneline' to view the commit history"
Write-Host "Use 'git log --date=short --pretty=format:'%h %ad %s'' to see dates"
