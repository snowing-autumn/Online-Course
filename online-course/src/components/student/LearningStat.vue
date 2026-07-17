<template>
  <div class="tab-content">
    <h2>学习统计</h2>

    <!-- 统计卡片 -->
    <div class="stats-cards">
      <a-card class="stat-card">
        <a-statistic title="总学习时长" :value="totalStudyTime" suffix="小时" />
      </a-card>
      <a-card class="stat-card">
        <a-statistic title="已完成课程" :value="completedCourses" suffix="门" />
      </a-card>
      <a-card class="stat-card">
        <a-statistic title="平均分数" :value="averageScore" suffix="分" />
      </a-card>
      <a-card class="stat-card">
        <a-statistic title="学习天数" :value="studyDays" suffix="天" />
      </a-card>
    </div>

    <!-- 每日学习时间图表 -->
    <a-card title="每日学习时间" class="chart-card">
      <a-spin :spinning="studyStore.loading">
        <div ref="chartRef" class="chart-container"></div>
      </a-spin>
    </a-card>

    <!-- 课程成绩列表 -->
    <a-card title="课程成绩" class="scores-card">
      <a-table :columns="scoreColumns" :data-source="courseScores" :pagination="false">
        <template #bodyCell="{ column, record }">
          <template v-if="column.key === 'score'">
            <a-tag :color="getScoreColor(record.score)">{{ record.score }}分</a-tag>
          </template>
          <template v-if="column.key === 'studyTime'"> {{ record.studyTime }}小时 </template>
        </template>
      </a-table>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onBeforeUnmount, watch, nextTick, shallowRef } from 'vue'
import { useUserStore } from '@/stores/user'
import { useStudyStore } from '@/stores/study'
import { useOrderStore } from '@/stores/order'
import * as echarts from 'echarts/core'
import { BarChart } from 'echarts/charts'
import {
  TitleComponent,
  TooltipComponent,
  GridComponent,
  DataZoomComponent,
} from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'
import type { ECharts } from 'echarts/core'

echarts.use([BarChart, TitleComponent, TooltipComponent, GridComponent, DataZoomComponent, CanvasRenderer])

const userStore = useUserStore()
const studyStore = useStudyStore()
const orderStore = useOrderStore()

const chartRef = ref<HTMLElement>()
const chartInstance = shallowRef<ECharts>()

// 从store计算统计数据
const totalStudyTime = computed(() => {
  // 将秒转换为小时
  return Math.round(studyStore.totalStudyTime / 3600)
})

const completedCourses = computed(() => {
  return orderStore.myOrders.length
})

const averageScore = computed(() => {
  // TODO: 需要新的API来获取平均分数
  // 暂时使用模拟数据
  return 87.5
})

const studyDays = computed(() => {
  return studyStore.statistics.length
})

// 课程成绩表格列定义
const scoreColumns = [
  {
    title: '课程名称',
    dataIndex: 'courseName',
    key: 'courseName',
  },
  {
    title: '考试分数',
    dataIndex: 'score',
    key: 'score',
  },
  {
    title: '学习时长',
    dataIndex: 'studyTime',
    key: 'studyTime',
  },
  {
    title: '完成日期',
    dataIndex: 'completedDate',
    key: 'completedDate',
  },
]

// 课程成绩数据 - 基于已购买课程和学习统计计算
const courseScores = computed(() => {
  // TODO: 需要API来获取每门课程的考试分数
  // 暂时基于订单和学习统计生成模拟数据
  return orderStore.myOrders.map((order, index) => ({
    key: order.id.toString(),
    courseName: `课程 ${order.courseId}`, // 需要从课程详情API获取实际课程名称
    score: Math.floor(Math.random() * 30 + 70), // 模拟分数，需要真实API
    studyTime: Math.floor(Math.random() * 30 + 20), // 可以从学习统计中计算
    completedDate: new Date(order.paymentTime).toLocaleDateString(),
  }))
})

// 方法
const getScoreColor = (score: number) => {
  if (score >= 90) return 'green'
  if (score >= 80) return 'blue'
  if (score >= 70) return 'orange'
  return 'red'
}

function buildChartOption() {
  const stats = [...studyStore.statistics].sort(
    (a, b) => new Date(a.date).getTime() - new Date(b.date).getTime(),
  )
  const dates = stats.map((s) => s.date)
  const times = stats.map((s) => +(s.studyTime ).toFixed(1))

  return {
    tooltip: {
      trigger: 'axis' as const,
      formatter(params: any) {
        const p = Array.isArray(params) ? params[0] : params
        return `${p.name}<br/>学习时长：${p.value} 分钟`
      },
    },
    grid: { left: 50, right: 20, bottom: 60, top: 20 },
    xAxis: {
      type: 'category' as const,
      data: dates,
      axisLabel: { rotate: 40, fontSize: 11 },
    },
    yAxis: {
      type: 'value' as const,
      name: '分钟',
      minInterval: 1,
    },
    dataZoom: [
      {
        type: 'slider' as const,
        start: dates.length > 14 ? Math.max(0, 100 - (14 / dates.length) * 100) : 0,
        end: 100,
        height: 20,
        bottom: 5,
      },
    ],
    series: [
      {
        type: 'bar' as const,
        data: times,
        itemStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#1890ff' },
            { offset: 1, color: '#69c0ff' },
          ]),
          borderRadius: [4, 4, 0, 0],
        },
        barMaxWidth: 32,
      },
    ],
  }
}

function initChart() {
  if (!chartRef.value) return
  chartInstance.value = echarts.init(chartRef.value)
  chartInstance.value.setOption(buildChartOption())
}

function handleResize() {
  chartInstance.value?.resize()
}

watch(
  () => studyStore.statistics,
  () => {
    nextTick(() => {
      if (chartInstance.value) {
        chartInstance.value.setOption(buildChartOption(), true)
      } else {
        initChart()
      }
    })
  },
  { deep: true },
)

onMounted(async () => {
  if (userStore.user) {
    await Promise.all([
      studyStore.fetchStatistics(userStore.user.id),
      orderStore.fetchMyOrders(userStore.user.id),
    ])
  }
  nextTick(() => initChart())
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  chartInstance.value?.dispose()
})
</script>

<style lang="less" scoped>
.tab-content {
  h2 {
    font-size: 24px;
    font-weight: 600;
  }

  .stats-cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 16px;
    margin-bottom: 24px;

    .stat-card {
      text-align: center;
    }
  }

  .chart-card {
    margin-bottom: 24px;

    .chart-container {
      width: 100%;
      height: 350px;
    }
  }
}

@media (max-width: 768px) {
  .stats-cards {
    grid-template-columns: repeat(2, 1fr);
  }
}
</style>
