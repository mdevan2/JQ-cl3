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
