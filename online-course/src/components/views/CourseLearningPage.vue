<template>
  <div class="course-learning-page">
    <!-- 课程导航栏 -->
    <LearningBar :course-title="courseInfo.title" :course-id="courseId" />

    <!-- 主体内容 -->

    <div class="container">
      <!-- 导航标签 -->

      <!-- 路由视图 -->
      <div class="content-view">
        <router-view :currentCourse="courseInfo" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useCourseStore } from '@/stores/course'
import { storeToRefs } from 'pinia'

// 导入组件
import LearningBar from '../learn/LearningBar.vue'

const route = useRoute()
const courseStore = useCourseStore()
const courseId = Number(route.params.id)

// 从store获取响应式数据
const { currentCourse } = storeToRefs(courseStore)

// 当前视图状态

// 课程信息 - 使用store中的数据或默认值
const courseInfo = computed(() => {
  return (
    currentCourse.value || {
      id: courseId,
      title: 'Vue.js 3.0 完整开发教程',
      instructor: '张教授',
      school: '清华大学',
      description: '从基础到进阶，全面掌握Vue.js 3.0框架的开发技能，包含实战项目演练。',
      students: 1580,
    }
  )
})

onMounted(() => {
  courseStore.setCurrentCourse(courseId)
})
</script>

<style lang="less" scoped>
.course-learning-page {
  .container {
    max-width: 1400px;
    margin: 0 auto;
    padding: 0 24px;
  }

  // 内容视图
  .content-view {
    min-height: 500px;
  }
}
</style>
