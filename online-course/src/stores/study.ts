import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'

export interface StudyProgress {
  id: number
  courseId: number
  studentId: number
  lessonId: number
  progress: number // 0-1
  studyTime: number // 秒
  isCompleted: boolean
  lastPosition: number // 秒
  firstStudyAt: string
  lastStudyAt: string
}

export interface StudyStatistics {
  id: number
  userId: number
  date: string
  studyTime: number // 秒
  lessonCount: number
  homeworkCount: number
  examCount: number
  createdAt: string
  updatedAt: string
}

export const useStudyStore = defineStore('study', {
  state: () => ({
    progressMap: {} as { [lessonId: number]: StudyProgress },
    statistics: [] as StudyStatistics[],
    loading: false,
    error: null as string | null,
  }),
  getters: {
    getProgressByLesson: (state) => (lessonId: number) => {
      return state.progressMap[lessonId] || null
    },
    totalStudyTime: (state) => {
      return state.statistics.reduce((total, stat) => total + 60 * stat.studyTime, 0)
    },
    totalLessonsCompleted: (state) => {
      return Object.values(state.progressMap).filter(p => p.isCompleted).length
    },
  },
  actions: {
    async fetchLessonProgress(userId: number, lessonId: number) {
      try {
        const data = await authFetch<StudyProgress>(`/api/study/progress?userId=${userId}&lessonId=${lessonId}`)
        if (data.code === 200 && data.data) {
          this.progressMap[lessonId] = data.data
          return data.data
        } else {
          const defaultProgress: StudyProgress = {
            id: 0,
            courseId: 0,
            studentId: userId,
            lessonId,
            progress: 0,
            studyTime: 0,
            isCompleted: false,
            lastPosition: 0,
            firstStudyAt: new Date().toISOString(),
            lastStudyAt: new Date().toISOString(),
          }
          this.progressMap[lessonId] = defaultProgress
          return defaultProgress
        }
      } catch (error) {
        console.error('获取学习进度失败:', error)
        this.error = error instanceof Error ? error.message : '获取学习进度失败'
        return null
      }
    },

    async fetchStatistics(userId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<StudyStatistics[]>(`/api/study/statistics/${userId}`)
        if (data.code === 200) {
          this.statistics = data.data || []
        } else {
          throw new Error(data.message || '获取学习统计失败')
        }
      } catch (error) {
        console.error('获取学习统计失败:', error)
        this.error = error instanceof Error ? error.message : '获取学习统计失败'
      } finally {
        this.loading = false
      }
    },

    updateLocalProgress(lessonId: number, progress: Partial<StudyProgress>) {
      if (this.progressMap[lessonId]) {
        this.progressMap[lessonId] = { ...this.progressMap[lessonId], ...progress }
      }
    },
  },
})
