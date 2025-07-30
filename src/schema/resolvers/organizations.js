export default async function organizationsResolver(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(workers//organizations)
  return response.data
}
