import { useUserStore } from '@/stores/user'
import router from '@/router'

export interface ApiResponse<T = unknown> {
  code: number
  message: string
  data: T
}

/**
 * 带 JWT 认证的 fetch 封装，自动注入 Authorization 头并统一处理 401 错误。
 * 所有 store / 组件均应通过此函数发起请求，无需手动传递 token。
 */
export async function authFetch<T = unknown>(
  url: string,
  options: RequestInit = {},
): Promise<ApiResponse<T>> {
  const userStore = useUserStore()
  const token = userStore.token || localStorage.getItem('authToken')

  const headers: Record<string, string> = {
    'Content-Type': 'application/json',
    ...(options.headers as Record<string, string>),
  }

  if (token) {
    headers['Authorization'] = `Bearer ${token}`
  }

  const response = await fetch(url, { ...options, headers })

  if (response.status === 401) {
    userStore.logout()
    router.replace({ name: 'auth' })
    throw new Error('登录已过期，请重新登录')
  }

  const data: ApiResponse<T> = await response.json()

  if (data.code === 401) {
    userStore.logout()
    router.replace({ name: 'auth' })
    throw new Error(data.message || '登录已过期，请重新登录')
  }

  return data
}
