import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'History',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
