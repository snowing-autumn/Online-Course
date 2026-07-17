<template>
  <a-card title="开课设置" class="create-course-card">
    <a-form :model="newCourse" layout="vertical" @finish="handleSubmit">
      <a-row :gutter="24">
        <a-col :span="12">
          <a-form-item
            label="课程名称"
            name="title"
            :rules="[{ required: true, message: '请输入课程名称' }]"
          >
            <a-input v-model:value="newCourse.title" placeholder="请输入课程名称" />
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item
            label="学科分类"
            name="category"
            :rules="[{ required: true, message: '请选择学科分类' }]"
          >
            <a-select v-model:value="newCourse.category" placeholder="请选择学科分类">
              <a-select-option value="programming">编程开发</a-select-option>
              <a-select-option value="design">设计创意</a-select-option>
              <a-select-option value="business">商业管理</a-select-option>
              <a-select-option value="language">语言学习</a-select-option>
            </a-select>
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item
            label="开课时间"
            name="startDate"
            :rules="[{ required: true, message: '请选择开课时间' }]"
          >
            <a-date-picker v-model:value="newCourse.startDate" style="width: 100%" />
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item
            label="结课时间"
            name="endDate"
            :rules="[{ required: true, message: '请选择结课时间' }]"
          >
            <a-date-picker v-model:value="newCourse.endDate" style="width: 100%" />
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item
            label="课程类型"
            name="type"
            :rules="[{ required: true, message: '请选择课程类型' }]"
          >
            <a-radio-group v-model:value="newCourse.type">
              <a-radio value="free">免费</a-radio>
              <a-radio value="paid">付费</a-radio>
            </a-radio-group>
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item v-if="newCourse.type === 'paid'" label="课程价格" name="price">
            <a-input-number
              v-model:value="newCourse.price"
              :min="0"
              :step="1"
              style="width: 100%"
              placeholder="请输入价格"
            >
              <template #addonBefore>¥</template>
            </a-input-number>
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item
            label="开办学校"
            name="school"
            :rules="[{ required: true, message: '请选择开办学校' }]"
          >
            <a-select
              v-model:value="newCourse.school"
              placeholder="请选择开办学校"
              :loading="courseStore.loading"
            >
              <a-select-option v-for="school in schools" :key="school" :value="school">
                {{ school }}
              </a-select-option>
            </a-select>
          </a-form-item>
        </a-col>

        <a-col :span="12">
          <a-form-item label="课程封面" name="cover">
            <a-upload
              v-model:file-list="coverFileList"
              list-type="picture-card"
              class="cover-uploader"
              :show-upload-list="false"
              action="/api/upload"
              :before-upload="beforeUpload"
            >
              <div v-if="newCourse.cover">
                <img :src="newCourse.cover" alt="cover" style="width: 100%" />
              </div>
              <div v-else class="upload-placeholder">
                <PlusOutlined />
                <div style="margin-top: 8px">上传封面</div>
              </div>
            </a-upload>
          </a-form-item>
        </a-col>

        <a-col :span="24">
          <a-form-item
            label="课程简介"
            name="description"
            :rules="[{ required: true, message: '请输入课程简介' }]"
          >
            <a-textarea
              v-model:value="newCourse.description"
              :rows="4"
              placeholder="请输入课程简介"
            />
          </a-form-item>
        </a-col>

        <a-col :span="24">
          <a-form-item>
            <a-button type="primary" html-type="submit" size="large" :loading="submitting">
              创建课程
            </a-button>
            <a-button @click="$emit('cancel')" style="margin-left: 16px">
              取消
            </a-button>
          </a-form-item>
        </a-col>
      </a-row>
    </a-form>
  </a-card>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { PlusOutlined } from '@ant-design/icons-vue'
import { useCourseStore } from '@/stores/course'

interface CourseFormData {
  title: string
  category: string
  startDate: Date | null
  endDate: Date | null
  type: 'free' | 'paid'
  price: number
  school: string
  cover: string
  description: string
}

defineEmits<{
  submit: [courseData: CourseFormData]
  cancel: []
}>()

const courseStore = useCourseStore()
const submitting = ref(false)

// 获取学校列表
const schools = computed(() => courseStore.schools)

const newCourse = reactive({
  title: '',
  category: '',
  startDate: null,
  endDate: null,
  type: 'free',
  price: 0,
  school: '',
  cover: '',
  description: ''
})

const coverFileList = ref([])

const beforeUpload = () => {
  return false // 阻止自动上传
}

const handleSubmit = () => {
  submitting.value = true
  setTimeout(() => {
    submitting.value = false
    // 重置表单
    Object.assign(newCourse, {
      title: '',
      category: '',
      startDate: null,
      endDate: null,
      type: 'free',
      price: 0,
      school: '',
      cover: '',
      description: ''
    })
  }, 1000)
}

// 组件挂载时获取学校列表
onMounted(async () => {
  if (courseStore.schools.length === 0) {
    await courseStore.fetchSchools()
  }
})
</script>

<style lang="less" scoped>
.create-course-card {
  .cover-uploader {
    .upload-placeholder {
      width: 104px;
      height: 104px;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      border: 1px dashed #d9d9d9;
      border-radius: 6px;
      background: #fafafa;
      color: #666;

      &:hover {
        border-color: #1890ff;
      }
    }
  }
}
</style>
