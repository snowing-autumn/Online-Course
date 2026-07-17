<template>
  <div class="home-page">
    <div v-if="courseStore.loading" class="loading-container">
      <a-spin size="large" tip="加载中..." />
    </div>
    <div v-else>
      <CarouselWrapper
        v-if="highRatedCourses.length > 0"
        :courses="highRatedCourses"
        @courseClick="goToCourse"
      />
      <CourseListVertical
        class="course-section"
        title="热门课程"
        :courses="hotCourses"
        :onlyCard="false"
        @courseClick="goToCourse"
      />
      <CourseListVertical
        class="course-section"
        title="高评分课程"
        :onlyCard="false"
        :courses="highRatedCourses"
        @courseClick="goToCourse"
      />
    </div>

    <!-- 错误提示 -->
    <a-alert
      v-if="courseStore.error"
      :message="courseStore.error"
      type="error"
      show-icon
      closable
      @close="courseStore.error = null"
      style="margin: 16px 0"
    />
  </div>
</template>

<script setup lang="ts">
import { onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import CarouselWrapper from '@/components/home/CarouselWrapper.vue'
import CourseListVertical from '@/components/home/CourseListVertical.vue'
import { useUserStore } from '@/stores/user'
import { useCourseStore } from '@/stores/course'
import type { Course } from '@/interface/inferface'

const userStore = useUserStore()
const courseStore = useCourseStore()
const router = useRouter()

// 使用computed来获取响应式数据
const hotCourses = computed(() => courseStore.hotCourses)
const highRatedCourses = computed(() => courseStore.highRatedCourses)

const goToCourse = (course: Course) => {
  if (userStore.user) {
    router.push(`/course/${course.id}`)
  } else {
    router.push('/auth')
  }
}

onMounted(async () => {
  try {
    // 并行获取热门课程和高评分课程数据
    await Promise.all([
      courseStore.hotCourses.length === 0 ? courseStore.fetchHotCourses() : Promise.resolve(),
      courseStore.highRatedCourses.length === 0
        ? courseStore.fetchHighRatedCourses()
        : Promise.resolve(),
    ])
  } catch (error) {
    console.error('加载首页数据失败:', error)
  }
})
</script>

<style lang="less" scoped>
.home-page {
  .loading-container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 400px;
  }
}
</style>
