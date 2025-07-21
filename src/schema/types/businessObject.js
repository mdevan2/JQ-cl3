import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'BusinessObject',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString },
    href: { type: GraphQLString }
  }
})
