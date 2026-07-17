<template>
  <div class="course-edit-content">
    <h3>课程调整</h3>

    <!-- 课程选择 -->
    <a-card class="course-select-card" style="margin-bottom: 24px">
      <a-row :gutter="16" align="middle">
        <a-col :span="8">
          <span style="margin-right: 8px">选择课程：</span>
          <a-select v-model:value="selectedCourseId" style="width: 200px" placeholder="请选择课程">
            <a-select-option v-for="c in courseList" :key="c.id" :value="c.id">
              {{ c.title }}
            </a-select-option>
          </a-select>
        </a-col>
        <a-col :span="16" style="text-align: right">
          <a-space>
            <a-tag color="blue">{{ currentCourse?.status === 'ongoing' ? '进行中' : currentCourse?.status === 'upcoming' ? '未开课' : '已结课' }}</a-tag>
            <span style="color: #999">学生数: {{ currentCourse?.studentCount ?? 0 }}</span>
          </a-space>
        </a-col>
      </a-row>
    </a-card>

    <!-- 章节管理 -->
    <a-card title="章节管理" class="chapter-management-card">
      <template #extra>
        <a-button type="primary" @click="addChapter">
          <PlusOutlined /> 添加章节
        </a-button>
      </template>

      <div class="chapter-list">
        <a-list :data-source="chapters" item-layout="vertical">
          <template #renderItem="{ item, index }">
            <a-list-item>
              <template #actions>
                <a-button size="small" @click="editChapter(item)">编辑</a-button>
                <a-button size="small" danger @click="deleteChapter(item)">删除</a-button>
                <a-button size="small" @click="moveChapter(index, 'up')" :disabled="index === 0">上移</a-button>
                <a-button
                  size="small"
                  @click="moveChapter(index, 'down')"
                  :disabled="index === chapters.length - 1"
                >下移</a-button>
              </template>

              <a-list-item-meta>
                <template #title>
                  <span>第{{ index + 1 }}章：{{ item.title }}</span>
                  <a-tag v-if="item.lessons && item.lessons.length > 0" color="green" style="margin-left: 8px">
                    {{ item.lessons.length }}课时
                  </a-tag>
                </template>
                <template #description>
                  <p style="color: #666; margin-bottom: 12px">{{ item.description }}</p>
                  <div class="lesson-list">
                    <div v-for="lesson in item.lessons" :key="lesson.id" class="lesson-item">
                      <div class="lesson-info">
                        <span class="lesson-title">{{ lesson.title }}</span>
                        <span class="lesson-duration">{{ formatDuration(lesson.duration) }}</span>
                        <a-tag v-if="lesson.isFree" color="green" size="small">免费试看</a-tag>
                      </div>
                      <div class="lesson-actions">
                        <a-button type="link" size="small" @click="uploadVideo(lesson)">
                          {{ lesson.videoUrl ? '更换视频' : '上传视频' }}
                        </a-button>
                        <a-button type="link" size="small" @click="editLesson(lesson)">编辑</a-button>
                        <a-button type="link" size="small" danger @click="deleteLesson(lesson)">删除</a-button>
                      </div>
                    </div>
                    <a-button type="dashed" block @click="addLesson(item)" style="margin-top: 8px">
                      <PlusOutlined /> 添加课时
                    </a-button>
                  </div>
                </template>
              </a-list-item-meta>
            </a-list-item>
          </template>
        </a-list>
      </div>
    </a-card>

    <!-- 编辑章节弹窗 -->
    <a-modal v-model:open="chapterModalVisible" :title="editingChapter ? '编辑章节' : '添加章节'" @ok="saveChapter">
      <a-form layout="vertical">
        <a-form-item label="章节标题" :rules="[{ required: true }]">
          <a-input v-model:value="chapterForm.title" placeholder="请输入章节标题" />
        </a-form-item>
        <a-form-item label="章节描述">
          <a-textarea v-model:value="chapterForm.description" :rows="3" placeholder="请输入章节描述" />
        </a-form-item>
      </a-form>
    </a-modal>

    <!-- 编辑课时弹窗 -->
    <a-modal v-model:open="lessonModalVisible" :title="editingLesson ? '编辑课时' : '添加课时'" @ok="saveLesson">
      <a-form layout="vertical">
        <a-form-item label="课时标题" :rules="[{ required: true }]">
          <a-input v-model:value="lessonForm.title" placeholder="请输入课时标题" />
        </a-form-item>
        <a-form-item label="课时描述">
          <a-textarea v-model:value="lessonForm.description" :rows="3" placeholder="请输入课时描述" />
        </a-form-item>
        <a-form-item label="是否免费试看">
          <a-switch v-model:checked="lessonForm.isFree" />
        </a-form-item>
      </a-form>
    </a-modal>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, watch } from 'vue'
