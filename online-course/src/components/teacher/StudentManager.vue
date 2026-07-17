<template>
  <div class="student-management-content">
    <h3>学生管理</h3>

    <!-- 课程选择和搜索 -->
    <a-card class="filter-card" style="margin-bottom: 24px">
      <a-row :gutter="16" align="middle">
        <a-col :span="8">
          <span style="margin-right: 8px">选择课程：</span>
          <a-select v-model:value="selectedCourseId" style="width: 200px" placeholder="请选择课程">
            <a-select-option v-for="c in courseList" :key="c.id" :value="c.id">{{ c.title }}</a-select-option>
          </a-select>
        </a-col>
        <a-col :span="8">
          <a-input-search v-model:value="searchKeyword" placeholder="搜索学生姓名/邮箱" @search="handleSearch" allow-clear />
        </a-col>
        <a-col :span="8" style="text-align: right">
          <a-space>
            <a-statistic title="总学生数" :value="filteredStudents.length" :value-style="{ fontSize: '20px' }" />
          </a-space>
        </a-col>
      </a-row>
    </a-card>

    <!-- 学生列表 -->
    <a-card title="课程学生列表" class="student-list-card">
      <a-table
        :columns="studentColumns"
        :data-source="filteredStudents"
        :pagination="{ pageSize: 10, showTotal: (total: number) => `共 ${total} 名学生` }"
        row-key="id"
      >
        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'student'">
            <div style="display: flex; align-items: center; gap: 8px">
              <a-avatar :style="{ backgroundColor: record.avatarColor }">{{ record.name.charAt(0) }}</a-avatar>
              <div>
                <div style="font-weight: 500">{{ record.name }}</div>
                <div style="font-size: 12px; color: #999">{{ record.email }}</div>
              </div>
            </div>
          </template>
          <template v-if="column.key === 'progress'">
            <a-progress :percent="record.progress" size="small" :status="record.progress >= 100 ? 'success' : 'active'" />
          </template>
          <template v-if="column.key === 'homeworkRate'">
            <span :style="{ color: record.homeworkRate >= 80 ? '#52c41a' : record.homeworkRate >= 50 ? '#faad14' : '#f5222d' }">
              {{ record.homeworkRate }}%
            </span>
          </template>
          <template v-if="column.key === 'status'">
            <a-tag :color="record.status === 'active' ? 'green' : record.status === 'inactive' ? 'default' : 'red'">
              {{ record.status === 'active' ? '活跃' : record.status === 'inactive' ? '不活跃' : '已退课' }}
            </a-tag>
          </template>
          <template v-if="column.key === 'actions'">
            <a-space>
              <a-button size="small" @click="viewStudentProgress(record)">查看进度</a-button>
              <a-button size="small" @click="sendMessage(record)">发送消息</a-button>
              <a-popconfirm title="确定要移除该学生并退款吗？" @confirm="removeStudent(record)">
                <a-button size="small" danger>删除并退款</a-button>
              </a-popconfirm>
            </a-space>
          </template>
        </template>
      </a-table>
    </a-card>

    <!-- 学生详情弹窗 -->
    <a-modal v-model:open="detailModalVisible" title="学生学习详情" width="700px" :footer="null">
      <div v-if="selectedStudent">
        <a-descriptions bordered :column="2" size="small">
          <a-descriptions-item label="学生姓名">{{ selectedStudent.name }}</a-descriptions-item>
          <a-descriptions-item label="邮箱">{{ selectedStudent.email }}</a-descriptions-item>
          <a-descriptions-item label="加入时间">{{ selectedStudent.joinDate }}</a-descriptions-item>
          <a-descriptions-item label="最后学习">{{ selectedStudent.lastStudy }}</a-descriptions-item>
          <a-descriptions-item label="学习进度" :span="2">
            <a-progress :percent="selectedStudent.progress" />
          </a-descriptions-item>
          <a-descriptions-item label="学习时长">{{ selectedStudent.studyHours }} 小时</a-descriptions-item>
          <a-descriptions-item label="作业完成率">{{ selectedStudent.homeworkRate }}%</a-descriptions-item>
          <a-descriptions-item label="考试成绩">{{ selectedStudent.examScore ?? '未参加' }}</a-descriptions-item>
          <a-descriptions-item label="评论数">{{ selectedStudent.commentCount }} 条</a-descriptions-item>
        </a-descriptions>

        <a-divider>章节学习进度</a-divider>
        <a-list :data-source="studentChapterProgress" size="small">
          <template #renderItem="{ item }">
            <a-list-item>
              <a-list-item-meta :title="item.chapterTitle">
                <template #description>
                  <a-progress :percent="item.progress" size="small" style="width: 300px" />
                </template>
              </a-list-item-meta>
              <span style="color: #999">{{ item.completedLessons }}/{{ item.totalLessons }} 课时</span>
            </a-list-item>
          </template>
        </a-list>
      </div>
    </a-modal>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { message } from 'ant-design-vue'

interface StudentItem {
  id: number
  name: string
  email: string
  avatarColor: string
  joinDate: string
  lastStudy: string
  progress: number
  studyHours: number
  homeworkRate: number
  examScore: number | null
  commentCount: number
  status: 'active' | 'inactive' | 'removed'
}

