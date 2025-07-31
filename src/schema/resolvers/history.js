export default async function historyResolver(worker, { endpoint }) {
  if (!worker.id) return []
  const response = await endpoint.get(workers//history)
  return response.data
}
