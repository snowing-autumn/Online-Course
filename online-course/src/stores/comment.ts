import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'
import type { Comment } from '@/interface/inferface'

export const useCommentStore = defineStore('comment', {
  state: () => ({
    comments: {} as { [lessonId: number]: Comment[] },
    loading: false,
    error: null as string | null,
  }),
  actions: {
    async fetchComments(lessonId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Comment[]>(`/api/comment/lesson/${lessonId}`)
        if (data.code === 200) {
          const allComments = data.data || []

          const commentMap = new Map<number, Comment>()
          const topLevelComments: Comment[] = []

          allComments.forEach((comment: Comment) => {
            comment.replies = []
            commentMap.set(comment.id, comment)
          })

          allComments.forEach((comment: Comment) => {
            if (comment.parentId === null || comment.parentId === undefined) {
              topLevelComments.push(comment)
            } else {
              const parentComment = commentMap.get(comment.parentId)
              if (parentComment) {
                parentComment.replies!.push(comment)
              } else {
                topLevelComments.push(comment)
              }
            }
          })

          this.comments[lessonId] = topLevelComments
        } else {
          throw new Error(data.message || '获取评论失败')
        }
      } catch (error) {
        console.error('获取评论失败:', error)
        this.error = error instanceof Error ? error.message : '获取评论失败'
      } finally {
        this.loading = false
      }
    },

    async likeComment(commentId: number, userId: number) {
      try {
        const data = await authFetch(`/api/comment/${commentId}/like?userId=${userId}`, {
          method: 'POST',
        })
        if (data.code === 200) {
          this.updateCommentLikeCount(commentId, 1)
          return { success: true, message: '点赞成功' }
        } else {
          throw new Error(data.message || '点赞失败')
        }
      } catch (error) {
        console.error('点赞失败:', error)
        throw error
      }
    },

    async fetchCommentLikes(commentId: number): Promise<number> {
      try {
        const data = await authFetch<number>(`/api/comment/${commentId}/likes`)
        if (data.code === 200) {
          return data.data || 0
        } else {
          throw new Error(data.message || '获取点赞数失败')
        }
      } catch (error) {
        console.error('获取点赞数失败:', error)
        return 0
      }
    },

    async submitComment(comment: Comment) {
      try {
        const data = await authFetch(
          `/api/comment/lesson/${comment.lessonId}?userId=${comment.userId}&content=${comment.content}`,
          { method: 'POST' },
        )
        if (data.code === 200) {
          return { success: true, message: '评论发表成功' }
        } else {
          throw new Error(data.message || '评论发表失败')
        }
      } catch (error) {
        console.error('评论发表失败:', error)
        throw error
      }
    },

    async replyComment(comment: Comment) {
      try {
        const data = await authFetch(
          `/api/comment/${comment.parentId}/reply?userId=${comment.userId}&content=${comment.content}`,
          { method: 'POST' },
        )
        if (data.code === 200) {
          return { success: true, message: '评论回复成功' }
        } else {
          throw new Error(data.message || '评论回复失败')
        }
      } catch (error) {
        console.error('评论回复失败:', error)
        throw error
      }
    },

    updateCommentLikeCount(commentId: number, increment: number) {
      Object.keys(this.comments).forEach((lessonId) => {
        const comments = this.comments[parseInt(lessonId)]
        const comment = comments.find((c) => c.id === commentId)
        if (comment) {
          comment.likeCount += increment
        }
      })
    },
  },
})
