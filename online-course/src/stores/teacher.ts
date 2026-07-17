import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'

export const useTeacherStore = defineStore('teacher', {
  state: () => ({
    todayIncome: 0,
    todayStudents: 0,
    loading: false,
    error: null as string | null,
  }),
  actions: {
    async fetchTodayIncome(teacherId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<number>(`/api/course/teacher/${teacherId}/today-income`)
        if (data.code === 200) {
          this.todayIncome = data.data || 0
        } else {
          throw new Error(data.message || '获取今日收入失败')
        }
      } catch (error) {
        console.error('获取今日收入失败:', error)
        this.error = error instanceof Error ? error.message : '获取今日收入失败'
      } finally {
        this.loading = false
      }
    },

    async fetchTodayStudents(teacherId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<number>(`/api/course/teacher/${teacherId}/today-students`)
        if (data.code === 200) {
          this.todayStudents = data.data || 0
        } else {
          throw new Error(data.message || '获取今日学生数失败')
        }
      } catch (error) {
        console.error('获取今日学生数失败:', error)
        this.error = error instanceof Error ? error.message : '获取今日学生数失败'
      } finally {
        this.loading = false
      }
    },

    async fetchTeacherStats(teacherId: number) {
      await Promise.all([
        this.fetchTodayIncome(teacherId),
        this.fetchTodayStudents(teacherId),
      ])
    },
  },
})
