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

\\\ash
npm install
\\\

Create a config.json file with your Workday tenant information.

\\\ash
npm start
\\\

Access GraphiQL at http://localhost:8080/graphql
