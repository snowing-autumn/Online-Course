<template>
  <div class="exam-view">
    <div class="exam-layout">
      <!-- 左侧考试侧栏 -->
      <ExamSlide
        :currentExam="currentExam"
        :currentQuestionIndex="currentQuestionIndex"
        :remainingTime="remainingTime"
        @question-go-to="goToQuestion"
        @exam-submit="confirmSubmitExam"
      />

      <!-- 右侧内容区 -->
      <main class="exam-main">
        <!-- 考试未开始：只显示开始按钮 -->
        <div v-if="!examInProgress" class="start-exam-container">
          <a-button
            type="primary"
            size="large"
            @click="showExamConfirmDialog"
            :disabled="!currentExam"
            :loading="loadingQuestions"
          >
            开始考试
          </a-button>
        </div>

        <!-- 考试题目展示 -->
        <div v-else class="exam-question-view">
          <a-card class="exam-question-card">
            <div class="exam-header">
              <h3>{{ currentExam?.title }}</h3>
            </div>

            <div v-if="currentQuestion" class="current-questions">
              <QuestionDisplay
                v-for="(question, index) in currentExam?.questions || []"
                :key="question.id"
                :question="question"
                :question-number="index + 1"
                :rows="6"
                @answer-change="handleAnswerChange"
                @click="goToQuestion(index)"
              />

              <div class="question-actions">
                <a-button @click="previousQuestion" :disabled="currentQuestionIndex === 0">
                  上一题
                </a-button>
                <a-button
                  type="primary"
                  @click="nextQuestion"
                  :disabled="currentQuestionIndex === (currentExam?.questions?.length || 0) - 1"
                >
                  下一题
                </a-button>
                <a-button type="danger" @click="confirmSubmitExam"> 提交考试 </a-button>
              </div>
            </div>
          </a-card>
        </div>
      </main>
    </div>

    <!-- 考试确认对话框 -->
    <a-modal
      v-model:visible="showExamConfirm"
      title="考试确认"
      :closable="true"
      :maskClosable="false"
      @cancel="cancelExamStart"
    >
      <template #footer>
        <a-button key="back" @click="cancelExamStart">取消</a-button>
        <a-button key="submit" type="primary" @click="confirmStartExam">确认开始</a-button>
      </template>
      <div class="exam-confirm-content">
        <p><strong>考试名称：</strong>{{ currentExam?.title }}</p>
        <p><strong>考试时长：</strong>{{ currentExam?.duration }} 分钟</p>
        <p><strong>题目数量：</strong>{{ currentExam?.questions?.length || 0 }} 题</p>
        <div class="exam-rules">
          <h4>考试须知：</h4>
          <ul>
            <li>考试开始后计时器将自动启动，请合理安排答题时间</li>
            <li>考试时间结束后，系统将自动提交您的答案</li>
            <li>请勿在考试过程中刷新页面或离开考试界面</li>
          </ul>
        </div>
      </div>
    </a-modal>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onUnmounted, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { message, Modal } from 'ant-design-vue'
import { useAssessmentStore } from '@/stores/assignment'
import { useUserStore } from '@/stores/user'
import QuestionDisplay from '@/components/common/QuestionDisplay.vue'
import ExamSlide from '@/components/learn/ExamSlide.vue'
import type { Exam, Course, Question } from '@/interface/inferface'

interface Props {
  currentCourse: Course
}

const { currentCourse } = defineProps<Props>()
const router = useRouter()
const route = useRoute()

const assessmentStore = useAssessmentStore()
const userStore = useUserStore()

const examInProgress = ref(false)
const showExamConfirm = ref(false)
const currentQuestionIndex = ref(0)
const remainingTime = ref(0)
const examTimer = ref(0)
const loadingQuestions = ref(false)

const currentExam = ref<Exam | null>(null)

onMounted(async () => {
  if (!currentCourse.id || !userStore.user?.id) {
    return
  }
  await assessmentStore.fetchExams(currentCourse.id)
  currentExam.value = assessmentStore.exams[currentCourse.id] || null
})

const currentQuestion = computed(() => {
  if (currentExam.value && examInProgress.value) {
    return currentExam.value.questions?.[currentQuestionIndex.value] || null
  }
  return null
})

