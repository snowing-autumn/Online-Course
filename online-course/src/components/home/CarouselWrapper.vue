<template>
  <section class="hero-section">
    <a-carousel autoplay>
      <div v-for="item in courses" :key="item.id" class="carousel-item">
        <img :src="item.coverUrl" :alt="item.title" />
        <div class="carousel-content">
          <h2>{{ item.title }}</h2>
          <p>{{ item.description }}</p>
          <a-button type="primary" size="large" @click="$emit('courseClick', item)">
            立即学习
          </a-button>
        </div>
      </div>
    </a-carousel>
  </section>
</template>

<script setup lang="ts">
const { courses } = defineProps(['courses'])
</script>

<style scoped>
.carousel-item {
  position: relative;
  height: 400px;

  img {
    width: 100%;
    height: 100%;
    object-fit: cover;
  }

  .carousel-content {
    position: absolute;
    top: 50%;
    left: 10%;
    transform: translateY(-50%);
    color: white;
    max-width: 500px;

    h2 {
      margin-bottom: 16px;
      color: white;
    }

    p {
      margin-bottom: 24px;
    }
  }
}
</style>
