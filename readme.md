# Workday GraphQL

A GraphQL wrapper for Workday REST APIs that provides a modern, type-safe interface to query Workday data. This project exposes Workday APIs through GraphQL and includes a GraphiQL interface for easy exploration.

## Features

- **GraphQL API** - Query Workday data using GraphQL instead of REST
- **GraphiQL Interface** - Interactive GraphQL explorer at `/graphql`
- **Custom Directives** - Built-in `@limit` and `@offset` directives for pagination
- **Type Safety** - Strongly typed schema with comprehensive type definitions
- **Read-Only** - Safe, read-only access to Workday data (no mutations)

## Available Queries

- `worker(id: ID!)` - Fetch a single worker by ID
- `workers` - Fetch all workers (supports `@limit` and `@offset` directives)
- `currencies` - Fetch all available currencies

## Available Types

- **Worker** - Employee information including:
  - Basic info (id, descriptor, email, phone, business title)
  - Location and address
  - Years of service
  - Primary supervisory organization
  - Business title changes (resolved externally)
  - History records
  - Organizations
- **Currency** - Currency information
- **Location** - Worker location details
- **Organization** - Organizational structure
- **History** - Historical records
- **BusinessTitleChange** - Title change history

## Custom Directives

- `@limit(n: Int!)` - Limits the result set of a List typed query
- `@offset(n: Int!)` - Drops the first n elements of a List typed field

## Prerequisites

- Node.js and npm installed
- A Workday tenant with exposed REST API
- An access token for the Workday API

## Installation

1. Clone the repository:
```bash
git clone https://github.com/miguelmontanez/workday-query.git
cd workday-query
```

2. Install dependencies:
```bash
npm install
```

3. Create a `config.json` file in the root directory with your Workday tenant information:

```json
{
  "endpoint": "<your-workday-endpoint>",
  "tenant": "<your-tenant-name>",
  "accessToken": "<your-access-token>",
  "timeout": 10000
}
```

**Important:** 
- Use a development tenant for testing, as the number of queries can be extensive
- This module is read-only and cannot perform mutations, but it's still recommended to use a non-production environment

## Running the Server

Start the development server:

```bash
npm start
```

The server will start on port 8080. You can access:

- **GraphiQL Interface**: http://localhost:8080/graphql
- **GraphQL Endpoint**: http://localhost:8080/graphql (POST requests)

## Example Queries

### Fetch all workers with pagination:
```graphql
query {
  workers @limit(n: 10) @offset(n: 0) {
    id
    descriptor
    primaryWorkEmail
    businessTitle
    isManager
  }
}
```

### Fetch a specific worker with related data:
```graphql
query {
  worker(id: "WORKER_ID") {
    id
    descriptor
    primaryWorkEmail
    businessTitle
    location {
      id
      descriptor
    }
    primarySupervisoryOrganization {
      id
      descriptor
    }
    yearsOfService
  }
}
```

### Fetch all currencies:
```graphql
query {
  currencies {
    id
    descriptor
  }
}
```

## Project Structure

```
workday-graphql/
├── src/
│   ├── index.js              # Express server setup
│   ├── httpEndpoint.js       # Axios client configuration
│   └── schema/
│       ├── index.js          # GraphQL schema definition
│       ├── queries/          # Query definitions
│       ├── resolvers/        # Data resolvers
│       ├── types/            # GraphQL type definitions
│       └── directives/       # Custom directives (@limit, @offset)
├── package.json
└── readme.md
```

## Technology Stack

- **Express** - Web server framework
- **GraphQL** - Query language and runtime
- **express-graphql** - GraphQL middleware for Express
- **Axios** - HTTP client for Workday API requests
- **Babel** - ES6+ transpilation
- **Nodemon** - Development server with auto-reload

## License

ISC
