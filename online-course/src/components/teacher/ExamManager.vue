<template>
  <div class="exam-management-content">
    <h3>考试管理</h3>

    <!-- 课程选择 -->
    <a-card class="filter-card" style="margin-bottom: 24px">
      <a-space>
        <span>选择课程：</span>
        <a-select v-model:value="selectedCourseId" style="width: 200px" placeholder="请选择课程">
          <a-select-option v-for="c in courseList" :key="c.id" :value="c.id">{{ c.title }}</a-select-option>
        </a-select>
      </a-space>
    </a-card>

    <!-- 期末考试设置 -->
    <a-card title="期末考试设置" class="exam-settings-card">
      <a-form :model="examSettings" layout="vertical">
        <a-row :gutter="24">
          <a-col :span="12">
            <a-form-item label="考试标题">
              <a-input v-model:value="examSettings.title" placeholder="请输入考试标题" />
            </a-form-item>
          </a-col>
          <a-col :span="12">
            <a-form-item label="考试时长（分钟）">
              <a-input-number v-model:value="examSettings.duration" :min="30" :max="180" style="width: 100%" />
            </a-form-item>
          </a-col>
          <a-col :span="12">
            <a-form-item label="考试开始时间">
              <a-date-picker
                v-model:value="examSettings.startTime"
                show-time
                style="width: 100%"
                placeholder="选择考试开始时间"
              />
            </a-form-item>
          </a-col>
          <a-col :span="12">
            <a-form-item label="及格分数">
              <a-input-number v-model:value="examSettings.passingScore" :min="0" :max="100" style="width: 100%" />
            </a-form-item>
          </a-col>
          <a-col :span="24">
            <a-form-item label="考试说明">
              <a-textarea v-model:value="examSettings.description" :rows="3" placeholder="请输入考试说明和注意事项" />
            </a-form-item>
          </a-col>
          <a-col :span="24">
            <a-form-item>
              <a-space>
                <a-button type="primary" @click="saveExamSettings">保存设置</a-button>
                <a-button @click="editExamQuestions">编辑题目 ({{ examQuestionCount }}题)</a-button>
                <a-button @click="publishExamNotice">发布考试公告</a-button>
                <a-tag :color="examSettings.status === 'ACTIVE' ? 'green' : 'default'">
                  {{ examSettings.status === 'ACTIVE' ? '已发布' : '未发布' }}
                </a-tag>
              </a-space>
            </a-form-item>
          </a-col>
        </a-row>
      </a-form>
    </a-card>

    <!-- 考试统计 -->
    <a-card title="考试统计" style="margin-top: 24px">
      <a-row :gutter="24">
        <a-col :span="6">
          <a-statistic title="参加考试人数" :value="examStats.totalParticipants" suffix="人" />
        </a-col>
        <a-col :span="6">
          <a-statistic title="已批改" :value="examStats.gradedCount" suffix="人" :value-style="{ color: '#52c41a' }" />
        </a-col>
        <a-col :span="6">
          <a-statistic title="平均分" :value="examStats.averageScore" suffix="分" :value-style="{ color: '#1890ff' }" />
        </a-col>
        <a-col :span="6">
          <a-statistic title="及格率" :value="examStats.passRate" suffix="%" :value-style="{ color: examStats.passRate >= 60 ? '#52c41a' : '#f5222d' }" />
        </a-col>
      </a-row>
    </a-card>

    <!-- 学生考试批改 -->
    <a-card title="学生考试批改" style="margin-top: 24px">
      <a-table :columns="examGradingColumns" :data-source="examSubmissions" :pagination="{ pageSize: 10 }" row-key="id">
        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'score'">
            <span v-if="record.score !== null" :style="{ color: record.score >= examSettings.passingScore ? '#52c41a' : '#f5222d' }">
              {{ record.score }}分
            </span>
            <span v-else style="color: #faad14">待批改</span>
          </template>
          <template v-if="column.key === 'status'">
            <a-tag :color="record.status === 'GRADED' ? 'green' : record.status === 'SUBMITTED' ? 'blue' : 'orange'">
              {{ record.status === 'GRADED' ? '已批改' : record.status === 'SUBMITTED' ? '已交卷' : '考试中' }}
            </a-tag>
          </template>
          <template v-if="column.key === 'actions'">
            <a-button size="small" type="primary" @click="gradeExam(record)" :disabled="record.status === 'IN_PROGRESS'">
              {{ record.score !== null ? '重新批改' : '批改' }}
            </a-button>
          </template>
        </template>
      </a-table>
    </a-card>

    <!-- 批改弹窗 -->
    <a-modal v-model:open="gradeModalVisible" title="考试批改" width="700px" @ok="submitExamGrade">
      <div v-if="gradingRecord">
        <a-descriptions bordered :column="2" size="small" style="margin-bottom: 16px">
          <a-descriptions-item label="学生姓名">{{ gradingRecord.studentName }}</a-descriptions-item>
          <a-descriptions-item label="交卷时间">{{ gradingRecord.submittedAt }}</a-descriptions-item>
          <a-descriptions-item label="用时">{{ gradingRecord.usedTime }}分钟</a-descriptions-item>
          <a-descriptions-item label="客观题得分">{{ gradingRecord.objectiveScore }}分</a-descriptions-item>
        </a-descriptions>
        <a-divider>主观题评分</a-divider>
        <a-form layout="vertical">
          <a-form-item label="主观题得分">
            <a-input-number v-model:value="gradeForm.subjectiveScore" :min="0" :max="40" style="width: 200px" />
            <span style="margin-left: 8px; color: #999">/ 40分</span>
          </a-form-item>
          <a-form-item label="总评">
            <a-textarea v-model:value="gradeForm.feedback" :rows="3" placeholder="请输入考试总评" />
          </a-form-item>
        </a-form>
      </div>
    </a-modal>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { message } from 'ant-design-vue'

