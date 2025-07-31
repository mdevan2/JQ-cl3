export default async function resolveBusinessTitleChanges(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(workers//businessTitleChanges)
  return response.data
}
