<template>
  <div class="homework-management-content">
    <h3>作业管理</h3>

    <!-- 课程选择 -->
    <a-card class="filter-card" style="margin-bottom: 24px">
      <a-space>
        <span>选择课程：</span>
        <a-select v-model:value="selectedCourseId" style="width: 200px" placeholder="请选择课程">
          <a-select-option v-for="c in courseList" :key="c.id" :value="c.id">{{ c.title }}</a-select-option>
        </a-select>
      </a-space>
    </a-card>

    <!-- 作业列表 -->
    <a-card title="作业列表" class="homework-list-card">
      <template #extra>
        <a-button type="primary" @click="createHomework"><PlusOutlined /> 创建作业</a-button>
      </template>

      <a-table :columns="homeworkColumns" :data-source="homeworkList" :pagination="{ pageSize: 10 }" row-key="id">
        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'status'">
            <a-tag :color="getHomeworkStatusColor(record.status)">
              {{ getHomeworkStatusText(record.status) }}
            </a-tag>
          </template>
          <template v-if="column.key === 'submitRate'">
            <a-progress :percent="record.submitRate" size="small" :status="record.submitRate >= 80 ? 'success' : 'active'" />
          </template>
          <template v-if="column.key === 'actions'">
            <a-space>
              <a-button size="small" @click="editHomework(record)">编辑</a-button>
              <a-button size="small" @click="viewSubmissions(record)">查看提交</a-button>
              <a-button size="small" danger @click="deleteHomework(record)">删除</a-button>
            </a-space>
          </template>
        </template>
      </a-table>
    </a-card>

    <!-- 学生作业提交（展开查看时显示） -->
    <a-card v-if="selectedHomework" :title="`学生作业提交 - ${selectedHomework.title}`" class="submitted-homework-card" style="margin-top: 24px">
      <template #extra>
        <a-button @click="selectedHomework = null">收起</a-button>
      </template>
      <a-table
        :columns="submittedHomeworkColumns"
        :data-source="submittedHomeworks"
        :pagination="false"
        row-key="id"
      >
        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'score'">
            <span v-if="record.score !== null" :style="{ color: record.score >= 60 ? '#52c41a' : '#f5222d' }">
              {{ record.score }}分
            </span>
            <span v-else style="color: #faad14">待批改</span>
          </template>
          <template v-if="column.key === 'status'">
            <a-tag :color="record.status === 'GRADED' ? 'green' : record.status === 'SUBMITTED' ? 'blue' : 'orange'">
              {{ record.status === 'GRADED' ? '已批改' : record.status === 'SUBMITTED' ? '已提交' : '进行中' }}
            </a-tag>
          </template>
          <template v-if="column.key === 'actions'">
            <a-button size="small" type="primary" @click="gradeStudentHomework(record)">
              {{ record.score !== null ? '重新批改' : '批改' }}
            </a-button>
          </template>
        </template>
      </a-table>
    </a-card>

    <!-- 创建/编辑作业弹窗 -->
    <a-modal v-model:open="homeworkModalVisible" :title="editingHomework ? '编辑作业' : '创建作业'" width="600px" @ok="saveHomework">
      <a-form layout="vertical">
        <a-form-item label="作业标题" :rules="[{ required: true }]">
          <a-input v-model:value="homeworkForm.title" placeholder="请输入作业标题" />
        </a-form-item>
        <a-form-item label="所属章节" :rules="[{ required: true }]">
          <a-select v-model:value="homeworkForm.chapterId" placeholder="请选择章节">
            <a-select-option v-for="ch in chapterList" :key="ch.id" :value="ch.id">{{ ch.title }}</a-select-option>
          </a-select>
        </a-form-item>
        <a-form-item label="作业描述">
          <a-textarea v-model:value="homeworkForm.description" :rows="4" placeholder="请输入作业描述和要求" />
        </a-form-item>
        <a-row :gutter="16">
          <a-col :span="12">
            <a-form-item label="截止时间">
              <a-date-picker v-model:value="homeworkForm.deadline" show-time style="width: 100%" placeholder="选择截止时间" />
            </a-form-item>
          </a-col>
          <a-col :span="12">
            <a-form-item label="总分">
              <a-input-number v-model:value="homeworkForm.totalScore" :min="1" :max="100" style="width: 100%" />
            </a-form-item>
          </a-col>
        </a-row>
      </a-form>
    </a-modal>

    <!-- 批改弹窗 -->
    <a-modal v-model:open="gradeModalVisible" title="批改作业" @ok="submitGrade">
      <a-form layout="vertical">
        <a-form-item label="学生">
          <a-input :value="gradingRecord?.studentName" disabled />
        </a-form-item>
        <a-form-item label="提交内容">
          <div class="submission-content">{{ gradingRecord?.content || '(学生提交的作业内容)' }}</div>
        </a-form-item>
        <a-form-item label="评分">
          <a-input-number v-model:value="gradeForm.score" :min="0" :max="100" style="width: 100%" />
        </a-form-item>
        <a-form-item label="评语">
          <a-textarea v-model:value="gradeForm.feedback" :rows="3" placeholder="请输入评语" />
        </a-form-item>
      </a-form>
    </a-modal>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { message } from 'ant-design-vue'
