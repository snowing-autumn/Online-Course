<template>
  <a-row :gutter="24" class="charts-section">
    <!-- 收入统计图 -->
    <a-col :xs="24" :lg="12">
      <a-card class="chart-card">
        <template #title>
          <div style="display: flex; justify-content: space-between; align-items: center;">
            <span>每日收入统计</span>
            <div v-if="!loading" class="today-income">
              今日收入: <span style="color: #52c41a; font-weight: bold;">¥{{ todayIncome }}</span>
            </div>
            <a-spin v-else size="small" />
          </div>
        </template>
        <div class="chart-container">
          <div class="mock-chart income-chart">
            <div class="chart-header">
              <span>近30天收入趋势</span>
            </div>
            <div class="chart-content">
              <div class="chart-bars">
                <div
                  v-for="day in 30"
                  :key="day"
                  class="chart-bar"
                  :style="{ height: Math.random() * 150 + 50 + 'px' }"
                >
                  <div class="bar-value">¥{{ Math.floor(Math.random() * 500 + 100) }}</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </a-card>
    </a-col>

    <!-- 播放时长统计图 -->
    <a-col :xs="24" :lg="12">
      <a-card title="课程播放时长统计" class="chart-card">
        <div class="chart-container">
          <div class="mock-chart watch-time-chart">
            <div class="chart-header">
              <span>近30天播放时长</span>
            </div>
            <div class="chart-content">
              <div class="line-chart">
                <svg width="100%" height="200" viewBox="0 0 400 200">
                  <path
                    d="M 0 150 Q 50 100 100 120 T 200 80 T 300 90 T 400 70"
                    stroke="#1890ff"
                    stroke-width="3"
                    fill="none"
                  />
                  <defs>
                    <linearGradient id="gradient" x1="0%" y1="0%" x2="0%" y2="100%">
                      <stop offset="0%" style="stop-color: #1890ff; stop-opacity: 0.3" />
                      <stop offset="100%" style="stop-color: #1890ff; stop-opacity: 0" />
                    </linearGradient>
                  </defs>
                  <path
                    d="M 0 150 Q 50 100 100 120 T 200 80 T 300 90 T 400 70 L 400 200 L 0 200 Z"
                    fill="url(#gradient)"
                  />
                </svg>
              </div>
            </div>
          </div>
        </div>
      </a-card>
    </a-col>

    <!-- 课程分布图 -->
    <a-col :xs="24" :lg="12">
      <a-card title="课程学科分布" class="chart-card">
        <div class="chart-container">
          <div class="mock-chart pie-chart">
            <div class="pie-container">
              <div class="pie-slice" style="--percentage: 35; --color: #1890ff">
                <span>编程开发 35%</span>
              </div>
              <div class="pie-slice" style="--percentage: 25; --color: #52c41a">
                <span>设计创意 25%</span>
              </div>
              <div class="pie-slice" style="--percentage: 20; --color: #faad14">
                <span>商业管理 20%</span>
              </div>
              <div class="pie-slice" style="--percentage: 20; --color: #f5222d">
                <span>其他 20%</span>
              </div>
            </div>
          </div>
        </div>
      </a-card>
    </a-col>

    <!-- 学生活跃度 -->
    <a-col :xs="24" :lg="12">
      <a-card title="学生活跃度" class="chart-card">
        <div class="chart-container">
          <div class="activity-stats">
            <div class="activity-item">
              <div class="activity-icon active">
                <UserOutlined />
              </div>
              <div class="activity-info">
                <h4>今日新增学生</h4>
                <span>{{ loading ? '--' : todayStudents }} 人</span>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-icon">
                <BookOutlined />
              </div>
              <div class="activity-info">
                <h4>今日完成作业</h4>
                <span>{{ todayHomework }} 份</span>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-icon">
                <FileTextOutlined />
              </div>
              <div class="activity-info">
                <h4>今日考试</h4>
                <span>{{ todayExams }} 人次</span>
              </div>
            </div>
            <div class="activity-item">
              <div class="activity-icon">
                <MessageOutlined />
              </div>
              <div class="activity-info">
                <h4>新增评论</h4>
                <span>{{ newComments }} 条</span>
              </div>
            </div>
          </div>
        </div>
      </a-card>
    </a-col>
  </a-row>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import {
  UserOutlined,
  BookOutlined,
  FileTextOutlined,
  MessageOutlined
} from '@ant-design/icons-vue'
import { useTeacherStore } from '@/stores/teacher'
import { useUserStore } from '@/stores/user'

const teacherStore = useTeacherStore()
const userStore = useUserStore()

// 使用store中的数据
const todayIncome = computed(() => teacherStore.todayIncome)
const todayStudents = computed(() => teacherStore.todayStudents)
const loading = computed(() => teacherStore.loading)

// TODO: 这些数据需要新的API接口
const todayHomework = ref(89) // 需要作业完成统计API
const todayExams = ref(45) // 需要考试统计API
const newComments = ref(156) // 需要评论统计API

// 组件挂载时获取教师统计数据
onMounted(async () => {
  if (userStore.user && userStore.isTeacher) {
    await teacherStore.fetchTeacherStats(userStore.user.id)
  }
})
</script>

<style lang="less" scoped>
.charts-section {
  .chart-card {
    margin-bottom: 24px;
    height: 350px;

    .chart-container {
      height: 280px;

      .mock-chart {
        height: 100%;

        .chart-header {
          text-align: center;
          margin-bottom: 20px;
          color: #666;
          font-size: 14px;
        }

        .chart-content {
          height: calc(100% - 40px);
        }
      }

      .income-chart {
        .chart-bars {
          display: flex;
          align-items: flex-end;
          height: 100%;
          gap: 2px;

          .chart-bar {
            flex: 1;
            background: linear-gradient(to top, #1890ff, #69c0ff);
            border-radius: 2px 2px 0 0;
            position: relative;
            min-height: 20px;

            .bar-value {
              position: absolute;
              top: -25px;
              left: 50%;
              transform: translateX(-50%);
              font-size: 10px;
              color: #666;
              white-space: nowrap;
            }
          }
        }
      }

      .watch-time-chart {
        .line-chart {
          height: 100%;
          display: flex;
          align-items: center;
          justify-content: center;
        }
      }

      .pie-chart {
        .pie-container {
          display: flex;
          flex-wrap: wrap;
          gap: 16px;
          align-items: center;
          justify-content: center;
          height: 100%;

          .pie-slice {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: 6px;
            background: var(--color);
            color: white;
            font-size: 14px;

            &:before {
              content: '';
              width: 12px;
              height: 12px;
              border-radius: 50%;
              background: rgba(255, 255, 255, 0.8);
            }
          }
        }
      }

      .activity-stats {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 24px;
        height: 100%;
        align-content: center;

        .activity-item {
          display: flex;
          align-items: center;
          gap: 16px;
          padding: 16px;
          border-radius: 8px;
          background: #f8f9fa;

          .activity-icon {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #e6f7ff;
            color: #1890ff;
            font-size: 20px;

            &.active {
              background: #52c41a;
              color: white;
            }
          }

          .activity-info {
            h4 {
              margin: 0 0 4px 0;
              color: #333;
              font-size: 14px;
            }

            span {
              color: #1890ff;
              font-size: 18px;
              font-weight: 600;
            }
          }
        }
      }
    }
  }
}

@media (max-width: 768px) {
  .charts-section {
    .chart-card {
      height: auto;

      .chart-container {
        height: 250px;

        .activity-stats {
          grid-template-columns: 1fr;
        }
      }
    }
  }
}
</style>
