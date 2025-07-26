import { GraphQLObjectType, GraphQLString, GraphQLID } from 'graphql'

export default new GraphQLObjectType({
  name: 'BusinessTitleChange',
  fields: {
    id: { type: GraphQLID },
    descriptor: { type: GraphQLString }
  }
})
