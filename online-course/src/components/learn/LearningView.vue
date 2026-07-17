<template>
  <div class="learning-view">
    <div class="learning-layout">
      <!-- 左侧章节导航 -->
      <ChapterSlide
        :chapters="courseStore.courseChapters"
        :current-lesson-id="currentLessonId"
        @lesson-select="handleLessonSelect"
      />

      <!-- 中间内容区域 -->
      <main class="main-content">
        <VideoContainer
          :current-lesson="currentLesson"
          :has-previous-lesson="hasPreviousLesson"
          :has-next-lesson="hasNextLesson"
          @previous-lesson="previousLesson"
          @next-lesson="nextLesson"
          @play-pause="handlePlayPause"
        />
      </main>

      <Notification :notices="notices" :is-collapsed="sidebarCollapsed" @toggle="toggleSidebar" />
    </div>

    <!-- 评论区 -->
    <Discussion
      :comments="comments"
      @comment-submit="handleCommentSubmit"
      @comment-like="handleCommentLike"
      @comment-reply="handleCommentReply"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { message } from 'ant-design-vue'
import { useCourseStore } from '@/stores/course'
import { useUserStore } from '@/stores/user'
import { useCommentStore } from '@/stores/comment'
import { useNotificationStore } from '@/stores/notification'

import ChapterSlide from './ChapterSlide.vue'
import VideoContainer from './VideoContainer.vue'
import Notification from './Notification.vue'
import Discussion from './Discussion.vue'
import type { Lesson, Course, Comment } from '@/interface/inferface'

interface Props {
  currentCourse: Course
}
const { currentCourse } = defineProps<Props>()

const route = useRoute()
const router = useRouter()
const courseStore = useCourseStore()
const userStore = useUserStore()
const commentStore = useCommentStore()
const notificationStore = useNotificationStore()

const sidebarCollapsed = ref(false)
const comments = computed(() => {
  return commentStore.comments[currentLesson.value?.id || 0] || []
})
const notices = computed(() => {
  return notificationStore.courseNotifications[currentCourse.id] || []
})
const currentLessonId = ref(Number(route.params.lessonId) || 1)

const isVideoPlaying = ref(false)
const videoStartTime = ref(0)
const totalWatchTime = ref(0)
const currentPosition = ref(0)
const progressTimer = ref<number | null>(null)

// 计算属性
const currentLesson = computed(() => {
  for (const chapter of courseStore.courseChapters) {
    if (chapter.lessons) {
      const lesson = chapter.lessons.find((l) => l.id === currentLessonId.value)
      if (lesson) return lesson
    }
  }
  return null
})

const hasPreviousLesson = computed(() => {
  // 实现获取上一课逻辑
  return currentLesson.value?.sortOrder !== 1
})

const hasNextLesson = computed(() => {
  // 实现获取下一课逻辑
  const chapterLength =
    courseStore.courseChapters.find((chapter) => chapter.id === currentLesson.value?.chapterId)
      ?.lessons?.length || 0
  return currentLesson.value?.sortOrder !== chapterLength
})

const previousLesson = async () => {
  if (
    currentLesson.value === null ||
    courseStore.courseChapters.length === 0 ||
    courseStore.courseChapters[0].lessons === undefined
  )
    return
  // 实现切换到上一课的逻辑
  if (hasPreviousLesson.value) {
    const previousLesson = currentLesson.value?.sortOrder
      ? courseStore.courseChapters
          .flatMap((chapter) => chapter.lessons)
          .find((lesson) => lesson!.sortOrder === currentLesson.value!.sortOrder - 1)
      : null
    if (previousLesson) {
      await handleLessonSelect(previousLesson)
    }
  }
}

const nextLesson = async () => {
  if (
    currentLesson.value === null ||
    courseStore.courseChapters.length === 0 ||
    courseStore.courseChapters[0].lessons === undefined
  )
    return
  // 实现切换到下一课的逻辑
  if (hasNextLesson.value) {
    const nextLesson = currentLesson.value?.sortOrder
      ? courseStore.courseChapters
          .flatMap((chapter) => chapter.lessons)
          .find((lesson) => lesson!.sortOrder === currentLesson.value!.sortOrder + 1)
      : null
    if (nextLesson) {
      await handleLessonSelect(nextLesson)
    }
  }
}
// 方法
const handleLessonSelect = async (lesson: Lesson) => {
  // 停止当前课时的计时
  stopProgressTimer()

  // 切换到新课时
  currentLessonId.value = lesson.id

  // 重置观看状态
  totalWatchTime.value = lesson.watchDuration || 0
  currentPosition.value = lesson.lastPosition || 0
  isVideoPlaying.value = false

  await router.push({
    name: 'course-lesson',
    params: {
      id: route.params.id,
      lessonId: lesson.id,
    },
  })
}

const toggleSidebar = () => {
  sidebarCollapsed.value = !sidebarCollapsed.value
}

const handlePlayPause = (isPlaying: boolean) => {
  isVideoPlaying.value = isPlaying

  if (isPlaying) {
    // 开始播放，记录开始时间
    videoStartTime.value = Date.now()
    startProgressTimer()
  } else {
    // 暂停播放，累计观看时长
    if (videoStartTime.value > 0) {
      const sessionTime = Math.floor((Date.now() - videoStartTime.value) / 1000)
      totalWatchTime.value += sessionTime
      videoStartTime.value = 0
    }
    stopProgressTimer()
  }
}

