<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import AppHeader from '@/components/common/AppHeader.vue'
import AppFooter from '@/components/common/AppFooter.vue'

const route = useRoute()

// 判断是否为简洁模式的页面（个人中心、课程学习页面）
const isSimpleLayout = computed(() => {
  return ['profile', 'course-learning'].includes(route.name as string)
})
</script>

<template>
  <a-layout class="app-layout">
    <!-- Header -->
    <AppHeader />

    <!-- Main Content -->
    <a-layout-content class="main-content">
      <router-view />
    </a-layout-content>

    <!-- Footer -->
    <AppFooter :is-simple="isSimpleLayout" />
  </a-layout>
</template>

<style lang="less">
// 全局样式重置
* {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  font-family:
    -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell',
    'Open Sans', 'Helvetica Neue', sans-serif;
}
.app-layout {
  min-height: 100vh;
}

// 自定义滚动条样式
::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;

  &:hover {
    background: #a8a8a8;
  }
}
</style>
