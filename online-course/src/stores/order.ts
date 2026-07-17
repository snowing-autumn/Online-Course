import { defineStore } from 'pinia'
import { authFetch } from '@/services/api'

export interface Order {
  id: number
  orderNo: string
  studentId: number
  courseId: number
  originalPrice: number
  discountAmount: number
  finalPrice: number
  paymentMethod: string
  paymentTime: string
  status: 'PENDING' | 'PAID' | 'REFUNDED'
  refundReason?: string
  refundTime?: string
  createdAt: string
  updatedAt: string
}

export interface CreateOrderPayload {
  userId: number
  courseId: number
  originalPrice: number
  finalPrice: number
}

export const useOrderStore = defineStore('order', {
  state: () => ({
    myOrders: [] as Order[],
    currentOrder: null as Order | null,
    loading: false,
    error: null as string | null,
  }),
  actions: {
    async createOrder(payload: CreateOrderPayload) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch('/api/order/create', {
          method: 'POST',
          body: JSON.stringify(payload),
        })
        if (data.code === 200) {
          return { success: true, message: '订单创建成功' }
        } else {
          throw new Error(data.message || '订单创建失败')
        }
      } catch (error) {
        this.error = error instanceof Error ? error.message : '订单创建失败'
        throw error
      } finally {
        this.loading = false
      }
    },

    async fetchMyOrders(userId: number) {
      this.loading = true
      this.error = null
      try {
        const data = await authFetch<Order[]>(`/api/order/user/${userId}/purchased`)
        if (data.code === 200) {
          this.myOrders = data.data || []
        } else {
          throw new Error(data.message || '获取订单列表失败')
        }
      } catch (error) {
        console.error('获取订单列表失败:', error)
        this.error = error instanceof Error ? error.message : '获取订单列表失败'
      } finally {
        this.loading = false
      }
    },

    async checkPurchased(userId: number, courseId: number): Promise<boolean> {
      try {
        const data = await authFetch<boolean>(`/api/order/check?userId=${userId}&courseId=${courseId}`)
        if (data.code === 200) {
          return data.data === true
        } else {
          throw new Error(data.message || '检查购买状态失败')
        }
      } catch (error) {
        console.error('检查购买状态失败:', error)
        return false
      }
    },
  },
})
