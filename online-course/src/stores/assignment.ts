import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'
import type { Exam, Submission, Question, Chapter } from '@/interface/inferface'

export const useAssessmentStore = defineStore('assessment', {
  state: () => ({
    homeworks: {} as { [courseId: number]: Chapter[] },
    exams: {} as { [courseId: number]: Exam },
    submissions: [] as Submission[],
    questions: {} as { [assessmentId: number]: Question[] },
    loading: false,
    error: null as string | null,
  }),
  actions: {
    async fetchHomeworks(courseId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Chapter[]>(`/api/chapter/course/${courseId}/with-homeworks`)
        if (data.code === 200) {
          this.homeworks[courseId] = data.data || []
        } else {
          throw new Error(data.message || '获取作业失败')
        }
      } catch (error) {
        console.error('获取作业失败:', error)
        this.error = error instanceof Error ? error.message : '获取作业失败'
      } finally {
        this.loading = false
      }
    },

    async fetchHomeworkQuestions(homeworkId: number) {
      try {
        const data = await authFetch<Question[]>(`/api/homework/${homeworkId}/questions`)
        if (data.code === 200) {
          this.questions[homeworkId] =
            data.data.map((q) => {
              return {
                ...q,
                answer: q.type === 'MULTIPLE_CHOICE' ? [] : '',
                options: q.options ? JSON.parse(q.options as unknown as string) : undefined,
              }
            }) || []
        } else {
          throw new Error(data.message || '获取作业题目失败')
        }
      } catch (error) {
        console.error('获取作业题目失败:', error)
        this.error = error instanceof Error ? error.message : '获取作业题目失败'
      }
    },

    async fetchHomeworkSubmission(homeworkId: number, userId: number) {
      try {
        const data = await authFetch<Submission>(
          `/api/homework/${homeworkId}/submission?userId=${userId}`,
        )
        if (data.code === 200 && data.data) {
          this.submissions[homeworkId] = data.data
        }
      } catch (error) {
        console.error('获取作业提交失败:', error)
      }
    },

    async fetchHomeworksSubmissions(courseId: number, userId: number) {
      try {
        const data = await authFetch<Submission[]>(
          `/api/homework/submissions?userId=${userId}&courseId=${courseId}`,
        )
        if (data.code === 200) {
          this.submissions = data.data || []
        } else {
          throw new Error(data.message || '获取作业提交失败')
        }
      } catch (error) {
        console.error('获取作业提交失败:', error)
        this.error = error instanceof Error ? error.message : '获取作业提交失败'
      }
    },

    updateHomeworksWithWatchRecords(courseId: number) {
      this.homeworks[courseId].forEach((chapter) => {
        if (chapter.homeworks) {
          chapter.homeworks.forEach((hw) => {
            const submissionRecord = this.submissions.find((record) => record.homeworkId == hw.id)
            if (submissionRecord) {
              hw.status = 'DONE'
            } else {
              hw.status = 'NOT_DONE'
            }
          })
        }
      })
    },

    async fetchExams(courseId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Exam[]>(`/api/exam/course/${courseId}`)
        if (data.code === 200) {
          this.exams[courseId] = data.data[0] || ({} as Exam)
        } else {
          throw new Error(data.message || '获取考试失败')
        }
      } catch (error) {
        console.error('获取考试失败:', error)
        this.error = error instanceof Error ? error.message : '获取考试失败'
      } finally {
        this.loading = false
      }
    },

    async fetchExamQuestions(examId: number) {
      try {
        const data = await authFetch<Question[]>(`/api/exam/${examId}/questions`)
        if (data.code === 200) {
          this.questions[examId] =
            data.data.map((q) => {
              return {
                ...q,
                answer: q.type === 'MULTIPLE_CHOICE' ? [] : '',
                options: q.options ? JSON.parse(q.options as unknown as string) : undefined,
              }
            }) || []
        } else {
          throw new Error(data.message || '获取考试题目失败')
        }
      } catch (error) {
        console.error('获取考试题目失败:', error)
        this.error = error instanceof Error ? error.message : '获取考试题目失败'
      }
    },

    async fetchExamSubmission(examId: number, userId: number) {
      try {
        const data = await authFetch<Submission>(`/api/exam/${examId}/submission?userId=${userId}`)
        if (data.code === 200 && data.data) {
          this.submissions[examId] = data.data
        }
      } catch (error) {
        console.error('获取考试提交失败:', error)
      }
    },

    async submitExam(examId: number) {
      try {
        const questions = this.questions[examId] || []
        const answers = questions.map((q) => ({
          questionId: q.id,
          answer: q.answer,
        }))
        const data = await authFetch(`/api/exam/${examId}/submit`, {
          method: 'POST',
          body: JSON.stringify({ answers }),
        })
        if (data.code !== 200) {
          throw new Error(data.message || '提交考试失败')
        }
      } catch (error) {
        console.error('提交考试失败:', error)
        throw error
      }
    },

    saveQuestionAnswer(homeworkId: number, questionId: number, answer: string | string[]) {
      const question = this.questions[homeworkId].find((q) => q.id === questionId)
      if (question) {
        question.answer = answer
      }
    },
  },
})
