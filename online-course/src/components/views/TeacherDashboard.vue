<template>
  <div class="teacher-dashboard">
    <!-- 顶部导航 -->
    <div class="dashboard-header">
      <div class="header-content">
        <h2>教师工作台</h2>
        <a-button type="primary" @click="goToProfile">
          <EditOutlined /> 课程管理
        </a-button>
      </div>
    </div>

    <div class="container">
      <!-- 统计面板 -->
      <StatPanel />

      <!-- 图表区域 -->
      <CourseStat />
    </div>

    <!-- 右侧通知栏 -->
    <Notification @view-all="viewAllNotifications" />
  </div>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'
import { message } from 'ant-design-vue'
import { EditOutlined } from '@ant-design/icons-vue'
import StatPanel from '../teacher/StatPanel.vue'
import CourseStat from '../teacher/CourseStat.vue'
import Notification from '../teacher/Notification.vue'

const router = useRouter()

// 方法
const goToProfile = () => {
  router.push('/teacher/profile')
}

const viewAllNotifications = () => {
  message.info('查看全部通知')
}
</script>

<style lang="less" scoped>
.teacher-dashboard {
  display: flex;
  gap: 24px;
  padding: 0;

  .dashboard-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: white;
    border-bottom: 1px solid #f0f0f0;
    z-index: 100;

    .header-content {
      display: flex;
      justify-content: space-between;
      align-items: center;
      max-width: 1400px;
      margin: 0 auto;
      padding: 16px 24px;

      h2 {
        margin: 0;
        color: #333;
        font-size: 20px;
        font-weight: 600;
      }
    }
  }

  .container {
    flex: 1;
    max-width: 1200px;
    margin: 0 auto;
    padding: 88px 24px 24px;
  }
}

@media (max-width: 1200px) {
  .teacher-dashboard {
    flex-direction: column;
  }
}

@media (max-width: 768px) {
  .teacher-dashboard {
    .container {
      padding: 88px 16px 24px;
    }
  }
}
</style>
