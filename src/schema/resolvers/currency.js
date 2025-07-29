export default async function currencyResolver(args, { endpoint }) {
  const response = await endpoint.get('currencies')
  return response.data
}
