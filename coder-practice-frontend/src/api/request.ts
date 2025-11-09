import axios from 'axios'

const apiBaseURL = import.meta.env.VITE_API_BASE || ''

const request = axios.create({
  baseURL: apiBaseURL,
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
})

// 请求拦截器
request.interceptors.request.use(
  (config) => {
    // 可以在这里添加 token
    const token = localStorage.getItem('token')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

// 响应拦截器
request.interceptors.response.use(
  (response) => {
    const res = response.data
    
    // 如果响应有 code 字段，检查是否成功
    if (res.code !== undefined && res.code !== 200) {
      console.error('请求失败:', res.message || '未知错误')
      return Promise.reject(new Error(res.message || '请求失败'))
    }
    
    return res
  },
  (error) => {
    console.error('网络错误:', error.message)
    return Promise.reject(error)
  }
)

export default request
