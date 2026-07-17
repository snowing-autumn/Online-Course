<template>
  <aside class="filter-sidebar">
    <a-card title="搜索过滤" class="filter-card">
      <div class="filter-group">
        <h4>开课状态</h4>
        <a-checkbox-group v-model:value="filters.status">
          <a-checkbox value="published">即将开课</a-checkbox>
          <a-checkbox value="ongoing">开课中</a-checkbox>
          <a-checkbox value="finished">已经结束</a-checkbox>
        </a-checkbox-group>
      </div>

      <a-divider />

      <div class="filter-group">
        <h4>学科分类</h4>
        <a-checkbox-group v-model:value="filters.categories">
          <a-checkbox value="programming">编程开发</a-checkbox>
          <a-checkbox value="design">设计创意</a-checkbox>
          <a-checkbox value="business">商业管理</a-checkbox>
          <a-checkbox value="language">语言学习</a-checkbox>
          <a-checkbox value="science">理学工学</a-checkbox>
          <a-checkbox value="humanities">人文社科</a-checkbox>
        </a-checkbox-group>
      </div>

      <a-divider />

      <div class="filter-group">
        <h4>课程类型</h4>
        <a-radio-group v-model:value="filters.type">
          <a-radio value="">全部</a-radio>
          <a-radio value="free">免费</a-radio>
          <a-radio value="paid">付费</a-radio>
        </a-radio-group>
      </div>

      <a-divider />

      <div class="filter-group">
        <h4>开办学校</h4>
        <a-select
          v-model:value="filters.school"
          placeholder="选择学校"
          style="width: 100%"
          allow-clear
          :loading="courseStore.loading"
        >
          <a-select-option v-for="school in schools" :key="school" :value="school">{{
            school
          }}</a-select-option>
        </a-select>
      </div>

      <a-divider />

      <a-button type="primary" block @click="resetFilters"> 重置筛选 </a-button>
      <a-button type="default" block @click="applyFilters" style="margin-top: 8px">
        应用筛选
      </a-button>
    </a-card>
  </aside>
</template>

<script setup lang="ts">
import type { Filter } from '@/interface/inferface'
import { ref, onMounted, computed } from 'vue'
import { useCourseStore } from '@/stores/course'
import emitter from '@/emitter'

interface FilterParams {
  status?: string
  category?: string
  isFree?: boolean
  school?: string
  keyword?: string
}

interface Emits {
  (e: 'filter', filters: FilterParams): void
}

const emit = defineEmits<Emits>()

const courseStore = useCourseStore()

// 使用store中的学校数据
const schools = computed(() => courseStore.schools)

const filters = ref<Filter>({
  status: [] as string[],
  categories: [] as string[],
  type: '',
  school: undefined as string | undefined,
})

const resetFilters = () => {
  filters.value.status = []
  filters.value.categories = []
  filters.value.type = ''
  filters.value.school = undefined
  emitter.emit('filterReset')

  // 发出重置筛选事件
  emit('filter', {})
}

const applyFilters = () => {
  const filterParams: FilterParams = {}

  // 处理开课状态
  if (filters.value.status.length > 0) {
    filterParams.status = filters.value.status[0] // API只支持单个状态
  }

  // 处理学科分类
  if (filters.value.categories.length > 0) {
    filterParams.category = filters.value.categories[0] // API只支持单个分类
  }

  // 处理课程类型
  if (filters.value.type) {
    filterParams.isFree = filters.value.type === 'free'
  }

  // 处理开办学校
  if (filters.value.school) {
    filterParams.school = filters.value.school
  }

  emit('filter', filterParams)
}

onMounted(async () => {
  // 获取学校列表
  if (courseStore.schools.length === 0) {
    await courseStore.fetchSchools()
  }
})

defineExpose({
  filters,
  applyFilters,
})
</script>
<style lang="less" scoped>
.filter-sidebar {
  width: 280px;
  flex-shrink: 0;
}
</style>
