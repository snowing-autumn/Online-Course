<template>
  <aside class="homework-sidebar">
    <a-card title="作业导航" class="homework-nav-card">
      <a-collapse v-model:activeKey="activeChapters" ghost>
        <a-collapse-panel v-for="chapter in chapters" :key="chapter.id" :header="chapter.title">
          <!-- 章节作业列表 -->
          <div class="homework-list">
            <div
              v-for="homework in chapter.homeworks"
              :key="homework.id"
              class="homework-item"
              :class="{
                active: currentHomeworkId === homework.id,
                completed: homework.status === 'DONE',
              }"
              @click="selectHomework(homework)"
            >
              <div class="homework-info">
                <span class="homework-title">{{ homework.title }}</span>
                <span class="homework-deadline">截止：{{ homework.deadline }}</span>
              </div>
              <div class="homework-status">
                <CheckCircleOutlined v-if="homework.status === 'DONE'" class="completed-icon" />
                <EditOutlined v-else-if="homework.status === 'NOT_DONE'" class="pending-icon" />
                <ExclamationCircleOutlined
                  v-else-if="homework.status === 'OVERDUE'"
                  class="overdue-icon"
                />
              </div>
            </div>

            <!-- 如果章节没有作业 -->
            <div v-if="chapter.homeworks?.length === 0" class="no-homework">
              <span>暂无作业</span>
            </div>
          </div>
        </a-collapse-panel>
      </a-collapse>
    </a-card>

    <!-- 作业统计信息 -->
    <a-card title="作业统计" class="homework-stats-card">
      <div class="stats-content">
        <div class="stat-item">
          <div class="stat-number">{{ completedHomeworks }}</div>
          <div class="stat-label">已完成</div>
        </div>
        <div class="stat-item">
          <div class="stat-number">{{ pendingHomeworks }}</div>
          <div class="stat-label">待完成</div>
        </div>
        <div class="stat-item">
          <div class="stat-number">{{ overdueHomeworks }}</div>
          <div class="stat-label">已逾期</div>
        </div>
      </div>

      <div class="progress-info">
        <div class="progress-text">
          <span>完成进度</span>
          <span>{{ completedHomeworks }}/{{ totalHomeworks }}</span>
        </div>
        <a-progress
          :percent="completionPercentage"
          :stroke-color="completionPercentage === 100 ? '#52c41a' : '#1890ff'"
          size="small"
        />
      </div>
    </a-card>
  </aside>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { CheckCircleOutlined, EditOutlined, ExclamationCircleOutlined } from '@ant-design/icons-vue'
import type { Chapter, Homework } from '@/interface/inferface'

interface Props {
  chapters: Chapter[]
  currentHomeworkId: number
}

interface Emits {
  (e: 'homework-select', homework: Homework): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

const activeChapters = ref(['1', '2', '3'])

// 从所有章节中提取并合并作业
const courseHomeworks = computed(() => props.chapters.flatMap((chapter) => chapter.homeworks || []))

// 统计数据
const totalHomeworks = computed(() => courseHomeworks.value.length)

const completedHomeworks = computed(
  () => courseHomeworks.value.filter((hw) => hw.status === 'DONE').length,
)

const pendingHomeworks = computed(
  () => courseHomeworks.value.filter((hw) => hw.status === 'NOT_DONE').length,
)

const overdueHomeworks = computed(
  () => courseHomeworks.value.filter((hw) => hw.status === 'OVERDUE').length,
)

const completionPercentage = computed(() => {
  if (totalHomeworks.value === 0) return 0
  return Math.round((completedHomeworks.value / totalHomeworks.value) * 100)
})

const selectHomework = (homework: Homework) => {
  emit('homework-select', homework)
}
</script>

<style lang="less" scoped>
.homework-sidebar {
  width: 280px;

  .homework-nav-card {
    .homework-list {
      .homework-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px;
        border-radius: 6px;
        cursor: pointer;
        transition: all 0.2s;
        margin-bottom: 8px;
        border: 1px solid transparent;

        &:hover {
          background: #f5f5f5;
        }

        &.completed {
          background: #f6ffed;
          border-color: #b7eb8f;

          .homework-title {
            color: #52c41a;
          }
        }

        &.active {
          background: #e6f7ff;
          border-color: #91d5ff;
        }

        .homework-info {
          .homework-title {
            display: block;
            font-weight: 500;
            margin-bottom: 4px;
            font-size: 14px;
          }

          .homework-deadline {
            font-size: 12px;
            color: #666;
          }
        }

        .homework-status {
          .completed-icon {
            color: #52c41a;
            font-size: 16px;
          }

          .pending-icon {
            color: #faad14;
            font-size: 16px;
          }

          .overdue-icon {
            color: #ff4d4f;
            font-size: 16px;
          }
        }
      }

      .no-homework {
        text-align: center;
        color: #999;
      }
    }
  }

  .homework-stats-card {
    .stats-content {
      display: flex;
      justify-content: space-around;
      margin-bottom: 16px;

      .stat-item {
        text-align: center;

        .stat-number {
          font-size: 20px;
          font-weight: 600;
          color: #1890ff;
        }
      }
    }

    .progress-text {
      display: flex;
      justify-content: space-between;
    }
  }
}
</style>
