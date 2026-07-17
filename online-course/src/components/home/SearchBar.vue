<template>
  <div class="search-header">
    <div class="search-bar">
      <a-input-search
        v-model:value="searchKeyword"
        placeholder="搜索课程名称、讲师、学校..."
        size="large"
        @search="$emit('search', searchKeyword)"
        :loading="courseStore.loading"
        enter-button
      />
    </div>
    <div class="sort-options">
      <span>排序：</span>
      <a-select v-model:value="sortBy" style="width: 150px">
        <a-select-option value="default">默认排序</a-select-option>
        <a-select-option value="rating">评分最高</a-select-option>
        <a-select-option value="price-asc">价格从低到高</a-select-option>
        <a-select-option value="price-desc">价格从高到低</a-select-option>
        <a-select-option value="students">学习人数</a-select-option>
      </a-select>
    </div>
  </div>
</template>
<script lang="ts" setup>
import { ref } from 'vue'
import { useCourseStore } from '@/stores/course'
import emitter from '@/emitter'

const courseStore = useCourseStore()
const searchKeyword = ref('')
const sortBy = ref('default')

emitter.on('filterReset', () => {
  sortBy.value = 'default'
  searchKeyword.value = ''
})

defineExpose({
  sortBy,
  searchKeyword,
})
</script>

<style lang="less" scoped>
.search-header {
  display: flex;
  gap: 16px;
  margin-bottom: 24px;
  align-items: center;

  .search-bar {
    flex: 1;
  }
}
</style>
