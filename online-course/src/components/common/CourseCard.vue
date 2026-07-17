<template>
  <a-card class="course-card" :hoverable="hoverable" @click="handleClick">
    <div class="card-content">
      <div class="card-left">
        <div class="course-cover">
          <img :src="course.coverUrl || defaultCover" :alt="course.title" />
          <div v-if="showProgress" class="progress-overlay">
            <a-progress
              type="circle"
              :percent="course.progress || 0"
              :size="60"
              :stroke-color="course.progress === 100 ? '#52c41a' : '#1890ff'"
            />
          </div>
        </div>
        <div class="course-rating" v-if="!showProgress">
          <a-rate :value="course.rating" disabled allow-half />
          <span class="rating-text">({{ course.rating }})</span>
        </div>
      </div>

      <div class="card-right">
        <div class="course-info">
          <h3 class="course-title">{{ course.title }}</h3>

          <div class="course-meta">
            <span class="school">{{ course.school }}</span>
            <span class="students">学习人数：{{ course.studentCount }}</span>
          </div>

          <div v-if="showProgress" class="course-status">
            <a-tag :color="getStatusColor(course.status)">
              {{ getStatusText(course.status) }}
            </a-tag>
            <span v-if="course.score" class="score"> 考试分数: {{ course.score }}分 </span>
          </div>

          <p class="course-description">{{ course.description }}</p>
        </div>

        <div class="course-price" v-if="!showProgress">
          <FeeWrapper
            :isFree="course.isFree"
            :originalPrice="course.originalPrice"
            :price="course.price"
            :discount="course.discount"
          />
        </div>
      </div>
    </div>
  </a-card>
</template>

<script setup lang="ts">
import type { Course } from '@/interface/inferface'
import FeeWrapper from '@/components/common/FeeWrapper.vue'

interface Props {
  course: Course
  showProgress?: boolean
  hoverable?: boolean
}

interface Emits {
  (e: 'click', course: Course): void
}

const props = withDefaults(defineProps<Props>(), {
  showProgress: false,
  hoverable: true,
})

const emit = defineEmits<Emits>()

const defaultCover = 'https://via.placeholder.com/200x120?text=课程封面'

const handleClick = () => {
  emit('click', props.course)
}

const getStatusColor = (status?: string) => {
  switch (status) {
    case 'upcoming':
      return 'orange'
    case 'ongoing':
      return 'blue'
    case 'completed':
      return 'green'
    default:
      return 'default'
  }
}

const getStatusText = (status?: string) => {
  switch (status) {
    case 'PUBLISHED':
      return '即将开课'
    case 'ONGOING':
      return '进行中'
    case 'FINISHED':
      return '已完成'
    default:
      return '未知状态'
  }
}
</script>

<style lang="less" scoped>
.course-card {
  cursor: pointer;

  .card-content {
    display: flex;
    gap: 16px;
  }

  .card-left {
    flex-shrink: 0;
    width: 200px;

    .course-cover {
      position: relative;
      width: 100%;
      height: 120px;
      overflow: hidden;
      margin-bottom: 8px;

      img {
        width: 100%;
        height: 100%;
        object-fit: cover;
      }

      .progress-overlay {
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(0, 0, 0, 0.3);
        display: flex;
        align-items: center;
        justify-content: center;
      }
    }
  }

  .card-right {
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    min-height: 120px;
  }

  .course-info {
    .course-title {
      font-weight: 600;
      &:hover {
        color: #1890ff;
      }
    }

    .course-meta {
      margin-bottom: 8px;
      .students {
        margin-left: 48px;
      }
    }

    .course-status {
      margin-bottom: 8px;
      display: flex;
      align-items: center;
      gap: 12px;
      .score {
        color: #52c41a;
        font-weight: 500;
      }
    }

    .course-description {
      color: #666;
      overflow: hidden;
    }
  }
}
</style>
