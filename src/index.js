import express from 'express'
import bodyParser from 'body-parser'
import expressGraphql from 'express-graphql'

const app = express()

app.use('/graphql', bodyParser.json(), expressGraphql({
  schema: null,
  graphiql: true
}))

app.listen(8080, () => console.log('GraphQL server is running'))