import { message } from 'ant-design-vue'
import { PlusOutlined } from '@ant-design/icons-vue'
import type { Chapter, Lesson, Course } from '@/interface/inferface'

// TODO: 替换为 GET /api/course/teacher/{teacherId}/courses
const courseList = ref<Pick<Course, 'id' | 'title' | 'status' | 'studentCount'>[]>([
  { id: 1, title: 'Vue.js 3.0 完整开发教程', status: 'ongoing', studentCount: 128 },
  { id: 2, title: 'React从入门到精通', status: 'ongoing', studentCount: 96 },
  { id: 3, title: 'Node.js后端开发', status: 'upcoming', studentCount: 45 },
])

const selectedCourseId = ref<number>(1)
const currentCourse = computed(() => courseList.value.find((c) => c.id === selectedCourseId.value))

// TODO: 替换为 GET /api/chapter/course/{courseId}/with-lessons
const chapters = ref<Chapter[]>([
  {
    id: 1,
    courseId: 1,
    title: 'Vue.js 基础入门',
    description: '了解 Vue.js 的核心概念、模板语法和响应式原理',
    sortOrder: 1,
    createdAt: '2025-01-15',
    updatedAt: '2025-03-10',
    lessons: [
      { id: 101, chapterId: 1, title: 'Vue.js 简介与环境搭建', description: '', videoUrl: '/videos/101.mp4', duration: 1800, sortOrder: 1, isFree: true, createdAt: '2025-01-15', updatedAt: '2025-01-15' },
      { id: 102, chapterId: 1, title: '模板语法与指令', description: '', videoUrl: '/videos/102.mp4', duration: 2400, sortOrder: 2, isFree: false, createdAt: '2025-01-15', updatedAt: '2025-01-15' },
      { id: 103, chapterId: 1, title: '响应式数据绑定', description: '', videoUrl: '/videos/103.mp4', duration: 2700, sortOrder: 3, isFree: false, createdAt: '2025-01-15', updatedAt: '2025-01-15' },
    ],
  },
  {
    id: 2,
    courseId: 1,
    title: '组件化开发',
    description: '深入学习 Vue.js 的组件系统、props、事件和插槽',
    sortOrder: 2,
    createdAt: '2025-01-20',
    updatedAt: '2025-03-10',
    lessons: [
      { id: 201, chapterId: 2, title: '组件基础', description: '', videoUrl: '/videos/201.mp4', duration: 2100, sortOrder: 1, isFree: false, createdAt: '2025-01-20', updatedAt: '2025-01-20' },
      { id: 202, chapterId: 2, title: 'Props 与事件', description: '', videoUrl: '/videos/202.mp4', duration: 1950, sortOrder: 2, isFree: false, createdAt: '2025-01-20', updatedAt: '2025-01-20' },
      { id: 203, chapterId: 2, title: '插槽 (Slots)', description: '', videoUrl: '', duration: 0, sortOrder: 3, isFree: false, createdAt: '2025-01-20', updatedAt: '2025-01-20' },
    ],
  },
  {
    id: 3,
    courseId: 1,
    title: 'Vue Router 与 Pinia',
    description: '掌握 Vue.js 的路由管理和状态管理',
    sortOrder: 3,
    createdAt: '2025-02-01',
    updatedAt: '2025-03-10',
    lessons: [
      { id: 301, chapterId: 3, title: 'Vue Router 基础', description: '', videoUrl: '/videos/301.mp4', duration: 2700, sortOrder: 1, isFree: false, createdAt: '2025-02-01', updatedAt: '2025-02-01' },
      { id: 302, chapterId: 3, title: 'Pinia 状态管理', description: '', videoUrl: '/videos/302.mp4', duration: 3000, sortOrder: 2, isFree: false, createdAt: '2025-02-01', updatedAt: '2025-02-01' },
    ],
  },
])

watch(selectedCourseId, () => {
  // TODO: 切换课程时从API重新获取章节列表
  message.info('已切换课程，重新加载章节')
})

const formatDuration = (seconds: number) => {
  if (!seconds) return '未设置'
  const m = Math.floor(seconds / 60)
  const s = seconds % 60
  return `${m}:${s.toString().padStart(2, '0')}`
}

// 章节编辑
const chapterModalVisible = ref(false)
const editingChapter = ref<Chapter | null>(null)
const chapterForm = reactive({ title: '', description: '' })

const addChapter = () => {
  editingChapter.value = null
  chapterForm.title = ''
  chapterForm.description = ''
  chapterModalVisible.value = true
}