const handleAnswerChange = (question: Question) => {
  console.log(question.answer)
  currentExam.value!.questions!.find((q) => q.id === question.id)!.answer = question.answer
  console.log(currentExam.value!.questions)
}

// 显示考试确认对话框
const showExamConfirmDialog = async () => {
  if (!currentExam.value) {
    message.warning('请先选择一个考试')
    return
  }
  loadingQuestions.value = true
  try {
    await assessmentStore.fetchExamQuestions(currentExam.value.id)
    const questions = assessmentStore.questions[currentExam.value.id] || []
    currentExam.value = { ...currentExam.value, questions }
    showExamConfirm.value = true
  } catch (error) {
    message.error('获取考试题目失败')
    console.error(error)
  } finally {
    loadingQuestions.value = false
  }
}

// 取消开始考试
const cancelExamStart = () => {
  showExamConfirm.value = false
}

// 确认开始考试
const confirmStartExam = () => {
  if (currentExam.value) {
    startExam(currentExam.value)
    showExamConfirm.value = false
  }
}

// 确认提交考试
const confirmSubmitExam = () => {
  Modal.confirm({
    title: '确认提交',
    content: '您确定要提交考试吗？提交后将无法修改答案。',
    okText: '确认提交',
    cancelText: '继续答题',
    onOk: () => {
      handleExamSubmit()
    },
  })
}

// 方法
const startExam = async (examData: Exam) => {
  try {
    examInProgress.value = true
    currentQuestionIndex.value = 0
    remainingTime.value = examData.duration * 60

    // 开始计时器
    examTimer.value = setInterval(() => {
      remainingTime.value--
      if (remainingTime.value <= 0) {
        handleExamSubmit()
      }
    }, 1000)

    message.success(`考试已开始，时长 ${examData.duration} 分钟`)
  } catch (error) {
    message.error('考试开始失败')
    console.log(error)
  }
}

const handleExamSubmit = async () => {
  try {
    if (examTimer.value != 0) {
      clearInterval(examTimer.value)
      examTimer.value = 0
    }

    // if (currentExam.value) {
    //   await assessmentStore.submitExam(currentExam.value.id)
    // }

    examInProgress.value = false
    currentQuestionIndex.value = 0
    remainingTime.value = 0

    message.success('考试提交成功！')

    // 跳转回考试列表
    await router.push({
      name: 'course-lesson',
      params: { id: currentCourse.id },
    })
  } catch (error) {
    message.error('考试提交失败')
    console.log(error)
  }
}

const goToQuestion = (index: number) => {
  if (
    index >= 0 &&
    currentExam.value &&
    currentExam.value.questions &&
    index < currentExam.value.questions.length
  ) {
    currentQuestionIndex.value = index
  }
}

const previousQuestion = () => {
  if (currentQuestionIndex.value > 0) {
    currentQuestionIndex.value--
  }
}

const nextQuestion = () => {
  if (
    currentExam.value &&
    currentExam.value.questions &&
    currentQuestionIndex.value < currentExam.value.questions.length - 1
  ) {
    currentQuestionIndex.value++
  }
}

onUnmounted(() => {
  // 清理计时器
  if (examTimer.value) {
    clearInterval(examTimer.value)
  }
})
</script>

<style lang="less" scoped>
.exam-view {
  min-width: 280px;

  .exam-layout {
    display: flex;
    gap: 24px;
  }

  .exam-main {
    flex: 1;

    .start-exam-container {
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 300px;
    }
  }

  .exam-confirm-content {
    padding: 10px 0;

    p {
      margin-bottom: 12px;
      font-size: 14px;
    }

    .exam-rules {
      margin-top: 16px;
      padding: 12px;
      background-color: #f5f5f5;
      border-radius: 4px;

      h4 {
        margin-bottom: 8px;
        color: #1890ff;
      }

      ul {
        padding-left: 20px;

        li {
          margin-bottom: 6px;
          line-height: 1.5;
        }
      }
    }
  }

  .exam-question-view {
    .exam-question-card {
      .exam-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
      }

      .current-questions {
        .question-actions {
          display: flex;
          justify-content: space-between;
          padding-top: 24px;
          margin-top: 20px;
          border-top: 1px solid #f0f0f0;
        }
      }
    }
  }
}
</style>
