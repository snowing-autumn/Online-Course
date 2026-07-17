<template>
  <section class="course-section">
    <div class="container">
      <div class="section-header">
        <h2>合作院校</h2>
      </div>
      <div class="course-grid">
        <SchoolCard v-for="i in 5" :key="i" />
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import SchoolCard from '@/components/home/SchoolCard.vue'
</script>

<style lang="less" scoped>
.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
}

.section-header {
  margin-top: 12px;
  margin-bottom: 24px;

  h2 {
    margin: 0;
    font-size: 36px;
    color: #333;
    font-weight: 600;
  }
}

.course-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 12px;
}
</style>
