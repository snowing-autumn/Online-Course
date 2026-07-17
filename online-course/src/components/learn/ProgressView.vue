<template>
  <div class="progress-content">
    <h3>学习进度</h3>

    <a-card class="progress-overview-card">
      <div class="progress-stats">
        <div class="progress-circle">
          <a-progress
            type="circle"
            :percent="courseProgress"
            :size="120"
            :stroke-color="courseProgress === 100 ? '#52c41a' : '#1890ff'"
          />
        </div>
        <div class="progress-details">
          <div class="progress-item">
            <span class="label">已完成课时：</span>
            <span class="value">{{ completedLessons }}/{{ totalLessons }}</span>
          </div>
          <div class="progress-item">
            <span class="label">学习时长：</span>
            <span class="value">{{ studyTime }}小时</span>
          </div>
          <div class="progress-item">
            <span class="label">作业完成：</span>
            <span class="value">{{ completedHomeworks }}/{{ totalHomeworks }}</span>
          </div>
          <div class="progress-item">
            <span class="label">考试状态：</span>
            <span class="value">{{ examStatus }}</span>
          </div>
        </div>
      </div>
    </a-card>

    <a-card title="章节进度详情" class="chapter-progress-card">
      <div class="chapter-progress-list">
        <div v-for="chapter in courseChapters" :key="chapter.id" class="chapter-progress-item">
          <h4>{{ chapter.title }}</h4>
          <a-progress :percent="getChapterProgress(chapter)" />
          <span class="chapter-stats">
            {{ getCompletedLessonsCount(chapter) }}/{{ chapter.lessons?.length || 0 }} 已完成
          </span>
        </div>
      </div>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useCourseStore } from '@/stores/course'
import { useAssessmentStore } from '@/stores/assignment'
import { useStudyStore } from '@/stores/study'
import { useUserStore } from '@/stores/user'
import { storeToRefs } from 'pinia'
import type { Chapter } from '@/interface/inferface'

const route = useRoute()
const courseStore = useCourseStore()
const assessmentStore = useAssessmentStore()
const studyStore = useStudyStore()
const userStore = useUserStore()

const { courseChapters } = storeToRefs(courseStore)

const courseId = computed(() => Number(route.params.id))

const totalLessons = computed(() => {
  return courseChapters.value.reduce((total, chapter) => total + (chapter.lessons?.length || 0), 0)
})

const completedLessons = computed(() => {
  return courseChapters.value.reduce((total, chapter) => {
    return total + (chapter.lessons?.filter((lesson) => lesson.isCompleted).length || 0)
  }, 0)
})

const courseProgress = computed(() => {
  if (totalLessons.value === 0) return 0
  return Math.round((completedLessons.value / totalLessons.value) * 100)
})

const totalHomeworks = computed(() => {
  const chapters = assessmentStore.homeworks[courseId.value] || []
  return chapters.reduce((total, chapter) => total + (chapter.homeworks?.length || 0), 0)
})

const completedHomeworks = computed(() => {
  const chapters = assessmentStore.homeworks[courseId.value] || []
  return chapters.reduce((total, chapter) => {
    return total + (chapter.homeworks?.filter((hw) => hw.status === 'DONE').length || 0)
  }, 0)
})

const examStatus = computed(() => {
  const exam = assessmentStore.exams[courseId.value]
  if (!exam || !exam.id) return '暂无考试'
  const submission = assessmentStore.submissions.find((s) => s.examId === exam.id)
  return submission ? '已完成' : '未完成'
})

const studyTime = computed(() => {
  const totalSeconds = studyStore.totalStudyTime
  return Math.round(totalSeconds / 3600 * 10) / 10
})

const getChapterProgress = (chapter: Chapter) => {
  const lessons = chapter.lessons || []
  if (lessons.length === 0) return 0
  const completed = lessons.filter((lesson) => lesson.isCompleted).length
  return Math.round((completed / lessons.length) * 100)
}

const getCompletedLessonsCount = (chapter: Chapter) => {
  return chapter.lessons?.filter((lesson) => lesson.isCompleted).length || 0
}

onMounted(async () => {
  const id = courseId.value
  const userId = userStore.user?.id

  await courseStore.fetchCourseChapters(id)
  await courseStore.fetchWatchRecords(userId as number, id)
  await assessmentStore.fetchHomeworks(id)
  await assessmentStore.fetchHomeworksSubmissions(id, userId as number)
  await assessmentStore.updateHomeworksWithWatchRecords(id)
  await assessmentStore.fetchExams(id)

  if (userId) {
    await studyStore.fetchStatistics(userId)
    await assessmentStore.fetchHomeworksSubmissions(id, userId)
  }
})
</script>

<style lang="less" scoped>
.progress-content {
  h3 {
    font-size: 20px;
    font-weight: 600;
  }

  .progress-overview-card {
    margin-bottom: 24px;

    .progress-stats {
      display: flex;
      gap: 32px;
      align-items: center;

      .progress-details {
        flex: 1;

        .progress-item {
          display: flex;
          justify-content: space-between;
        }
      }
    }
  }

  .chapter-progress-item {
    margin-bottom: 24px;
  }
}
</style>
