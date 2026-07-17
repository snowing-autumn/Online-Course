<template>
  <div class="dashboard-content">
    <h3>教师工作台</h3>

    <!-- 统计面板 -->
    <StatPanel />

    <!-- 图表区域 -->
    <CourseStat />

    <!-- 最近课程动态 -->
    <a-card title="最近课程动态" class="recent-activity-card" style="margin-top: 24px">
      <a-list :data-source="recentActivities" item-layout="horizontal">
        <template #renderItem="{ item }">
          <a-list-item>
            <a-list-item-meta>
              <template #avatar>
                <a-avatar :style="{ backgroundColor: item.color }">
                  {{ item.avatar }}
                </a-avatar>
              </template>
              <template #title>{{ item.title }}</template>
              <template #description>{{ item.description }} · {{ item.time }}</template>
            </a-list-item-meta>
          </a-list-item>
        </template>
      </a-list>
    </a-card>

    <!-- 待办事项 -->
    <a-card title="待办事项" class="todo-card" style="margin-top: 24px">
      <a-list :data-source="todoItems" item-layout="horizontal">
        <template #renderItem="{ item }">
          <a-list-item>
            <template #actions>
              <a-tag :color="item.urgency === 'high' ? 'red' : item.urgency === 'medium' ? 'orange' : 'blue'">
                {{ item.urgency === 'high' ? '紧急' : item.urgency === 'medium' ? '一般' : '低' }}
              </a-tag>
              <a-button size="small" type="primary" @click="handleTodo(item)">处理</a-button>
            </template>
            <a-list-item-meta>
              <template #title>{{ item.title }}</template>
              <template #description>{{ item.description }}</template>
            </a-list-item-meta>
          </a-list-item>
        </template>
      </a-list>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { message } from 'ant-design-vue'
import StatPanel from './StatPanel.vue'
import CourseStat from './CourseStat.vue'

// TODO: 替换为 GET /api/teacher/{teacherId}/recent-activities
const recentActivities = ref([
  {
    avatar: '张',
    color: '#1890ff',
    title: '张三 提交了作业',
    description: '课程「Vue.js 3.0 完整开发教程」- 第3章作业',
    time: '10分钟前',
  },
  {
    avatar: '李',
    color: '#52c41a',
    title: '李四 完成了考试',
    description: '课程「React从入门到精通」- 期末考试',
    time: '30分钟前',
  },
  {
    avatar: '王',
    color: '#faad14',
    title: '王五 发起了退款申请',
    description: '课程「Node.js后端开发」- 申请退款',
    time: '1小时前',
  },
  {
    avatar: '赵',
    color: '#722ed1',
    title: '赵六 提交了课程评价',
    description: '课程「Vue.js 3.0 完整开发教程」- 评分 4.8',
    time: '2小时前',
  },
  {
    avatar: '孙',
    color: '#13c2c2',
    title: '孙七 购买了课程',
    description: '课程「React从入门到精通」- 新增学生',
    time: '3小时前',
  },
])

// TODO: 替换为 GET /api/teacher/{teacherId}/todos
const todoItems = ref([
  {
    id: 1,
    title: '批改待评作业 (12份)',
    description: '「Vue.js 3.0 完整开发教程」第3章 组件化开发 作业',
    urgency: 'high' as const,
  },
  {
    id: 2,
    title: '处理退款申请 (2个)',
    description: '王五、周八 申请退款「Node.js后端开发」',
    urgency: 'high' as const,
  },
  {
    id: 3,
    title: '回复学生提问 (5条)',
    description: '多门课程有未回复的学生提问',
    urgency: 'medium' as const,
  },
  {
    id: 4,
    title: '更新课程章节内容',
    description: '「React从入门到精通」第5章视频需要更新',
    urgency: 'low' as const,
  },
])

const handleTodo = (item: { id: number; title: string }) => {
  message.info(`正在处理: ${item.title}`)
}
</script>

<style lang="less" scoped>
.dashboard-content {
  h3 {
    margin-bottom: 24px;
    color: #333;
    font-size: 20px;
    font-weight: 600;
  }

  .recent-activity-card,
  .todo-card {
    :deep(.ant-list-item-meta-title) {
      margin-bottom: 0;
    }
  }
}
</style>
