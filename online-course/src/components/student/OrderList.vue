<template>
  <div class="tab-content">
    <h2>购买记录</h2>

    <div v-if="loading" class="loading-container">
      <a-spin size="large" tip="加载购买记录..." />
    </div>

    <div v-else-if="orders.length === 0" class="empty-state">
      <a-empty description="您还没有购买任何课程" />
    </div>

    <div v-else class="orders-list">
      <a-card v-for="order in orders" :key="order.id" class="order-card">
        <div class="order-content">
          <div class="order-info">
            <img :src="order.courseCover" :alt="order.courseName" class="course-cover" />
            <div class="order-details">
              <h4>{{ order.courseName }}</h4>
              <p class="order-id">订单号：{{ order.id }}</p>
              <p class="order-date">购买日期：{{ order.purchaseDate }}</p>
            </div>
          </div>
          <div class="order-actions">
            <div class="price">¥{{ order.price }}</div>
            <div class="refund-section">
              <a-button
                v-if="order.refundStatus === 'none'"
                type="primary"
                danger
                size="small"
                @click="requestRefund(order)"
              >
                申请退款
              </a-button>
              <a-tag v-else :color="getRefundStatusColor(order.refundStatus)">
                {{ getRefundStatusText(order.refundStatus) }}
              </a-tag>
            </div>
          </div>
        </div>
      </a-card>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { message } from 'ant-design-vue'
import { useUserStore } from '@/stores/user'
import { useOrderStore } from '@/stores/order'

const userStore = useUserStore()
const orderStore = useOrderStore()

// 从store获取订单数据
const orders = computed(() => {
  return orderStore.myOrders.map((order) => ({
    id: order.orderNo,
    courseName: `课程 ${order.courseId}`, // TODO: 需要API获取课程详情
    courseCover: `/images/${order.courseId}.jpg`, // 使用courseId生成图片路径
    purchaseDate: new Date(order.paymentTime).toLocaleDateString(),
    price: order.finalPrice,
    refundStatus: order.status === 'REFUNDED' ? 'completed' : 'none', // 根据订单状态映射退款状态
    originalOrder: order, // 保留原始订单数据
  }))
})

const loading = computed(() => orderStore.loading)

// 方法
const requestRefund = async (order: any) => {
  // TODO: 需要实现退款申请API
  // 暂时使用本地状态更新
  try {
    // 模拟API调用
    message.loading('正在提交退款申请...', 1)

    setTimeout(() => {
      order.refundStatus = 'processing'
      message.success('退款申请已提交，请等待审核')
    }, 1000)

    // 实际应该调用退款API:
    // await orderStore.requestRefund(order.originalOrder.id, refundReason)
  } catch (error) {
    message.error('退款申请失败，请稍后重试')
  }
}

// 组件挂载时获取订单数据
onMounted(async () => {
  if (userStore.user) {
    await orderStore.fetchMyOrders(userStore.user.id)
  }
})

const getRefundStatusColor = (status: string) => {
  switch (status) {
    case 'processing':
      return 'orange'
    case 'completed':
      return 'green'
    case 'rejected':
      return 'red'
    default:
      return 'default'
  }
}

const getRefundStatusText = (status: string) => {
  switch (status) {
    case 'processing':
      return '退款处理中'
    case 'completed':
      return '已退款'
    case 'rejected':
      return '退款被拒'
    default:
      return '未知状态'
  }
}
</script>

<style lang="less" scoped>
.tab-content {
  h2 {
    font-size: 24px;
    font-weight: 600;
  }

  .orders-list {
    display: flex;
    flex-direction: column;
    gap: 16px;

    .order-card {
      .order-content {
        display: flex;
        justify-content: space-between;
        align-items: center;

        .order-info {
          display: flex;
          gap: 16px;

          .course-cover {
            width: 100px;
            height: 80px;
            border-radius: 6px;
            object-fit: cover;
          }
        }
      }
    }
  }
}
</style>
