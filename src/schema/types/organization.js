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