// 开始进度定时器
const startProgressTimer = () => {
  if (progressTimer.value) {
    clearInterval(progressTimer.value)
  }

  progressTimer.value = setInterval(async () => {
    if (isVideoPlaying.value && currentLesson.value) {
      // 计算当前总观看时长
      const sessionTime =
        videoStartTime.value > 0 ? Math.floor((Date.now() - videoStartTime.value) / 1000) : 0
      const currentWatchTime = totalWatchTime.value + sessionTime

      // 模拟当前播放位置（实际应该从视频播放器获取）
      currentPosition.value = Math.min(currentPosition.value + 5, currentLesson.value.duration)

      try {
        if (userStore.user?.id && currentLesson.value) {
          await courseStore.updateWatchRecord({
            lessonId: currentLesson.value.id,
            studentId: userStore.user.id,
            watchDuration: currentWatchTime,
            lastPosition: currentPosition.value,
          })
        }
      } catch (error) {
        console.error('更新观看记录失败:', error)
      }
    }
  }, 5000) // 每5秒更新一次
}

// 停止进度定时器
const stopProgressTimer = () => {
  if (progressTimer.value) {
    clearInterval(progressTimer.value)
    progressTimer.value = null
  }
}

const handleCommentSubmit = async (content: string) => {
  if (!userStore.user?.id || !currentLessonId.value) {
    message.error('请先登录并选择课时')
    return
  }
  try {
    const newComment: Comment = {
      lessonId: currentLessonId.value,
      userId: userStore.user?.id,
      content: content,
      isTop: false,
      likeCount: 0,
      replyCount: 0,
      status: 'ACTIVE',
      createdAt: '',
      updatedAt: '',
      userNickname: userStore.user?.nickname || '',
      userAvatarUrl: userStore.user?.avatarUrl || '',
      id: 0,
    }

    // 调用store方法提交评论
    await commentStore.submitComment(newComment)
    message.success('评论发表成功')
    await commentStore.fetchComments(currentLessonId.value)
  } catch (error) {
    message.error('评论发表失败')
    console.log('评论发表失败', error)
  }
}

const handleCommentReply = async (parentCommentId: number, replyContent: string) => {
  if (!userStore.user?.id || !currentLessonId.value) {
    message.error('请先登录并选择课时')
    return
  }
  try {
    const newReply: Comment = {
      lessonId: currentLessonId.value,
      userId: userStore.user?.id,
      content: replyContent,
      isTop: false,
      likeCount: 0,
      replyCount: 0,
      parentId: parentCommentId,
      status: 'ACTIVE',
      createdAt: '',
      updatedAt: '',
      userNickname: userStore.user?.nickname || '',
      userAvatarUrl: userStore.user?.avatarUrl || '',
      id: 0,
    }
    await commentStore.replyComment(newReply)
    message.success('回复发表成功')
    await commentStore.fetchComments(currentLessonId.value)
  } catch (error) {
    message.error('回复发表失败')
    console.log('回复发表失败', error)
  }
}

const handleCommentLike = async (comment: Comment) => {
  if (userStore.user?.id) {
    try {
      await commentStore.likeComment(comment.id, userStore.user.id)
      message.success('点赞成功')
      await commentStore.fetchComments(currentLessonId.value)
    } catch (error) {
      message.error('点赞失败')
      console.error('点赞失败:', error)
    }
  }
}

onMounted(async () => {
  // 加载课程数据
  if (currentCourse) {
    await courseStore.fetchCourseChapters(currentCourse.id)

    if (userStore.user?.id) {
      await Promise.all([
        courseStore.fetchWatchRecords(userStore.user.id, currentCourse.id),
        notificationStore.fetchCourseNotifications(userStore.user.id, currentCourse.id),
      ])
      await commentStore.fetchComments(currentLessonId.value)
    }

    // 初始化当前课时的观看状态
    if (currentLesson.value) {
      totalWatchTime.value = currentLesson.value.watchDuration || 0
      currentPosition.value = currentLesson.value.lastPosition || 0
    }
  }
})

onUnmounted(() => {
  // 组件卸载时停止定时器并保存最终状态
  stopProgressTimer()

  if (currentLesson.value && (isVideoPlaying.value || totalWatchTime.value > 0)) {
    const sessionTime =
      videoStartTime.value > 0 ? Math.floor((Date.now() - videoStartTime.value) / 1000) : 0
    const finalWatchTime = totalWatchTime.value + sessionTime

    // 异步保存，不等待结果
    if (userStore.user?.id && finalWatchTime > 0) {
      courseStore
        .updateWatchRecord({
          lessonId: currentLesson.value.id,
          studentId: userStore.user.id,
          watchDuration: finalWatchTime,
          lastPosition: currentPosition.value,
        })
        .catch((error: unknown) => {
          console.error('保存最终观看记录失败:', error)
        })
    }
  }
})
</script>

<style lang="less" scoped>
.learning-view {
  .learning-layout {
    display: flex;
    gap: 24px;
    margin-bottom: 24px;

    .main-content {
      flex: 1;
    }
  }
}

@media (max-width: 768px) {
  .learning-layout {
    flex-direction: column;
  }
}
</style>
