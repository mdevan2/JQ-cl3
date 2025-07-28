export default async function workerResolver({ id }, { endpoint }) {
  const response = await endpoint.get(workers/)
  return response.data
}
