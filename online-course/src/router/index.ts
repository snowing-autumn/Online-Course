import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/stores/user'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: () => import('@/components/views/HomePage.vue'),
      meta: {
        title: '在线课程平台',
      },
    },
    {
      path: '/courselist',
      name: 'course-list',
      component: () => import('@/components/views/CourseListPage.vue'),
      meta: {
        title: '课程搜索',
      },
    },
    {
      path: '/schoollist',
      name: 'school-list',
      component: () => import('@/components/views/SchoolListPage.vue'),
      meta: {
        title: '合作学校',
      },
    },
    {
      path: '/auth',
      name: 'auth',
      component: () => import('@/components/views/AuthPage.vue'),
      meta: {
        title: '登录 / 注册',
      },
    },
    {
      path: '/profile',
      component: () => import('@/components/views/StudentProfilePage.vue'),
      meta: {
        title: '个人中心',
        requiresAuth: true,
      },
      children: [
        {
          path: '',
          redirect: '/profile/courses',
        },
        {
          path: 'courses',
          name: 'profile-courses',
          component: () => import('@/components/student/StudentCourseList.vue'),
          meta: {
            title: '我的课程',
            requiresAuth: true,
          },
        },
        {
          path: 'statistics',
          name: 'profile-statistics',
          component: () => import('@/components/student/LearningStat.vue'),
          meta: {
            title: '学习统计',
            requiresAuth: true,
          },
        },
        {
          path: 'info',
          name: 'profile-info',
          component: () => import('@/components/student/ProfileForm.vue'),
          meta: {
            title: '个人资料',
            requiresAuth: true,
          },
        },
        {
          path: 'orders',
          name: 'profile-orders',
          component: () => import('@/components/student/OrderList.vue'),
          meta: {
            title: '购买记录',
            requiresAuth: true,
          },
        },
      ],
    },
    {
      path: '/course/:id',
      component: () => import('@/components/views/CourseLearningPage.vue'),
      meta: {
        title: '课程学习',
        requiresAuth: true,
      },
      children: [
        {
          path: '',
          redirect: (to) => {
            return `/course/${to.params.id}/lesson`
          },
        },
        {
          path: 'lesson/:lessonId?',
          name: 'course-lesson',
          component: () => import('@/components/learn/LearningView.vue'),
          meta: {
            title: '课程章节',
            requiresAuth: true,
          },
        },
        {
          path: 'homework/:homeworkId?',
          name: 'course-homework',
          component: () => import('@/components/learn/HomeworkView.vue'),
          meta: {
            title: '课程作业',
            requiresAuth: true,
          },
        },
        {
          path: 'exam/:examId?',
          name: 'course-exam',
          component: () => import('@/components/learn/ExamView.vue'),
          meta: {
            title: '课程考试',
            requiresAuth: true,
          },
        },
        {
          path: 'progress',
          name: 'course-progress',
          component: () => import('@/components/learn/ProgressView.vue'),
          meta: {
            title: '学习进度',
            requiresAuth: true,
          },
        },
      ],
    },
    {
      path: '/teacher',
      component: () => import('@/components/views/TeacherProfilePage.vue'),
      meta: {
        title: '教师管理',
        requiresAuth: true,
        requiresTeacher: true,
      },
      children: [
        {
          path: '',
          redirect: '/teacher/dashboard',
        },
        {
          path: 'dashboard',
          name: 'teacher-dashboard',
          component: () => import('@/components/teacher/DashboardView.vue'),
          meta: {
            title: '教师工作台',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
        {
          path: 'courses',
          name: 'teacher-courses',
          component: () => import('@/components/teacher/ChapterManager.vue'),
          meta: {
            title: '课程调整',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
        {
          path: 'homework',
          name: 'teacher-homework',
          component: () => import('@/components/teacher/HomeworkManager.vue'),
          meta: {
            title: '作业管理',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
        {
          path: 'exam',
          name: 'teacher-exam',
          component: () => import('@/components/teacher/ExamManager.vue'),
          meta: {
            title: '考试管理',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
        {
          path: 'students',
          name: 'teacher-students',
          component: () => import('@/components/teacher/StudentManager.vue'),
          meta: {
            title: '学生管理',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
        {
          path: 'statistics',
          name: 'teacher-statistics',
          component: () => import('@/components/teacher/StatPanel.vue'),
          meta: {
            title: '统计面板',
            requiresAuth: true,
            requiresTeacher: true,
          },
        },
      ],
    },
    {
      path: '/:pathMatch(.*)*',
      name: 'NotFound',
      component: () => import('@/components/views/NotFoundPage.vue'),
      meta: {
        title: '页面未找到',
      },
    },
  ],
})

router.beforeEach(async (to) => {
  if (to.meta?.title) {
    document.title = to.meta.title as string
  }

  if (to.meta?.requiresAuth) {
    const userStore = useUserStore()
    if (!userStore.isLoggedIn) {
      return { name: 'auth', query: { redirect: to.fullPath } }
    }

    if (to.meta?.requiresTeacher && !userStore.isTeacher) {
      return { name: 'home' }
    }
  }
})

export default router