import { PlusOutlined } from '@ant-design/icons-vue'

interface HomeworkItem {
  id: number
  title: string
  chapterTitle: string
  deadline: string
  totalScore: number
  status: 'active' | 'closed' | 'draft'
  submitCount: number
  totalStudents: number
  submitRate: number
  ungradedCount: number
}

interface SubmittedItem {
  id: number
  studentName: string
  submittedAt: string
  score: number | null
  status: 'IN_PROGRESS' | 'SUBMITTED' | 'GRADED'
  content: string
}

// TODO: 替换为 GET /api/course/teacher/{teacherId}/courses
const courseList = ref([
  { id: 1, title: 'Vue.js 3.0 完整开发教程' },
  { id: 2, title: 'React从入门到精通' },
])
const selectedCourseId = ref(1)

// TODO: 替换为 GET /api/chapter/course/{courseId}
const chapterList = ref([
  { id: 1, title: '第1章 Vue.js 基础入门' },
  { id: 2, title: '第2章 组件化开发' },
  { id: 3, title: '第3章 Vue Router 与 Pinia' },
])

// TODO: 替换为 GET /api/homework/course/{courseId}/teacher
const homeworkList = ref<HomeworkItem[]>([
  { id: 1, title: '模板语法练习', chapterTitle: '第1章 Vue.js 基础入门', deadline: '2025-04-15 23:59', totalScore: 100, status: 'closed', submitCount: 120, totalStudents: 128, submitRate: 94, ungradedCount: 0 },
  { id: 2, title: '组件化实战', chapterTitle: '第2章 组件化开发', deadline: '2025-05-01 23:59', totalScore: 100, status: 'active', submitCount: 85, totalStudents: 128, submitRate: 66, ungradedCount: 12 },
  { id: 3, title: '路由配置作业', chapterTitle: '第3章 Vue Router 与 Pinia', deadline: '2025-05-20 23:59', totalScore: 100, status: 'active', submitCount: 32, totalStudents: 128, submitRate: 25, ungradedCount: 32 },
  { id: 4, title: 'Pinia 状态管理实践', chapterTitle: '第3章 Vue Router 与 Pinia', deadline: '2025-06-01 23:59', totalScore: 80, status: 'draft', submitCount: 0, totalStudents: 128, submitRate: 0, ungradedCount: 0 },
])

const selectedHomework = ref<HomeworkItem | null>(null)

// TODO: 替换为 GET /api/homework/{homeworkId}/submissions
const submittedHomeworks = ref<SubmittedItem[]>([
  { id: 1, studentName: '张三', submittedAt: '2025-04-28 14:30', score: 92, status: 'GRADED', content: '完成了所有组件拆分任务...' },
  { id: 2, studentName: '李四', submittedAt: '2025-04-29 09:15', score: 85, status: 'GRADED', content: '基本完成了组件化改造...' },
  { id: 3, studentName: '王五', submittedAt: '2025-04-30 22:50', score: null, status: 'SUBMITTED', content: '已提交组件代码...' },
  { id: 4, studentName: '赵六', submittedAt: '2025-05-01 08:00', score: null, status: 'SUBMITTED', content: '完成了基础组件...' },
  { id: 5, studentName: '孙七', submittedAt: '', score: null, status: 'IN_PROGRESS', content: '' },
])

