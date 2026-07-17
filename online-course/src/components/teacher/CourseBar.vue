<template>
  <a-select
    :value="selectedCourseId"
    placeholder="选择课程"
    style="width: 200px"
    @change="$emit('course-change', $event)"
  >
    <a-select-option v-for="course in courses" :key="course.id" :value="course.id">
      {{ course.title }}
    </a-select-option>
  </a-select>
</template>

<script setup lang="ts">
interface Course {
  id: string
  title: string
}

defineProps<{
  courses: Course[]
  selectedCourseId: string
}>()

defineEmits<{
  'course-change': [courseId: string]
}>()
</script>
