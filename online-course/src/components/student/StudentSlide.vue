<template>
  <aside class="profile-sidebar">
    <a-menu v-model:selectedKeys="selectedKeys" mode="vertical" class="profile-menu">
      <a-menu-item key="courses">
        <router-link to="/profile/courses">
          <BookOutlined />
          课程中心
        </router-link>
      </a-menu-item>
      <a-menu-item key="statistics">
        <router-link to="/profile/statistics">
          <BarChartOutlined />
          学习统计
        </router-link>
      </a-menu-item>
      <a-menu-item key="info">
        <router-link to="/profile/info">
          <UserOutlined />
          个人资料
        </router-link>
      </a-menu-item>
      <a-menu-item key="orders">
        <router-link to="/profile/orders">
          <ShoppingOutlined />
          购买记录
        </router-link>
      </a-menu-item>
    </a-menu>
  </aside>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useRoute } from 'vue-router'
import {
  BookOutlined,
  BarChartOutlined,
  UserOutlined,
  ShoppingOutlined,
} from '@ant-design/icons-vue'

const route = useRoute()

// 根据当前路由计算选中的菜单项
const selectedKeys = computed(() => {
  const path = route.path
  if (path.includes('/profile/courses')) return ['courses']
  if (path.includes('/profile/statistics')) return ['statistics']
  if (path.includes('/profile/info')) return ['info']
  if (path.includes('/profile/orders')) return ['orders']
  return ['courses'] // 默认选中课程中心
})
</script>

<style lang="less" scoped>
.profile-sidebar {
  width: 240px;
  flex-shrink: 0;
}

@media (max-width: 768px) {
  .profile-sidebar {
    width: 100%;

    .profile-menu {
      display: flex;
      overflow-x: auto;

      .ant-menu-item {
        flex-shrink: 0;
      }
    }
  }
}
</style>