const homeworkColumns = [
  { title: '作业标题', dataIndex: 'title', key: 'title' },
  { title: '所属章节', dataIndex: 'chapterTitle', key: 'chapterTitle' },
  { title: '截止时间', dataIndex: 'deadline', key: 'deadline' },
  { title: '总分', dataIndex: 'totalScore', key: 'totalScore', width: 80 },
  { title: '状态', key: 'status', width: 100 },
  { title: '提交率', key: 'submitRate', width: 200 },
  { title: '待批改', dataIndex: 'ungradedCount', key: 'ungradedCount', width: 80 },
  { title: '操作', key: 'actions', width: 220 },
]

const submittedHomeworkColumns = [
  { title: '学生姓名', dataIndex: 'studentName', key: 'studentName' },
  { title: '提交时间', dataIndex: 'submittedAt', key: 'submittedAt' },
  { title: '状态', key: 'status', width: 100 },
  { title: '成绩', key: 'score', width: 100 },
  { title: '操作', key: 'actions', width: 120 },
]

const getHomeworkStatusColor = (status: string) => {
  switch (status) {
    case 'active': return 'green'
    case 'closed': return 'default'
    case 'draft': return 'orange'
    default: return 'default'
  }
}

const getHomeworkStatusText = (status: string) => {
  switch (status) {
    case 'active': return '进行中'
    case 'closed': return '已截止'
    case 'draft': return '草稿'
    default: return status
  }
}

// 创建/编辑作业
const homeworkModalVisible = ref(false)
const editingHomework = ref<HomeworkItem | null>(null)
const homeworkForm = reactive({
  title: '',
  chapterId: null as number | null,
  description: '',
  deadline: null as Date | null,
  totalScore: 100,
})

const createHomework = () => {
  editingHomework.value = null
  Object.assign(homeworkForm, { title: '', chapterId: null, description: '', deadline: null, totalScore: 100 })
  homeworkModalVisible.value = true
}

const editHomework = (record: HomeworkItem) => {
  editingHomework.value = record
  homeworkForm.title = record.title
  homeworkForm.totalScore = record.totalScore
  homeworkModalVisible.value = true
}

const saveHomework = () => {
  if (!homeworkForm.title) {
    message.warning('请输入作业标题')
    return
  }
  // TODO: POST /api/homework 或 PUT /api/homework/{homeworkId}
  message.success(editingHomework.value ? '作业已更新' : '作业已创建')
  homeworkModalVisible.value = false
}

const deleteHomework = (record: HomeworkItem) => {
  // TODO: DELETE /api/homework/{homeworkId}
  homeworkList.value = homeworkList.value.filter((h) => h.id !== record.id)
  message.success('作业已删除')
}

const viewSubmissions = (record: HomeworkItem) => {
  selectedHomework.value = record
  // TODO: GET /api/homework/{homeworkId}/submissions 获取真实数据
}

// 批改
const gradeModalVisible = ref(false)
const gradingRecord = ref<SubmittedItem | null>(null)
const gradeForm = reactive({ score: 0, feedback: '' })

const gradeStudentHomework = (record: SubmittedItem) => {
  gradingRecord.value = record
  gradeForm.score = record.score ?? 0
  gradeForm.feedback = ''
  gradeModalVisible.value = true
}

const submitGrade = () => {
  // TODO: POST /api/homework/submission/{submissionId}/grade
  if (gradingRecord.value) {
    gradingRecord.value.score = gradeForm.score
    gradingRecord.value.status = 'GRADED'
    message.success('批改成功')
  }
  gradeModalVisible.value = false
}
</script>

<style lang="less" scoped>
.homework-management-content {
  h3 {
    margin-bottom: 24px;
    color: #333;
    font-size: 20px;
    font-weight: 600;
  }

  .submission-content {
    padding: 12px;
    background: #f5f5f5;
    border-radius: 4px;
    color: #666;
    min-height: 60px;
  }
}
</style>
