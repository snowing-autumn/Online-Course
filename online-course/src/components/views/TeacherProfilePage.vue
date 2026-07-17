<template>
  <div class="course-management">
    <!-- 顶部导航栏 -->
    <div class="management-header">
      <div class="header-content">
        <h2>课程管理</h2>
        <div class="header-actions">
          <a-button @click="goToDashboard">
            <BarChartOutlined /> 返回工作台
          </a-button>
          <a-button type="primary" @click="showCreateCourse">
            <PlusOutlined /> 开课
          </a-button>
          <CourseBar
            :courses="teacherCourses"
            :selected-course-id="selectedCourseId"
            @course-change="handleCourseChange"
          />
        </div>
      </div>
    </div>

    <div class="container">
      <!-- 主要内容区域 -->
      <div class="management-content">
        <!-- 开课表单 -->
        <div v-show="activeTab === 'create'" class="create-course-section">
          <CourseForm
            @submit="submitCourse"
            @cancel="cancelCreate"
          />
        </div>

        <!-- 有侧边栏的内容区域 -->
        <div v-show="activeTab !== 'create'" class="content-with-sidebar">
          <!-- 左侧导航栏 -->
          <TeacherSlide />

          <!-- 右侧内容区 -->
          <main class="management-main">
            <router-view />
          </main>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { message } from 'ant-design-vue'
import { PlusOutlined, BarChartOutlined } from '@ant-design/icons-vue'

import CourseBar from '../teacher/CourseBar.vue'
import CourseForm from '../teacher/CourseForm.vue'
import TeacherSlide from '../teacher/TeacherSlide.vue'

const router = useRouter()
const route = useRoute()

const showCreateForm = ref(false)
const selectedCourseId = ref('')

// TODO: 替换为 GET /api/course/teacher/{teacherId}/courses
const teacherCourses = ref([
  { id: '1', title: 'Vue.js 3.0 完整开发教程' },
  { id: '2', title: 'React从入门到精通' },
  { id: '3', title: 'Node.js后端开发' },
])

const activeTab = computed(() => {
  if (showCreateForm.value) return 'create'
  return 'other'
})

watch(
  () => route.path,
  () => {
    showCreateForm.value = false
  },
)

const goToDashboard = () => {
  showCreateForm.value = false
  router.push('/teacher/dashboard')
}

const showCreateCourse = () => {
  showCreateForm.value = true
}

const handleCourseChange = (courseId: string) => {
  selectedCourseId.value = courseId
  if (courseId) {
    showCreateForm.value = false
    router.push('/teacher/courses')
  }
}

const submitCourse = () => {
  message.success('课程创建成功！')
  showCreateForm.value = false
  router.push('/teacher/courses')
}

const cancelCreate = () => {
  showCreateForm.value = false
  router.push('/teacher/dashboard')
}
</script>

<style lang="less" scoped>
.course-management {
  padding: 0;

  .management-header {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: white;
    border-bottom: 1px solid #f0f0f0;
    z-index: 100;

    .header-content {
      display: flex;
      justify-content: space-between;
      align-items: center;
      max-width: 1400px;
      margin: 0 auto;
      padding: 16px 24px;

      h2 {
        margin: 0;
        color: #333;
        font-size: 20px;
        font-weight: 600;
      }

      .header-actions {
        display: flex;
        align-items: center;
        gap: 16px;
      }
    }
  }

  .container {
    max-width: 1400px;
    margin: 0 auto;
    padding: 88px 24px 24px;
  }

  .management-content {
    .create-course-section {
      max-width: 800px;
      margin: 0 auto;
    }

    .content-with-sidebar {
      display: flex;
      gap: 24px;
      align-items: flex-start;

      .management-main {
        flex: 1;
        min-width: 0;
      }
    }
  }
}

@media (max-width: 768px) {
  .course-management {
    .container {
      padding: 88px 16px 24px;
    }

    .management-content {
      .content-with-sidebar {
        flex-direction: column;
      }
    }

    .management-header {
      .header-content {
        flex-direction: column;
        gap: 16px;
        align-items: stretch;

        .header-actions {
          justify-content: space-between;
        }
      }
    }
  }
}
</style>
