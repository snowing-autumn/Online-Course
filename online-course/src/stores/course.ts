import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'
import type {
  Course,
  Chapter,
  StudyProgress,
  WatchRecord,
  UpdateWatchRecordRequest,
} from '@/interface/inferface'

export const useCourseStore = defineStore('course', {
  state: () => ({
    currentCourse: null as Course | null,
    courseChapters: [] as Chapter[],
    hotCourses: [] as Course[],
    highRatedCourses: [] as Course[],
    searchResultCourses: [] as Course[],
    myCourses: [] as Course[],
    schools: [] as string[],

    studyProgress: [] as StudyProgress[],
    watchRecords: [] as WatchRecord[],

    loading: false,
    error: null as string | null,
  }),

  getters: {
    currentCourseChapterCount: (state) => state.courseChapters.length,

    currentCourseLessonCount: (state) => {
      return state.courseChapters.reduce((total, chapter) => {
        return total + (chapter.lessons?.length || 0)
      }, 0)
    },
  },
  actions: {
    async fetchMyCourses(studentId: number, courseIds: number[]) {
      if (courseIds.length === 0) {
        this.myCourses = []
        return
      }
      this.loading = true
      this.error = null
      try {
        const courses: Course[] = []
        for (const courseId of courseIds) {
          const searchRes = await fetch('/api/course/search', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ id:courseId}),
          })
          const searchData = await searchRes.json()
          if (searchData.code !== 200) continue
          const found = (searchData.data || []).find((c: Course) => c.id === courseId)
          if (!found) continue

          let progress = 0
          try {
            const chaptersRes = await authFetch<Chapter[]>(
              `/api/chapter/course/${courseId}/with-lessons`,
            )
            const chapters = chaptersRes.code === 200 ? chaptersRes.data || [] : []
            const totalLessons = chapters.reduce(
              (sum, ch) => sum + (ch.lessons?.length || 0),
              0,
            )

            if (totalLessons > 0) {
              const recordsRes = await authFetch<WatchRecord[]>(
                `/api/watch-record/${studentId}/${courseId}`,
              )
              const records = recordsRes.code === 200 ? recordsRes.data || [] : []
              const completedLessons = records.filter((r) => r.isCompleted).length
              progress = Math.round((completedLessons / totalLessons) * 100)
            }
          } catch {
            // 进度获取失败不影响课程展示
          }

          courses.push({
            ...found,
            coverUrl: found.coverUrl || `/images/${found.id}.jpg`,
            progress,
          })
        }
        this.myCourses = courses
      } catch (error) {
        console.error('获取我的课程失败:', error)
        this.error = error instanceof Error ? error.message : '获取我的课程失败'
      } finally {
        this.loading = false
      }
    },

    async fetchCourseChapters(courseId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Chapter[]>(`/api/chapter/course/${courseId}/with-lessons`)
        if (data.code === 200) {
          this.courseChapters = data.data || []
        } else {
          throw new Error(data.message || '获取课程章节失败')
        }
      } catch (error) {
        console.error('获取课程章节失败:', error)
        this.error = error instanceof Error ? error.message : '获取课程章节失败'
      } finally {
        this.loading = false
      }
    },

    async fetchHotCourses() {
      this.loading = true
      this.error = null
      try {
        const response = await fetch('/api/course/popular')
        const data = await response.json()
        if (data.code === 200) {
          this.hotCourses = (data.data || []).map((item: Course) => ({
            ...item,
            coverUrl: item.coverUrl || `/images/${item.id}.jpg`,
          }))
        } else {
          throw new Error(data.message || '获取热门课程失败')
        }
      } catch (error) {
        console.error('获取热门课程失败:', error)
        this.error = error instanceof Error ? error.message : '获取热门课程失败'
      } finally {
        this.loading = false
      }
    },

    async fetchHighRatedCourses() {
      this.loading = true
      this.error = null
      try {
        const response = await fetch('/api/course/high-rated')
        const data = await response.json()
        if (data.code === 200) {
          this.highRatedCourses = (data.data || []).map((item: Course) => ({
            ...item,
            coverUrl: item.coverUrl || `/images/${item.id}.jpg`,
          }))
        } else {
          throw new Error(data.message || '获取高评分课程失败')
        }
      } catch (error) {
        console.error('获取高评分课程失败:', error)
        this.error = error instanceof Error ? error.message : '获取高评分课程失败'
      } finally {
        this.loading = false
      }
    },

    async fetchSchools() {
      try {
        const response = await fetch('/api/course/schools')
        const data = await response.json()
        if (data.code === 200) {
          this.schools = data.data || []
        } else {
          throw new Error(data.message || '获取学校列表失败')
        }
      } catch (error) {
        console.error('获取学校列表失败:', error)
      }
    },

    async searchCourses(searchParams: {
      status?: string
      category?: string
      isFree?: boolean
      school?: string
      keyword?: string
    }) {
      console.log('搜索参数:', searchParams)
      this.loading = true
      this.error = null
      try {
        const response = await fetch('/api/course/search', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify(searchParams),
        })
        const data = await response.json()
        if (data.code === 200) {
          this.searchResultCourses = (data.data || []).map((item: Course) => ({
            ...item,
            coverUrl: item.coverUrl || `/images/${item.id}.jpg`,
          }))
        } else {
          throw new Error(data.message || '搜索课程失败')
        }
      } catch (error) {
        console.error('搜索课程失败:', error)
        this.error = error instanceof Error ? error.message : '搜索课程失败'
      } finally {
        this.loading = false
      }
    },

    async fetchSearchCourses(keyword: string) {
      await this.searchCourses({ keyword })
    },

    async fetchStudyProgress(userId: number, lessonId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<StudyProgress>(`/api/study/progress?userId=${userId}&lessonId=${lessonId}`)
        if (data.code === 200) {
          const progress = data.data
          if (progress) {
            const existingIndex = this.studyProgress.findIndex(
              (p) => p.lessonId === lessonId && p.studentId === userId,
            )
            if (existingIndex >= 0) {
              this.studyProgress[existingIndex] = progress
            } else {
              this.studyProgress.push(progress)
            }
          }
        }
      } catch (error) {
        console.error('获取学习进度失败:', error)
      } finally {
        this.loading = false
      }
    },

    setCurrentCourse(courseId: number) {
      for (const course of this.hotCourses)
        if (course.id === courseId) {
          this.currentCourse = course
          return
        }
      for (const course of this.highRatedCourses)
        if (course.id === courseId) {
          this.currentCourse = course
          return
        }
      for (const course of this.searchResultCourses)
        if (course.id === courseId) {
          this.currentCourse = course
          return
        }
    },

    clearError() {
      this.error = null
    },

    async uploadCourseProgress(progress: StudyProgress) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch('/api/study/progress', {
          method: 'POST',
          body: JSON.stringify(progress),
        })
        if (data.code === 200) {
          await this.fetchStudyProgress(progress.studentId, progress.lessonId)
        } else {
          throw new Error(data.message || '上传学习进度失败')
        }
      } catch (error) {
        console.error('上传学习进度失败:', error)
        this.error = error instanceof Error ? error.message : '上传学习进度失败'
      } finally {
        this.loading = false
      }
    },

    async updateWatchRecord(request: UpdateWatchRecordRequest) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch('/api/watch-record/update', {
          method: 'POST',
          body: JSON.stringify(request),
        })
        if (data.code === 200) {
          console.log('观看记录更新成功')
          this.updateLocalLessonWatchStatus(
            request.lessonId,
            request.watchDuration,
            request.lastPosition,
          )
        } else {
          throw new Error(data.message || '更新观看记录失败')
        }
      } catch (error) {
        console.error('更新观看记录失败:', error)
        this.error = error instanceof Error ? error.message : '更新观看记录失败'
      } finally {
        this.loading = false
      }
    },

    async fetchWatchRecords(studentId: number, courseId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<WatchRecord[]>(`/api/watch-record/${studentId}/${courseId}`)
        if (data.code === 200) {
          this.watchRecords = data.data || []
          this.updateChaptersWithWatchRecords()
        } else {
          throw new Error(data.message || '获取观看记录失败')
        }
      } catch (error) {
        console.error('获取观看记录失败:', error)
        this.error = error instanceof Error ? error.message : '获取观看记录失败'
      } finally {
        this.loading = false
      }
    },

    updateLocalLessonWatchStatus(lessonId: number, watchDuration: number, lastPosition: number) {
      this.courseChapters.forEach((chapter) => {
        if (chapter.lessons) {
          chapter.lessons.forEach((lesson) => {
            if (lesson.id === lessonId) {
              lesson.watchDuration = watchDuration
              lesson.lastPosition = lastPosition
              lesson.watchProgress =
                lesson.duration > 0 ? Math.round((watchDuration / lesson.duration) * 100) : 0
              lesson.isCompleted = lesson.watchProgress >= 95
            }
          })
        }
      })
    },

    updateChaptersWithWatchRecords() {
      this.courseChapters.forEach((chapter) => {
        if (chapter.lessons) {
          chapter.lessons.forEach((lesson) => {
            const watchRecord = this.watchRecords.find((record) => record.lessonId === lesson.id)
            if (watchRecord) {
              lesson.watchDuration = watchRecord.watchDuration
              lesson.watchProgress = watchRecord.watchProgress
              lesson.isCompleted = watchRecord.isCompleted
              lesson.lastPosition = watchRecord.lastPosition
            }
          })
        }
      })
    },
  },
})
