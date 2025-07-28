export default async function workersResolver(args, { endpoint }) {
  const response = await endpoint.get('workers')
  return response.data
}
