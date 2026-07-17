import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'
import type { Notification } from '@/interface/inferface'

export const useNotificationStore = defineStore('notification', {
  state: () => ({
    courseNotifications: {} as { [courseId: number]: Notification[] },
    userNotifications: [] as Notification[],
    loading: false,
    error: null as string | null,
  }),
  getters: {
    unreadCourseNotifications: (state) => (courseId: number) => {
      return state.courseNotifications[courseId]?.filter((n) => !n.isRead) || []
    },
    unreadUserNotifications: (state) => {
      return state.userNotifications.filter((n) => !n.isRead)
    },
    totalUnreadCount: (state) => {
      const userUnread = state.userNotifications.filter((n) => !n.isRead).length
      const courseUnread = Object.values(state.courseNotifications)
        .flat()
        .filter((n) => !n.isRead).length
      return userUnread + courseUnread
    },
  },
  actions: {
    async fetchCourseNotifications(userId: number, courseId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Notification[]>(
          `/api/notification/course?userId=${userId}&courseId=${courseId}`,
        )
        if (data.code === 200) {
          this.courseNotifications[courseId] = data.data || []
        } else {
          throw new Error(data.message || '获取课程通知失败')
        }
      } catch (error) {
        console.error('获取课程通知失败:', error)
        this.error = error instanceof Error ? error.message : '获取课程通知失败'
      } finally {
        this.loading = false
      }
    },

    async fetchUserNotifications(userId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Notification[]>(`/api/notification/user/${userId}`)
        if (data.code === 200) {
          this.userNotifications = data.data || []
        } else {
          throw new Error(data.message || '获取用户通知失败')
        }
      } catch (error) {
        console.error('获取用户通知失败:', error)
        this.error = error instanceof Error ? error.message : '获取用户通知失败'
      } finally {
        this.loading = false
      }
    },

    markAsRead(notificationId: number) {
      const userNotification = this.userNotifications.find((n) => n.id === notificationId)
      if (userNotification) {
        userNotification.isRead = true
        userNotification.readAt = new Date().toISOString()
      }

      Object.values(this.courseNotifications).forEach((notifications) => {
        const notification = notifications.find((n) => n.id === notificationId)
        if (notification) {
          notification.isRead = true
          notification.readAt = new Date().toISOString()
        }
      })
    },

    markAllAsRead() {
      this.userNotifications.forEach((n) => {
        n.isRead = true
        n.readAt = new Date().toISOString()
      })

      Object.values(this.courseNotifications).forEach((notifications) => {
        notifications.forEach((n) => {
          n.isRead = true
          n.readAt = new Date().toISOString()
        })
      })
    },
  },
})
