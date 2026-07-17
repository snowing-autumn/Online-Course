<template>
  <aside class="info-sidebar" :class="{ collapsed: isCollapsed }">
    <div class="sidebar-toggle" @click="toggleSidebar">
      <DoubleRightOutlined v-if="!isCollapsed" />
      <DoubleLeftOutlined v-else />
    </div>

    <div v-show="!isCollapsed" class="sidebar-content">
      <a-card title="课程简介" class="course-info-card">
        <p>{{ courseStore.currentCourse?.description }}</p>
        <div class="course-meta">
          <div class="meta-item">
            <strong>讲师：</strong>{{ courseStore.currentCourse?.teacherName }}
          </div>
          <div class="meta-item">
            <strong>学校：</strong>{{ courseStore.currentCourse?.school }}
          </div>
          <div class="meta-item">
            <strong>学习人数：</strong>{{ courseStore.currentCourse?.studentCount }}
          </div>
        </div>
      </a-card>

      <a-card title="通知公告" class="notice-card">
        <div class="notice-list">
          <div v-for="notice in notices" :key="notice.id" class="notice-item">
            <h5>{{ notice.title }}</h5>
            <p>{{ notice.content }}</p>
            <span class="notice-date">{{ notice.createdAt }}</span>
          </div>
        </div>
      </a-card>
    </div>
  </aside>
</template>

<script setup lang="ts">
import { DoubleLeftOutlined, DoubleRightOutlined } from '@ant-design/icons-vue'
import { useCourseStore } from '@/stores/course'
import { type Notification } from '@/interface/inferface'
import { onMounted } from 'vue'

interface Props {
  notices: Notification[] | null
  isCollapsed: boolean
}

interface Emits {
  (e: 'toggle'): void
}

const courseStore = useCourseStore()
const props = defineProps<Props>()
const emit = defineEmits<Emits>()

const toggleSidebar = () => {
  emit('toggle')
}

onMounted(() => {
  console.log('notices', props.notices)
})
</script>

<style lang="less" scoped>
.info-sidebar {
  width: 300px;
  position: relative;
  transition: width 0.3s;

  &.collapsed {
    width: 40px;
  }

  .sidebar-toggle {
    position: absolute;
    top: -6px;
    left: -10px;
    width: 24px;
    height: 24px;
    background: #fff;
    border: 1px solid #d9d9d9;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    z-index: 10;

    &:hover {
      background: #f5f5f5;
    }
  }

  .notice-item {
    padding-bottom: 16px;

    h5 {
      font-size: 14px;
      font-weight: 600;
    }

    .notice-date {
      font-size: 12px;
      color: #999;
    }
  }
}
</style>
