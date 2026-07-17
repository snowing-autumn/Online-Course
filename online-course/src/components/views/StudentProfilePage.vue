<template>
  <div class="profile-page">
    <div class="profile-content">
      <!-- 左侧导航栏 -->
      <StudentSlide />

      <!-- 右侧内容区 -->
      <main class="profile-main">
        <router-view />
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
import StudentSlide from '@/components/student/StudentSlide.vue'
// 移除了不再需要的组件导入和状态管理，现在使用router-view
</script>

<style lang="less" scoped>
.profile-page {
  padding-top: 24px;

  .profile-content {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    gap: 24px;
    align-items: flex-start;
  }

  .profile-main {
    flex: 1;
    min-width: 0;
  }
}

@media (max-width: 768px) {
  .profile-page {
    .profile-content {
      flex-direction: column;
    }
  }
}
</style>