interface ExamSubmissionItem {
  id: number
  studentName: string
  submittedAt: string
  usedTime: number
  objectiveScore: number
  score: number | null
  status: 'IN_PROGRESS' | 'SUBMITTED' | 'GRADED'
}

// TODO: 替换为 GET /api/course/teacher/{teacherId}/courses
const courseList = ref([
  { id: 1, title: 'Vue.js 3.0 完整开发教程' },
  { id: 2, title: 'React从入门到精通' },
])
const selectedCourseId = ref(1)

// TODO: 替换为 GET /api/exam/course/{courseId}
const examSettings = reactive({
  id: 1,
  title: 'Vue.js 3.0 期末考试',
  startTime: null as Date | null,
  duration: 120,
  passingScore: 60,
  description: '本考试涵盖课程全部内容，包含选择题、填空题和编程题。请在考试时间内独立完成，禁止抄袭。',
  status: 'ACTIVE' as 'ACTIVE' | 'INACTIVE',
  totalScore: 100,
})

const examQuestionCount = ref(25)

// TODO: 替换为 GET /api/exam/{examId}/statistics
const examStats = reactive({
  totalParticipants: 98,
  gradedCount: 76,
  averageScore: 78.5,
  passRate: 82,
})

// TODO: 替换为 GET /api/exam/{examId}/submissions
const examSubmissions = ref<ExamSubmissionItem[]>([
  { id: 1, studentName: '张三', submittedAt: '2025-06-15 10:45', usedTime: 105, objectiveScore: 52, score: 88, status: 'GRADED' },
  { id: 2, studentName: '李四', submittedAt: '2025-06-15 10:58', usedTime: 118, objectiveScore: 48, score: 75, status: 'GRADED' },
  { id: 3, studentName: '王五', submittedAt: '2025-06-15 10:30', usedTime: 90, objectiveScore: 56, score: 92, status: 'GRADED' },
  { id: 4, studentName: '赵六', submittedAt: '2025-06-15 11:00', usedTime: 120, objectiveScore: 44, score: null, status: 'SUBMITTED' },
  { id: 5, studentName: '孙七', submittedAt: '2025-06-15 10:50', usedTime: 110, objectiveScore: 38, score: null, status: 'SUBMITTED' },
  { id: 6, studentName: '周八', submittedAt: '', usedTime: 0, objectiveScore: 0, score: null, status: 'IN_PROGRESS' },
])

const examGradingColumns = [
  { title: '学生姓名', dataIndex: 'studentName', key: 'studentName' },
  { title: '交卷时间', dataIndex: 'submittedAt', key: 'submittedAt' },
  { title: '用时(分钟)', dataIndex: 'usedTime', key: 'usedTime', width: 100 },
  { title: '客观题得分', dataIndex: 'objectiveScore', key: 'objectiveScore', width: 110 },
  { title: '状态', key: 'status', width: 100 },
  { title: '总成绩', key: 'score', width: 100 },
  { title: '操作', key: 'actions', width: 120 },
]

const saveExamSettings = () => {
  // TODO: PUT /api/exam/{examId}
  message.success('考试设置已保存')
}

const editExamQuestions = () => {
  // TODO: 跳转到题目编辑页或弹出编辑窗口
  message.info('题目编辑功能开发中')
}

const publishExamNotice = () => {
  // TODO: POST /api/notification/exam/{examId}/publish
  message.success('考试公告已发布')
}

// 批改
const gradeModalVisible = ref(false)
const gradingRecord = ref<ExamSubmissionItem | null>(null)
const gradeForm = reactive({ subjectiveScore: 0, feedback: '' })

const gradeExam = (record: ExamSubmissionItem) => {
  gradingRecord.value = record
  gradeForm.subjectiveScore = record.score !== null ? record.score - record.objectiveScore : 0
  gradeForm.feedback = ''
  gradeModalVisible.value = true
}

const submitExamGrade = () => {
  // TODO: POST /api/exam/submission/{submissionId}/grade
  if (gradingRecord.value) {
    gradingRecord.value.score = gradingRecord.value.objectiveScore + gradeForm.subjectiveScore
    gradingRecord.value.status = 'GRADED'
    message.success('批改成功')
  }
  gradeModalVisible.value = false
}
</script>

<style lang="less" scoped>
.exam-management-content {
  h3 {
    margin-bottom: 24px;
    color: #333;
    font-size: 20px;
    font-weight: 600;
  }
}
</style>
