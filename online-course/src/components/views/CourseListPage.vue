<template>
  <div class="courses-page">
    <div class="container">
      <div class="page-content">
        <!-- 左侧过滤卡 -->
        <FilterSidebar ref="filterSidebar" />

        <!-- 右侧内容区 -->
        <main class="main-content">
          <!-- 搜索栏和排序 -->
          <SearchBar ref="searchBar" @search="handleSearch" />

          <!-- 结果统计 -->
          <div class="result-stats">
            <span>共找到 {{ filteredCourses.length }} 门课程</span>
          </div>

          <!-- 课程列表 -->
          <CourseListVertical
            title="查询结果"
            :onlyCard="true"
            :courses="paginatedCourses"
            @courseClick="goToCourse"
          />

          <!-- 分页 -->
          <div class="pagination-wrapper" v-if="filteredCourses.length > pageSize">
            <a-pagination
              v-model:current="currentPage"
              :total="filteredCourses.length"
              :page-size="pageSize"
              :show-quick-jumper="true"
              @change="handlePageChange"
            />
          </div>
        </main>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Course } from '@/stores/course'
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import FilterSidebar from '@/components/home/FilterSidebar.vue'
import SearchBar from '@/components/home/SearchBar.vue'
import CourseListVertical from '@/components/home/CourseListVertical.vue'
//import PagiNation from '@/components/common/PagiNation.vue'

import { useCourseStore } from '@/stores/course'
import { storeToRefs } from 'pinia'

const router = useRouter()
const courseStore = useCourseStore()
const { searchResultCourses: allCourses } = storeToRefs(courseStore)

// 搜索和过滤状态
const searchKeyword = ref('')
const currentPage = ref(1)
const pageSize = ref(4)

const filterSidebar = ref()
const searchBar = ref()

onMounted(() => {
  if (courseStore.searchCourses.length === 0) courseStore.fetchSearchCourses('')
})

const filters = computed(
  () =>
    filterSidebar.value?.filters || {
      status: [],
      categories: [],
      type: 'all',
      school: '',
    },
)

const sortBy = computed(() => searchBar.value?.sortBy || 'default')

watch(
  [filters, sortBy],
  () => {
    currentPage.value = 1
  },
  { deep: true },
)

// 过滤和搜索逻辑
const filteredCourses = computed(() => {
  let result = [...allCourses.value]

  // 搜索关键词过滤
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    result = result.filter(
      (course: Course) =>
        course.title.toLowerCase().includes(keyword) ||
        course.school.toLowerCase().includes(keyword),
    )
  }

  // 状态过滤
  if (filters.value.status.length > 0) {
    result = result.filter((course: Course) =>
      filters.value.status.includes(course.status.toLocaleLowerCase()),
    )
  }

  // 分类过滤
  if (filters.value.categories.length > 0) {
    result = result.filter((course: Course) =>
      filters.value.categories.includes(course.category.toLocaleLowerCase()),
    )
  }

  // 类型过滤
  if (filters.value.type === 'free') {
    result = result.filter((course: Course) => course.price === 0)
  } else if (filters.value.type === 'paid') {
    result = result.filter((course: Course) => course.price !== 0)
  }

  // 学校过滤
  if (filters.value.school) {
    result = result.filter((course: Course) => course.school === filters.value.school)
  }

  // 排序
  switch (sortBy.value) {
    case 'rating':
      result.sort((a: Course, b: Course) => (b.rating || 0) - (a.rating || 0))
      break
    case 'price-asc':
      result.sort((a: Course, b: Course) => (a.price || 0) - (b.price || 0))
      break
    case 'price-desc':
      result.sort((a: Course, b: Course) => (b.price || 0) - (a.price || 0))
      break
    case 'students':
      result.sort((a: Course, b: Course) => (b.studentCount || 0) - (a.studentCount || 0))
      break
  }

  return result
})

// 分页逻辑

const paginatedCourses = computed(() => {
  const start = (currentPage.value - 1) * pageSize.value
  const end = start + pageSize.value
  return filteredCourses.value.slice(start, end)
})

// 事件处理
const handleSearch = (event: string) => {
  console.log('搜索关键词:', event)
  courseStore.fetchSearchCourses(event)
  currentPage.value = 1
}

const handlePageChange = (page: number) => {
  currentPage.value = page
  // 滚动到顶部
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

const goToCourse = (course: Course) => {
  router.push(`/course/${course.id}`)
}
</script>

<style lang="less" scoped>
.courses-page {
  padding-top: 24px;

  .container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 24px;
  }

  .page-content {
    display: flex;
    gap: 24px;
  }
}
</style>
