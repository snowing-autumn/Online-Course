<template>
  <div class="stats-section">
    <a-row :gutter="24">
      <a-col :xs="24" :sm="12" :md="6">
        <a-card class="stat-card">
          <a-statistic
            title="今日收入"
            :value="todayIncome"
            prefix="¥"
            :value-style="{ color: '#3f8600' }"
          />
        </a-card>
      </a-col>
      <a-col :xs="24" :sm="12" :md="6">
        <a-card class="stat-card">
          <a-statistic
            title="今日播放时长"
            :value="todayWatchTime"
            suffix="小时"
            :value-style="{ color: '#1890ff' }"
          />
        </a-card>
      </a-col>
      <a-col :xs="24" :sm="12" :md="6">
        <a-card class="stat-card">
          <a-statistic
            title="课程获赞"
            :value="totalLikes"
            :value-style="{ color: '#cf1322' }"
          />
        </a-card>
      </a-col>
      <a-col :xs="24" :sm="12" :md="6">
        <a-card class="stat-card">
          <a-statistic
            title="今日新增学生"
            :value="todayStudents"
            suffix="人"
            :value-style="{ color: '#722ed1' }"
          />
        </a-card>
      </a-col>
    </a-row>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useTeacherStore } from '@/stores/teacher'
import { useUserStore } from '@/stores/user'

const teacherStore = useTeacherStore()
const userStore = useUserStore()

// 从store获取统计数据
const todayIncome = computed(() => teacherStore.todayIncome)
const todayStudents = computed(() => teacherStore.todayStudents)
const loading = computed(() => teacherStore.loading)

// TODO: 这些数据需要新的API接口
const todayWatchTime = ref(168) // 需要播放时长统计API
const totalLikes = ref(1247) // 需要点赞统计API

// 组件挂载时获取数据
onMounted(async () => {
  if (userStore.user && userStore.isTeacher) {
    await teacherStore.fetchTeacherStats(userStore.user.id)
  }
})
</script>

<style lang="less" scoped>
.stats-section {
  margin-bottom: 32px;

  .stat-card {
    height: 120px;
    display: flex;
    align-items: center;
    justify-content: center;
  }
}
</style>
