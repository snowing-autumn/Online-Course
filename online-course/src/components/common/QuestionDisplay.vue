<template>
  <div class="question-display">
    <div class="question-header">
      <span class="question-number">{{ questionNumber }}.</span>
      <span class="question-type">{{ getQuestionTypeText(newQuestion.type) }}</span>
      <span v-if="question.score" class="question-score">（{{ newQuestion.score }}分）</span>
    </div>

    <div class="question-content">
      <p class="question-text">{{ newQuestion.question }}</p>

      <!-- 选择题 -->
      <div v-if="question.type === 'SINGLE_CHOICE' || question.type === 'CHOICE'" class="choice-options">
        <a-radio-group v-model:value="newQuestion.answer" :disabled="readonly">
          <div v-for="(text, key) in newQuestion.options" :key="key" class="choice-option">
            <a-radio :value="key"> {{ text }}</a-radio>
          </div>
        </a-radio-group>
      </div>

      <!-- 多选题 -->
      <div v-if="question.type === 'MULTIPLE_CHOICE'" class="choice-options">
        <a-checkbox-group v-model:value="newQuestion.answer" :disabled="readonly">
          <div v-for="(text, key) in newQuestion.options" :key="key" class="choice-option">
            <a-checkbox :value="key">{{ text }}</a-checkbox>
          </div>
        </a-checkbox-group>
      </div>

      <!-- 简答题 -->
      <div v-if="question.type === 'ESSAY'" class="essay-answer">
        <a-textarea
          v-model:value="newQuestion.answer"
          placeholder="请输入你的答案..."
          :rows="rows"
          :disabled="readonly"
        />
      </div>

      <!-- 显示正确答案（查看模式） -->
      <div v-if="showCorrectAnswer && question.correctAnswer" class="correct-answer">
        <div class="answer-label">正确答案：</div>
        <div class="answer-content">
          <span v-if="question.type === 'SINGLE_CHOICE'">
            {{ question.correctAnswer }}. {{ getOptionText(question.correctAnswer) }}
          </span>
          <pre v-else class="essay-correct">{{ question.correctAnswer }}</pre>
        </div>
      </div>

      <!-- 显示得分（查看模式） -->
      <div v-if="showScore && question.userScore !== undefined" class="question-score-display">
        <a-tag :color="getScoreColor(question.userScore, question.score)">
          得分：{{ question.userScore }}/{{ question.score }}
        </a-tag>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import type { Question } from '@/interface/inferface'

interface Props {
  question: Question
  questionNumber: number
  readonly?: boolean
  showCorrectAnswer?: boolean
  showScore?: boolean
  rows?: number
}

interface Emits {
  (e: 'answer-change', question: Question): void
}

const props = withDefaults(defineProps<Props>(), {
  readonly: false,
  showCorrectAnswer: false,
  showScore: false,
  rows: 6,
})

const emit = defineEmits<Emits>()

const newQuestion = ref<Question>(props.question)

// 监听答案变化并发射事件
watch(
  () => newQuestion.value.answer,
  (newAnswer, oldAnswer) => {
    // 只有在答案真正发生变化时才发射事件
    if (newAnswer !== oldAnswer && !props.readonly) {
      emit('answer-change', { ...newQuestion.value })
    }
  },
  { deep: true }
)

const getQuestionTypeText = (type: string) => {
  switch (type) {
    case 'SINGLE_CHOICE':
      return '单选题'
    case 'MULTIPLE_CHOICE':
      return '多选题'
    case 'ESSAY':
      return '问答题'
    case "CHOICE":
      return '选择题'
    case 'FILL_BLANK':
      return '填空题'
    default:
      return '未知类型'
  }
}

const getOptionText = (key: string) => {
  return props.question.options?.[key] || ''
}

const getScoreColor = (userScore: number, totalScore: number | undefined) => {
  if (totalScore === undefined) return 'red'
  const percentage = (userScore / totalScore) * 100
  if (percentage >= 80) return 'green'
  if (percentage >= 60) return 'orange'
  return 'red'
}
</script>

<style lang="less" scoped>
.question-display {
  .question-header {
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 16px;

    .question-number {
      font-weight: 600;
      color: #333;
      font-size: 16px;
    }
  }

  .question-content {
    .choice-option {
      margin-bottom: 12px;
      display: block;
    }

    // 让checkbox垂直排列
    .ant-checkbox-group {
      display: flex;
      flex-direction: column;
    }

    .correct-answer {
      margin-top: 16px;
      padding: 12px;
      background: #f6ffed;
      border: 1px solid #b7eb8f;
      border-radius: 6px;

      .answer-label {
        font-weight: 600;
        color: #52c41a;
        margin-bottom: 8px;
      }

      .answer-content {
        .essay-correct {
          white-space: pre-wrap;
        }
      }
    }
  }
}
</style>
