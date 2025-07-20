import axios from 'axios'

export default function httpEndpoint({endpoint, tenant, accessToken, timeout}) {
  return axios.create({
    baseURL: https:///ccx/api/v1//,
    timeout: timeout || 1000,
    headers: {
      'Authorization': Bearer 
    }
  })
}
