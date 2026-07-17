<template>
  <div class="tab-content">
    <h2>我的课程</h2>

    <div v-if="loading" class="loading-container">
      <a-spin size="large" tip="加载我的课程..." />
    </div>

    <div v-else-if="myCourses.length === 0" class="empty-state">
      <a-empty description="您还没有购买任何课程">
        <a-button type="primary" @click="$router.push('/courselist')"> 去选课 </a-button>
      </a-empty>
    </div>

    <div v-else class="course-list">
      <CourseCard
        v-for="course in myCourses"
        :key="course.id"
        :course="course"
        :show-progress="true"
        @click="goToCourse"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import CourseCard from '@/components/common/CourseCard.vue'
import { useCourseStore } from '@/stores/course'
import { useOrderStore } from '@/stores/order'
import { useUserStore } from '@/stores/user'
import type { Course } from '@/interface/inferface'

const router = useRouter()
const courseStore = useCourseStore()
const orderStore = useOrderStore()
const userStore = useUserStore()

const myCourses = computed(() => courseStore.myCourses)
const loading = computed(() => courseStore.loading || orderStore.loading)

const goToCourse = (course: Course) => {
  router.push(`/course/${course.id}`)
}

onMounted(async () => {
  if (userStore.user) {
    await orderStore.fetchMyOrders(userStore.user.id)
    const courseIds = orderStore.myOrders.map((order) => order.courseId)
    await courseStore.fetchMyCourses(userStore.user.id, courseIds)
  }
})
</script>

<style lang="less" scoped>
.tab-content {
  h2 {
    font-size: 24px;
    font-weight: 600;
  }

  .course-list {
    display: flex;
    flex-direction: column;
    gap: 16px;
  }
}
</style>
