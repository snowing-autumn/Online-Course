<template>
  <aside class="management-sidebar">
    <a-menu
      :selectedKeys="selectedKeys"
      mode="vertical"
      class="management-menu"
    >
      <a-menu-item key="dashboard">
        <router-link to="/teacher/dashboard">
          <BarChartOutlined />
          工作台
        </router-link>
      </a-menu-item>
      <a-menu-item key="courses">
        <router-link to="/teacher/courses">
          <EditOutlined />
          课程调整
        </router-link>
      </a-menu-item>
      <a-menu-item key="homework">
        <router-link to="/teacher/homework">
          <FileTextOutlined />
          作业管理
        </router-link>
      </a-menu-item>
      <a-menu-item key="exam">
        <router-link to="/teacher/exam">
          <FileDoneOutlined />
          考试管理
        </router-link>
      </a-menu-item>
      <a-menu-item key="students">
        <router-link to="/teacher/students">
          <TeamOutlined />
          学生管理
        </router-link>
      </a-menu-item>
      <a-menu-item key="statistics">
        <router-link to="/teacher/statistics">
          <BarChartOutlined />
          统计面板
        </router-link>
      </a-menu-item>
    </a-menu>
  </aside>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import {
  EditOutlined,
  FileTextOutlined,
  FileDoneOutlined,
  TeamOutlined,
  BarChartOutlined,
} from '@ant-design/icons-vue'

const route = useRoute()

// 根据当前路由计算选中的菜单项
const selectedKeys = computed(() => {
  const path = route.path
  if (path.includes('/teacher/dashboard')) return ['dashboard']
  if (path.includes('/teacher/courses')) return ['courses']
  if (path.includes('/teacher/homework')) return ['homework']
  if (path.includes('/teacher/exam')) return ['exam']
  if (path.includes('/teacher/students')) return ['students']
  if (path.includes('/teacher/statistics')) return ['statistics']
  return ['dashboard'] // 默认选中工作台
})
</script>

<style lang="less" scoped>
.management-sidebar {
  width: 240px;
  flex-shrink: 0;

  .management-menu {
    border: 1px solid #f0f0f0;
  }
}

@media (max-width: 768px) {
  .management-sidebar {
    width: 100%;

    .management-menu {
      display: flex;
      overflow-x: auto;

      :deep(.ant-menu-item) {
        flex-shrink: 0;
      }
    }
  }
}
</style>
