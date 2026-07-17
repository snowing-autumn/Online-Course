<template>
  <aside class="chapter-sidebar">
    <a-card title="课程目录" class="chapter-card">
      <a-collapse v-model:activeKey="activeChapters" ghost>
        <a-collapse-panel v-for="chapter in chapters" :key="chapter.id" :header="chapter.title">
          <div class="lesson-list">
            <div
              v-for="lesson in chapter.lessons"
              :key="lesson.sortOrder"
              class="lesson-item"
              :class="{
                active: currentLessonId === lesson.id,
                completed: lesson.isCompleted || lesson.completed,
              }"
              @click="selectLesson(lesson)"
            >
              <div class="lesson-info">
                <span class="lesson-title">{{ lesson.title }}</span>
                <div class="lesson-progress">
                  <span class="lesson-duration">{{ formatTime(lesson.duration) }}</span>
                  <span v-if="lesson.watchProgress !== undefined" class="progress-text"
                    >{{ lesson.watchProgress }}%
                  </span>
                </div>
              </div>
              <div class="lesson-status">
                <CheckCircleOutlined
                  v-if="lesson.isCompleted || lesson.completed"
                  class="completed-icon"
                />
                <PlayCircleOutlined v-else class="play-icon" />
              </div>
            </div>
          </div>
        </a-collapse-panel>
      </a-collapse>
    </a-card>
  </aside>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { CheckCircleOutlined, PlayCircleOutlined } from '@ant-design/icons-vue'
import type { Chapter, Lesson } from '@/interface/inferface'

interface Props {
  chapters: Chapter[]
  currentLessonId: number
}

interface Emits {
  (e: 'lesson-select', lesson: Lesson): void
}

defineProps<Props>()
const emit = defineEmits<Emits>()

function formatTime(totalSeconds: number): string {
  // 确保输入是非负整数

  const hours = Math.floor(totalSeconds / 3600)
  const minutes = Math.floor((totalSeconds % 3600) / 60)
  const remainingSeconds = totalSeconds % 60

  // 格式化分钟和秒数，确保两位数显示
  const formattedMinutes = minutes.toString().padStart(2, '0')
  const formattedSeconds = remainingSeconds.toString().padStart(2, '0')

  // 如果小时为0，只返回分:秒格式
  if (hours === 0) {
    return `${formattedMinutes}:${formattedSeconds}`
  }

  // 如果有小时，返回时:分:秒格式
  return `${hours}:${formattedMinutes}:${formattedSeconds}`
}

const activeChapters = ref(['1', '2'])

const selectLesson = (lesson: Lesson) => {
  emit('lesson-select', lesson)
}
</script>

<style lang="less" scoped>
.chapter-sidebar {
  width: 270px;
  .chapter-card {
    .lesson-list {
      .lesson-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px;
        border-radius: 6px;
        cursor: pointer;
        transition: all 0.2s;

        &:hover {
          background: #f5f5f5;
        }

        &.active {
          background: #e6f7ff;
          border: 1px solid #91d5ff;
        }

        &.completed {
          background: #f6ffed;

          .lesson-title {
            color: #52c41a;
          }
        }

        .lesson-info {
          flex: 1;

          .lesson-title {
            display: block;
            font-weight: 500;
            margin-bottom: 2px;
          }

          .lesson-progress {
            display: flex;
            justify-content: space-between;

            .progress-text {
              font-size: 11px;
              color: #1890ff;
            }
          }
        }

        .lesson-status {
          .completed-icon {
            color: #52c41a;
          }

          .play-icon {
            color: #1890ff;
          }
        }
      }
    }
  }
}
</style>
