<template>
  <div class="notification-sidebar">
    <a-card title="待办通知" class="notification-card">
      <div class="notification-list">
        <div v-if="notificationStore.loading" class="loading-container">
          <a-spin tip="加载通知中..." />
        </div>
        <div v-else-if="notifications.length === 0" class="empty-state">
          <a-empty description="暂无新通知" />
        </div>
        <div v-else v-for="notification in notifications" :key="notification.id" class="notification-item">
          <div class="notification-icon" :class="getNotificationTypeClass(notification.type)">
            <component :is="getNotificationIcon(notification.type)" />
          </div>
          <div class="notification-content">
            <h5>{{ notification.title }}</h5>
            <p>{{ notification.content }}</p>
            <span class="notification-time">{{ formatTime(notification.createdAt) }}</span>
          </div>
          <div class="notification-actions">
            <a-button size="small" type="link" @click="handleNotification(notification)">
              处理
            </a-button>
          </div>
        </div>
      </div>

      <div class="notification-footer">
        <a-button type="link" block @click="$emit('view-all')">
          查看全部通知
        </a-button>
      </div>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { message } from 'ant-design-vue'
import {
  ClockCircleOutlined,
  EditOutlined,
  ExclamationCircleOutlined,
  QuestionCircleOutlined,
  CheckCircleOutlined,
  MessageOutlined
} from '@ant-design/icons-vue'
import { useUserStore } from '@/stores/user'
import { useNotificationStore } from '@/stores/notification'
import type { Notification } from '@/stores/user'

// 定义事件
defineEmits(['view-all'])

const userStore = useUserStore()
const notificationStore = useNotificationStore()

// 使用store中的通知数据
const notifications = computed(() => {
  // 只显示前5条未读通知
  return notificationStore.unreadUserNotifications.slice(0, 5)
})

// 方法
const getNotificationIcon = (type: string) => {
  switch (type) {
    case 'COURSE_UPDATE': return ClockCircleOutlined
    case 'HOMEWORK_GRADE': return EditOutlined
    case 'REFUND_REQUEST': return ExclamationCircleOutlined
    case 'STUDENT_QUESTION': return QuestionCircleOutlined
    case 'COURSE_APPROVED': return CheckCircleOutlined
    default: return MessageOutlined
  }
}

const getNotificationTypeClass = (type: string) => {
  switch (type) {
    case 'COURSE_UPDATE': return 'update'
    case 'HOMEWORK_GRADE': return 'homework'
    case 'REFUND_REQUEST': return 'refund'
    case 'STUDENT_QUESTION': return 'question'
    case 'COURSE_APPROVED': return 'approval'
    default: return 'default'
  }
}

const handleNotification = (notification: Notification) => {
  // 标记为已读
  notificationStore.markAsRead(notification.id)

  // 根据通知类型进行相应处理
  switch (notification.type) {
    case 'HOMEWORK_GRADE':
      message.info('跳转到作业批改页面')
      break
    case 'STUDENT_QUESTION':
      message.info('跳转到问答页面')
      break
    case 'REFUND_REQUEST':
      message.info('跳转到退款审核页面')
      break
    default:
      message.info(`处理通知：${notification.title}`)
  }
}

const formatTime = (timeString: string) => {
  const time = new Date(timeString)
  const now = new Date()
  const diff = Math.floor((now.getTime() - time.getTime()) / 1000)

  if (diff < 60) return '刚刚'
  if (diff < 3600) return `${Math.floor(diff / 60)}分钟前`
  if (diff < 86400) return `${Math.floor(diff / 3600)}小时前`
  if (diff < 2592000) return `${Math.floor(diff / 86400)}天前`
  return time.toLocaleDateString()
}

// 组件挂载时获取通知数据
onMounted(async () => {
  if (userStore.user) {
    await notificationStore.fetchUserNotifications(userStore.user.id)
  }
})
</script>

<style lang="less" scoped>
.notification-sidebar {
  width: 320px;
  flex-shrink: 0;

  .notification-card {
    position: sticky;
    top: 88px;
    max-height: calc(100vh - 120px);

    .notification-list {
      max-height: 500px;
      overflow-y: auto;

      .loading-container,
      .empty-state {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 200px;
        flex-direction: column;
      }

      .notification-item {
        display: flex;
        gap: 12px;
        padding: 16px 0;
        border-bottom: 1px solid #f0f0f0;

        &:last-child {
          border-bottom: none;
        }

        .notification-icon {
          width: 32px;
          height: 32px;
          border-radius: 50%;
          display: flex;
          align-items: center;
          justify-content: center;
          flex-shrink: 0;

          &.update {
            background: #e6f7ff;
            color: #1890ff;
          }

          &.homework {
            background: #fff7e6;
            color: #faad14;
          }

          &.refund {
            background: #fff2f0;
            color: #f5222d;
          }

          &.question {
            background: #f6ffed;
            color: #52c41a;
          }

          &.approval {
            background: #f9f0ff;
            color: #722ed1;
          }
        }

        .notification-content {
          flex: 1;
          min-width: 0;

          h5 {
            margin: 0 0 4px 0;
            color: #333;
            font-size: 14px;
            font-weight: 600;
          }

          p {
            margin: 0 0 8px 0;
            color: #666;
            font-size: 12px;
            line-height: 1.4;
            overflow: hidden;
            text-overflow: ellipsis;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
          }

          .notification-time {
            color: #999;
            font-size: 11px;
          }
        }

        .notification-actions {
          flex-shrink: 0;
        }
      }
    }

    .notification-footer {
      margin-top: 16px;
      padding-top: 16px;
      border-top: 1px solid #f0f0f0;
    }
  }
}

@media (max-width: 1200px) {
  .notification-sidebar {
    width: 100%;

    .notification-card {
      position: static;
      max-height: none;
    }
  }
}
</style>
