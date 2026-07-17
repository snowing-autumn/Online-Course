<template>
  <section class="course-section">
    <div class="container">
      <div class="section-header" v-if="!onlyCard">
        <h2>{{ props.title }}</h2>
        <a-button type="link" @click="$router.push('/courses')">
          查看更多 <RightOutlined />
        </a-button>
      </div>
      <div class="course-grid">
        <CourseCard
          v-for="course in props.courses"
          :key="course.id"
          :course="course"
          @click="$emit('courseClick', course)"
        />
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { RightOutlined } from '@ant-design/icons-vue'
import CourseCard from '@/components/common/CourseCard.vue'

const props = defineProps(['title', 'courses', 'onlyCard'])
</script>

<style scoped>
.course-section {
  padding: 24px 0;

  .container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 24px;
  }

  .section-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 40px;

    h2 {
      margin: 0;
      color: #333;
      font-weight: 600;
    }
  }
  .course-grid {
    display: grid;
    gap: 12px;
  }
}
</style>
