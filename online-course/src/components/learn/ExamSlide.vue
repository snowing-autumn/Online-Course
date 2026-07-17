<template>
  <aside class="exam-sidebar">
    <!-- 考试时间信息卡片 -->
    <a-card class="exam-timer-card">
      <div class="exam-timer">
        <h4>剩余时间</h4>
        <div class="timer-display">
          <span class="timer-text">{{ formatTime(remainingTime) }}</span>
        </div>
        <a-progress
          :percent="getTimeProgress()"
          :stroke-color="remainingTime < 300 ? '#ff4d4f' : '#1890ff'"
          :show-info="false"
        />
        <div class="exam-info">
          <p>考试时长：{{ currentExam?.duration }}分钟</p>
          <p>总分：{{ currentExam?.totalScore }}分</p>
        </div>
      </div>
    </a-card>

    <!-- 答题进度卡片 -->
    <a-card title="答题进度" class="exam-progress-card">
      <div class="question-grid">
        <div
          v-for="(question, index) in currentExam?.questions || []"
          :key="question.id"
          class="question-indicator"
          :class="{
            answered: question.answer !== '',
            current: currentQuestionIndex === index,
          }"
          @click="goToQuestion(index)"
        >
          {{ index + 1 }}
        </div>
      </div>
      <div class="progress-stats">
        <div class="stats-item">
          <span class="stats-label">已答题：</span>
          <span class="stats-value"
            >{{ answeredCount }}/{{ currentExam?.questions?.length || 0 }}</span
          >
        </div>
        <div class="stats-item">
          <span class="stats-label">完成度：</span>
          <span class="stats-value">{{ Math.round(completionPercentage) }}%</span>
        </div>
      </div>
    </a-card>

    <!-- 考试操作卡片 -->
    <a-card title="考试操作" class="exam-actions-card">
      <div class="exam-actions">
        <a-button type="primary" block @click="$emit('exam-submit')" size="large">
          提交考试
        </a-button>
      </div>

      <div class="exam-tips">
        <a-alert
          message="温馨提示"
          description="请仔细检查答案后再提交，提交后无法修改。建议在时间充足时进行最后检查。"
          type="info"
          show-icon
          :closable="false"
        />
      </div>
    </a-card>
  </aside>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import type { Exam } from '@/interface/inferface'

interface Props {
  currentExam: Exam | null
  currentQuestionIndex: number
  remainingTime: number
}

interface Emits {
  (e: 'question-go-to', index: number): void
  (e: 'exam-submit'): void
  (e: 'exam-pause'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

const answeredCount = computed(() => {
  console.log(props.currentExam?.questions)
  if (!props.currentExam?.questions) return 0
  return props.currentExam.questions.filter((q) => q.answer && q.answer !== '').length
})

const completionPercentage = computed(() => {
  if (!props.currentExam?.questions?.length) return 0
  return (answeredCount.value / props.currentExam.questions.length) * 100
})

const goToQuestion = (index: number) => {
  emit('question-go-to', index)
}

const formatTime = (seconds: number) => {
  const hours = Math.floor(seconds / 3600)
  const minutes = Math.floor((seconds % 3600) / 60)
  const secs = seconds % 60

  if (hours > 0) {
    return `${hours}:${minutes.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`
  }
  return `${minutes}:${secs.toString().padStart(2, '0')}`
}

const getTimeProgress = () => {
  if (!props.currentExam) return 0
  const totalTime = props.currentExam.duration * 60
  return Math.round(((totalTime - props.remainingTime) / totalTime) * 100)
}
</script>

<style lang="less" scoped>
.exam-sidebar {
  width: 280px;

  .exam-timer {
    text-align: center;

    .timer-text {
      font-size: 24px;
      font-weight: 600;
      color: #1890ff;
      font-family: 'Monaco', 'Menlo', monospace;
    }
  }

  .exam-progress-card {
    .question-grid {
      display: grid;
      grid-template-columns: repeat(5, 1fr);
      gap: 8px;
      margin-bottom: 16px;

      .question-indicator {
        aspect-ratio: 1;
        display: flex;
        align-items: center;
        justify-content: center;
        border: 1px solid #d9d9d9;
        border-radius: 4px;
        cursor: pointer;
        transition: all 0.2s;

        &:hover {
          border-color: #1890ff;
          transform: scale(1.05);
        }

        &.answered {
          background: #52c41a;
          color: white;
          border-color: #52c41a;
        }

        &.current {
          background: #1890ff;
          color: white;
          border-color: #1890ff;
          box-shadow: 0 0 8px rgba(24, 144, 255, 0.3);
        }
      }
    }

    .stats-item {
      display: flex;
      justify-content: space-between;
    }
  }

  .exam-actions {
    margin-bottom: 16px;
  }
}
</style>
