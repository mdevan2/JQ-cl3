import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'HistorySubject',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
