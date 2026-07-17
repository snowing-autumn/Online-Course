<template>
  <div class="course-nav">
    <div class="container">
      <div class="nav-content">
        <h2 class="course-title">{{ courseTitle }}</h2>
        <a-menu :selectedKeys="selectedKeys" mode="horizontal" class="course-menu">
          <a-menu-item key="lesson">
            <router-link :to="`/course/${courseId}/lesson`"> 视频课件 </router-link>
          </a-menu-item>
          <a-menu-item key="homework">
            <router-link :to="`/course/${props.courseId}/homework`"> 作业 </router-link>
          </a-menu-item>
          <a-menu-item key="exam">
            <router-link :to="`/course/${props.courseId}/exam`"> 考试 </router-link>
          </a-menu-item>
          <a-menu-item key="progress">
            <router-link :to="`/course/${props.courseId}/progress`"> 学习进度 </router-link>
          </a-menu-item>
        </a-menu>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRoute } from 'vue-router'

interface Props {
  courseTitle: string
  courseId: number
}

const props = defineProps<Props>()
const route = useRoute()

const selectedKeys = computed(() => {
  const path = route.path
  if (path.includes('/lesson')) return ['lesson']
  if (path.includes('/homework')) return ['homework']
  if (path.includes('/exam')) return ['exam']
  if (path.includes('/progress')) return ['progress']
  return ['lesson'] // 默认选中视频课件
})
</script>

<style lang="less" scoped>
.course-nav {
  .container {
    max-width: 1400px;
    margin: 0 auto;
  }

  .nav-content {
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: 60px;
  }
}
</style>