// TODO: 替换为 GET /api/course/teacher/{teacherId}/courses
const courseList = ref([
  { id: 1, title: 'Vue.js 3.0 完整开发教程' },
  { id: 2, title: 'React从入门到精通' },
  { id: 3, title: 'Node.js后端开发' },
])
const selectedCourseId = ref(1)
const searchKeyword = ref('')

// TODO: 替换为 GET /api/course/{courseId}/students
const courseStudents = ref<StudentItem[]>([
  { id: 1, name: '张三', email: 'zhangsan@example.com', avatarColor: '#1890ff', joinDate: '2025-02-01', lastStudy: '2小时前', progress: 85, studyHours: 42, homeworkRate: 100, examScore: 88, commentCount: 12, status: 'active' },
  { id: 2, name: '李四', email: 'lisi@example.com', avatarColor: '#52c41a', joinDate: '2025-02-05', lastStudy: '1天前', progress: 72, studyHours: 35, homeworkRate: 85, examScore: 75, commentCount: 8, status: 'active' },
  { id: 3, name: '王五', email: 'wangwu@example.com', avatarColor: '#faad14', joinDate: '2025-02-10', lastStudy: '3天前', progress: 45, studyHours: 18, homeworkRate: 60, examScore: null, commentCount: 3, status: 'active' },
  { id: 4, name: '赵六', email: 'zhaoliu@example.com', avatarColor: '#f5222d', joinDate: '2025-02-15', lastStudy: '1周前', progress: 30, studyHours: 12, homeworkRate: 40, examScore: null, commentCount: 1, status: 'inactive' },
  { id: 5, name: '孙七', email: 'sunqi@example.com', avatarColor: '#722ed1', joinDate: '2025-03-01', lastStudy: '5小时前', progress: 92, studyHours: 50, homeworkRate: 95, examScore: 92, commentCount: 15, status: 'active' },
  { id: 6, name: '周八', email: 'zhouba@example.com', avatarColor: '#13c2c2', joinDate: '2025-03-10', lastStudy: '2天前', progress: 60, studyHours: 25, homeworkRate: 70, examScore: 68, commentCount: 5, status: 'active' },
  { id: 7, name: '吴九', email: 'wujiu@example.com', avatarColor: '#eb2f96', joinDate: '2025-03-15', lastStudy: '刚刚', progress: 38, studyHours: 15, homeworkRate: 50, examScore: null, commentCount: 2, status: 'active' },
  { id: 8, name: '郑十', email: 'zhengshi@example.com', avatarColor: '#2f54eb', joinDate: '2025-04-01', lastStudy: '2周前', progress: 15, studyHours: 6, homeworkRate: 20, examScore: null, commentCount: 0, status: 'inactive' },
])

const filteredStudents = computed(() => {
  if (!searchKeyword.value) return courseStudents.value
  const kw = searchKeyword.value.toLowerCase()
  return courseStudents.value.filter(
    (s) => s.name.toLowerCase().includes(kw) || s.email.toLowerCase().includes(kw),
  )
})

const studentColumns = [
  { title: '学生', key: 'student', width: 220 },
  { title: '加入时间', dataIndex: 'joinDate', key: 'joinDate', width: 120, sorter: (a: StudentItem, b: StudentItem) => new Date(a.joinDate).getTime() - new Date(b.joinDate).getTime() },
  { title: '最后学习', dataIndex: 'lastStudy', key: 'lastStudy', width: 100 },
  { title: '学习进度', key: 'progress', width: 180, sorter: (a: StudentItem, b: StudentItem) => a.progress - b.progress },
  { title: '作业完成率', key: 'homeworkRate', width: 100, sorter: (a: StudentItem, b: StudentItem) => a.homeworkRate - b.homeworkRate },
  { title: '状态', key: 'status', width: 80 },
  { title: '操作', key: 'actions', width: 260 },
]

const handleSearch = () => {
  // 搜索由 computed 自动处理
}

// 学生详情
const detailModalVisible = ref(false)
const selectedStudent = ref<StudentItem | null>(null)

// TODO: 替换为 GET /api/course/{courseId}/student/{studentId}/chapter-progress
const studentChapterProgress = ref([
  { chapterTitle: '第1章 Vue.js 基础入门', progress: 100, completedLessons: 3, totalLessons: 3 },
  { chapterTitle: '第2章 组件化开发', progress: 67, completedLessons: 2, totalLessons: 3 },
  { chapterTitle: '第3章 Vue Router 与 Pinia', progress: 50, completedLessons: 1, totalLessons: 2 },
])

const viewStudentProgress = (record: StudentItem) => {
  selectedStudent.value = record
  detailModalVisible.value = true
  // TODO: GET /api/course/{courseId}/student/{studentId}/chapter-progress
}

const sendMessage = (record: StudentItem) => {
  // TODO: POST /api/notification/send
  message.info(`向 ${record.name} 发送消息`)
}

const removeStudent = (record: StudentItem) => {
  // TODO: POST /api/course/{courseId}/student/{studentId}/remove-refund
  courseStudents.value = courseStudents.value.filter((s) => s.id !== record.id)
  message.success(`已移除学生 ${record.name} 并发起退款`)
}
</script>

<style lang="less" scoped>
.student-management-content {
  h3 {
    margin-bottom: 24px;
    color: #333;
    font-size: 20px;
    font-weight: 600;
  }
}
</style>
