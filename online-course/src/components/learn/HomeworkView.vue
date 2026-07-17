<template>
  <div class="homework-container">
    <HomeworkSlide
      :chapters="homeworks"
      :currentHomeworkId="currentHomeworkId"
      @homework-select="selectHomework"
    />

    <div class="homework-view">
      <div v-if="currentHomework" class="homework-content">
        <a-card class="homework-detail-card">
          <div class="homework-header">
            <h3>{{ currentHomework.title }}</h3>
            <div class="homework-meta">
              <span>截止时间：{{ currentHomework.deadline }}</span>
              <a-tag :color="getHomeworkStatusColor(currentHomework.status)">
                {{ getHomeworkStatusText(currentHomework.status) }}
              </a-tag>
            </div>
            <div class="homework-description">
              <p>{{ currentHomework.description }}</p>
            </div>
          </div>

          <div class="homework-questions">
            <QuestionDisplay
              v-for="(question, index) in currentHomework.questions"
              :key="question.id"
              :question="question"
              :question-number="index + 1"
              :rows="6"
              @answer-change="handleAnswerChange"
            />
          </div>

          <div class="homework-actions">
            <a-button type="primary" size="large" @click="submitHomework"> 提交作业 </a-button>
            <a-button class="save-draft-button" @click="saveHomework"> 保存草稿 </a-button>
          </div>
        </a-card>
      </div>

      <!-- 没有选择作业时的提示 -->
      <div v-else class="no-homework-selected">
        <a-empty description="请从左侧选择一个作业开始答题" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { message } from 'ant-design-vue'
import { useUserStore } from '@/stores/user'
import { useAssessmentStore } from '@/stores/assignment'
import HomeworkSlide from '@/components/learn/HomeworkSlide.vue'
import QuestionDisplay from '@/components/common/QuestionDisplay.vue'
import type { Course, Homework, Question } from '@/interface/inferface'

interface Props {
  currentCourse: Course
}
const { currentCourse } = defineProps<Props>()
const route = useRoute()
const router = useRouter()

const assessmentStore = useAssessmentStore()
const userStore = useUserStore()

const currentHomeworkId = ref(0)
const homeworks = computed(() => assessmentStore.homeworks[currentCourse.id] || [])
const changedAnswers = ref<Map<number, Question>>(new Map()) // 存储变化的答案

const currentHomework = computed(() => {
  for (const chapter of homeworks.value) {
    const homework = chapter.homeworks?.find((hw) => hw.id === currentHomeworkId.value)
    if (homework) {
      homework.questions = assessmentStore.questions[currentHomeworkId.value] || []
      return homework
    }
  }
  return null
})

const selectHomework = (homework: Homework) => {
  currentHomeworkId.value = homework.id
  router.push({
    name: 'course-homework',
    params: { id: route.params.id, homeworkId: homework.id },
  })
  assessmentStore.fetchHomeworkQuestions(currentHomeworkId.value)
  // 清空之前的变化记录
  changedAnswers.value.clear()
}

// 处理答案变化
const handleAnswerChange = (question: Question) => {
  // 将变化的答案存储到Map中
  changedAnswers.value.set(question.id, question)
  console.log('答案已变化:', question)
}

const saveHomework = async () => {
  // 保存所有变化的答案到store
  if (changedAnswers.value.size > 0) {
    changedAnswers.value.forEach((question, questionId) => {
      assessmentStore.saveQuestionAnswer(currentHomeworkId.value, questionId, question.answer)
    })
    message.success(`已保存 ${changedAnswers.value.size} 道题的答案`)
    // 清空变化记录
    changedAnswers.value.clear()
  } else {
    message.info('没有需要保存的答案变化')
  }
}

const submitHomework = async () => {
  message.success('作业提交成功')

  // 跳转回作业列表
  await router.push({
    name: 'course-homework',
    params: { id: route.params.id },
  })
}

const getHomeworkStatusColor = (status: string) => {
  switch (status) {
    case 'completed':
      return 'green'
    case 'pending':
      return 'orange'
    case 'overdue':
      return 'red'
    default:
      return 'default'
  }
}

const getHomeworkStatusText = (status: string) => {
  switch (status) {
    case 'DONE':
      return '已完成'
    case 'NOT_DONE':
      return '待完成'
    case 'OVERDUE':
      return '已逾期'
    default:
      return '未知状态'
  }
}

// 监听路由参数变化

onMounted(async () => {
  if (!currentCourse.id || !userStore.user?.id) {
    return
  }

  await Promise.all([
    assessmentStore.fetchHomeworksSubmissions(currentCourse.id, userStore.user.id),
    assessmentStore.fetchHomeworks(currentCourse.id),
  ])
  assessmentStore.updateHomeworksWithWatchRecords(currentCourse.id)
  currentHomeworkId.value = Number(route.params.homeworkId) || 0
})
</script>

<style lang="less" scoped>
.homework-container {
  display: flex;
  .homework-view {
    flex: 1;
    .homework-header {
      margin-bottom: 24px;

      h3 {
        font-size: 24px;
        font-weight: 600;
      }

      .homework-meta {
        display: flex;
        gap: 24px;
        align-items: center;
        margin-bottom: 16px;
      }

      .homework-description {
        padding: 16px;
        background: #f8f9fa;
        border-radius: 8px;
        border-left: 4px solid #1890ff;
      }
    }

    .homework-actions {
      padding-top: 24px;
      text-align: center;

      .ant-btn {
        margin: 0 8px;
        min-width: 120px;
      }
    }
  }
}
</style>