const editChapter = (chapter: Chapter) => {
  editingChapter.value = chapter
  chapterForm.title = chapter.title
  chapterForm.description = chapter.description
  chapterModalVisible.value = true
}

const saveChapter = () => {
  if (!chapterForm.title) {
    message.warning('请输入章节标题')
    return
  }
  if (editingChapter.value) {
    // TODO: PUT /api/chapter/{chapterId}
    editingChapter.value.title = chapterForm.title
    editingChapter.value.description = chapterForm.description
    message.success('章节已更新')
  } else {
    // TODO: POST /api/chapter
    const newChapter: Chapter = {
      id: Date.now(),
      courseId: selectedCourseId.value,
      title: chapterForm.title,
      description: chapterForm.description,
      sortOrder: chapters.value.length + 1,
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
      lessons: [],
    }
    chapters.value.push(newChapter)
    message.success('章节已添加')
  }
  chapterModalVisible.value = false
}

const deleteChapter = (chapter: Chapter) => {
  // TODO: DELETE /api/chapter/{chapterId}
  chapters.value = chapters.value.filter((c) => c.id !== chapter.id)
  message.success('章节已删除')
}

const moveChapter = (index: number, direction: 'up' | 'down') => {
  const targetIndex = direction === 'up' ? index - 1 : index + 1
  const temp = chapters.value[index]
  chapters.value[index] = chapters.value[targetIndex]
  chapters.value[targetIndex] = temp
  // TODO: PUT /api/chapter/reorder
}

// 课时编辑
const lessonModalVisible = ref(false)
const editingLesson = ref<Lesson | null>(null)
const parentChapter = ref<Chapter | null>(null)
const lessonForm = reactive({ title: '', description: '', isFree: false })

const addLesson = (chapter: Chapter) => {
  editingLesson.value = null
  parentChapter.value = chapter
  lessonForm.title = ''
  lessonForm.description = ''
  lessonForm.isFree = false
  lessonModalVisible.value = true
}

const editLesson = (lesson: Lesson) => {
  editingLesson.value = lesson
  lessonForm.title = lesson.title
  lessonForm.description = lesson.description
  lessonForm.isFree = lesson.isFree
  lessonModalVisible.value = true
}

const saveLesson = () => {
  if (!lessonForm.title) {
    message.warning('请输入课时标题')
    return
  }
  if (editingLesson.value) {
    // TODO: PUT /api/lesson/{lessonId}
    editingLesson.value.title = lessonForm.title
    editingLesson.value.description = lessonForm.description
    editingLesson.value.isFree = lessonForm.isFree
    message.success('课时已更新')
  } else if (parentChapter.value) {
    // TODO: POST /api/lesson
    const newLesson: Lesson = {
      id: Date.now(),
      chapterId: parentChapter.value.id,
      title: lessonForm.title,
      description: lessonForm.description,
      videoUrl: '',
      duration: 0,
      sortOrder: (parentChapter.value.lessons?.length || 0) + 1,
      isFree: lessonForm.isFree,
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    }
    if (!parentChapter.value.lessons) parentChapter.value.lessons = []
    parentChapter.value.lessons.push(newLesson)
    message.success('课时已添加')
  }
  lessonModalVisible.value = false
}

const deleteLesson = (lesson: Lesson) => {
  // TODO: DELETE /api/lesson/{lessonId}
  for (const chapter of chapters.value) {
    if (chapter.lessons) {
      chapter.lessons = chapter.lessons.filter((l) => l.id !== lesson.id)
    }
  }
  message.success('课时已删除')
}

const uploadVideo = (lesson: Lesson) => {
  // TODO: POST /api/lesson/{lessonId}/video (multipart form)
  message.info(`上传视频: ${lesson.title}`)
}
</script>

<style lang="less" scoped>
.course-edit-content {
  h3 {
    margin-bottom: 24px;
    color: #333;
    font-size: 20px;
    font-weight: 600;
  }

  .chapter-management-card {
    .chapter-list {
      .lesson-list {
        .lesson-item {
          display: flex;
          justify-content: space-between;
          align-items: center;
          padding: 8px 12px;
          border: 1px solid #f0f0f0;
          border-radius: 4px;
          margin-bottom: 8px;
          background: #fafafa;

          .lesson-info {
            display: flex;
            align-items: center;
            gap: 12px;

            .lesson-title {
              color: #333;
              font-weight: 500;
            }

            .lesson-duration {
              color: #999;
              font-size: 12px;
            }
          }

          .lesson-actions {
            display: flex;
            gap: 4px;
          }
        }
      }
    }
  }
}
</style>
