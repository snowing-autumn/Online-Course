<template>
  <div class="home-page">
    <CarouselWrapper :courses="topRatedCourses" @courseClick="goToCourse" />
    <CourseListVertical
      class="course-section"
      title="热门课程"
      :courses="hotCourses"
      @courseClick="goToCourse"
    />
    <CourseListVertical
      class="course-section"
      title="高评分课程"
      :courses="topRatedCourses"
      @courseClick="goToCourse"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import CarouselWrapper from '@/components/home/CarouselWrapper.vue'
import CourseListVertical from '@/components/home/CourseListVertical.vue'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const router = useRouter()

// 轮播图数据

// 热门课程数据
const hotCourses = ref([])
const topRatedCourses = ref([])

const goToCourse = (course: { id: number }) => {
  if (userStore.user) router.push(`/course/${course.id}`)
  else router.push('/auth')
}

onMounted(() => {
  fetchPopularCourses()
    .then((data) => {
      hotCourses.value = data.data.map((item: { id: number }) => {
        return {
          ...item,
          coverUrl: '/images/' + item.id + '.jpg',
        }
      })
    })
    .catch((error) => {
      console.error('Error fetching popular courses:', error)
    })
  fetchHighRatedCourses()
    .then((data) => {
      topRatedCourses.value = data.data.map((item: { id: number }) => {
        return {
          ...item,
          coverUrl: '/images/' + item.id + '.jpg',
        }
      })
    })
    .catch((error) => {
      console.error('Error fetching high rated courses:', error)
    })
})

async function fetchPopularCourses() {
  // TODO: GET /api/course/popular
  const response = await fetch('/api/course/popular')
  return await response.json()
}
async function fetchHighRatedCourses() {
  // TODO: GET /api/course/high-rated
  const response = await fetch('/api/course/high-rated')
  return await response.json()
}
</script>

<style lang="less" scoped>
.home-page {
  .course-section {
    padding: 24px 0;
  }
}
</style>
