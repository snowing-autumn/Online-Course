import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'
import type { User, Notification } from '@/interface/inferface'

export const useUserStore = defineStore('user', {
  state: () => ({
    user: null as User | null,
    token: null as string | null,
    notifications: [] as Notification[],
    loading: false,
    error: null as string | null,
  }),
  getters: {
    isLoggedIn: (state) => !!state.user,
    isTeacher: (state) => state.user?.role === 'TEACHER',
    isStudent: (state) => state.user?.role === 'STUDENT',
    isAdmin: (state) => state.user?.role === 'ADMIN',
    unreadNotifications: (state) => state.notifications.filter((n) => !n.isRead),
  },
  actions: {
    async login(payload: { email: string; password: string }) {
      this.loading = true
      this.error = null
      try {
        const response = await fetch('/api/user/login', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          body: JSON.stringify(payload),
        })

        const data = await response.json()
        if (data.code !== 200) {
          throw new Error(data.message || '登录失败')
        }

        this.user = data.data.user
        this.token = data.data.token

        if (this.token) {
          localStorage.setItem('authToken', this.token)
        }
        if (this.user) {
          localStorage.setItem('authUser', JSON.stringify(this.user))
        }

        return { success: true, user: this.user, token: this.token }
      } catch (error) {
        this.error = error instanceof Error ? error.message : '登录失败'
        throw error
      } finally {
        this.loading = false
      }
    },
    async register(payload: { nickname: string; password: string; email: string }) {
      this.loading = true
      this.error = null
      try {
        const response = await fetch('/api/user/register', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          body: JSON.stringify(payload),
        })
        const data = await response.json()
        if (data.code !== 200) {
          throw new Error(data.message || '注册失败')
        }

        return { success: true, message: '注册成功，请登录' }
      } catch (error) {
        this.error = error instanceof Error ? error.message : '注册失败'
        throw error
      } finally {
        this.loading = false
      }
    },

    logout() {
      this.user = null
      this.token = null
      this.notifications = []
      this.error = null
      localStorage.removeItem('authToken')
      localStorage.removeItem('authUser')
    },

    restoreAuthState() {
      const token = localStorage.getItem('authToken')
      const userJson = localStorage.getItem('authUser')
      if (token && userJson) {
        try {
          this.token = token
          this.user = JSON.parse(userJson) as User
        } catch {
          this.logout()
        }
      } else {
        this.logout()
      }
    },

    async fetchUserNotifications(userId: number) {
      if (!this.token) return

      try {
        const data = await authFetch<Notification[]>(`/api/notification/user/${userId}`)
        if (data.code === 200) {
          this.notifications = data.data || []
        } else {
          throw new Error(data.message || '获取通知失败')
        }
      } catch (error) {
        console.error('获取用户通知失败:', error)
        this.error = error instanceof Error ? error.message : '获取通知失败'
      }
    },
  },
})
