// API调用的组合函数 - 统一错误处理和loading状态管理
import { ref, type Ref } from 'vue'
import { message } from 'ant-design-vue'

export interface UseApiReturn<T> {
  data: Ref<T | null>
  loading: Ref<boolean>
  error: Ref<string | null>
  execute: (...args: unknown[]) => Promise<T | null>
  reset: () => void
}

/**
 * 创建API调用钩子
 * @param apiFunction API函数
 * @param showSuccessMessage 是否显示成功消息
 * @param showErrorMessage 是否显示错误消息
 */
export function useApi<T>(
  apiFunction: (...args: unknown[]) => Promise<T>,
  options: {
    showSuccessMessage?: boolean
    showErrorMessage?: boolean
    successMessage?: string
    immediate?: boolean
  } = {}
): UseApiReturn<T> {
  const {
    showSuccessMessage = false,
    showErrorMessage = true,
    successMessage = '操作成功',
    immediate = false
  } = options

  const data = ref<T | null>(null) as Ref<T | null>
  const loading = ref(false)
  const error = ref<string | null>(null)

  const execute = async (...args: unknown[]): Promise<T | null> => {
    loading.value = true
    error.value = null

    try {
      const result = await apiFunction(...args)
      data.value = result

      if (showSuccessMessage) {
        message.success(successMessage)
      }

      return result
    } catch (err) {
      const errorMessage = err instanceof Error ? err.message : '操作失败'
      error.value = errorMessage

      if (showErrorMessage) {
        message.error(errorMessage)
      }

      console.error('API调用失败:', err)
      return null
    } finally {
      loading.value = false
    }
  }

  const reset = () => {
    data.value = null
    loading.value = false
    error.value = null
  }

  // 如果设置了immediate，则立即执行
  if (immediate) {
    execute()
  }

  return {
    data,
    loading,
    error,
    execute,
    reset
  }
}

/**
 * 批量API调用钩子
 */
export function useBatchApi<T extends Record<string, unknown>>(
  apis: Record<keyof T, (...args: unknown[]) => Promise<T[keyof T]>>,
  options: {
    showErrorMessage?: boolean
    immediate?: boolean
  } = {}
) {
  const { showErrorMessage = true, immediate = false } = options

  const data = ref<Partial<T>>({}) as Ref<Partial<T>>
  const loading = ref(false)
  const errors = ref<Record<string, string>>({})

  const execute = async (apiKeys?: (keyof T)[]): Promise<Partial<T>> => {
    loading.value = true
    const keysToExecute = apiKeys || Object.keys(apis)

    try {
      const promises = keysToExecute.map(async (key) => {
        try {
          const result = await apis[key]()
          data.value[key] = result
          delete errors.value[key as string]
          return { key, result, success: true }
        } catch (error) {
          const errorMessage = error instanceof Error ? error.message : '操作失败'
          errors.value[key as string] = errorMessage

          if (showErrorMessage) {
            message.error(`${String(key)}: ${errorMessage}`)
          }

          return { key, error: errorMessage, success: false }
        }
      })

      await Promise.allSettled(promises)
      return data.value
    } finally {
      loading.value = false
    }
  }

  const reset = () => {
    data.value = {}
    loading.value = false
    errors.value = {}
  }

  if (immediate) {
    execute()
  }

  return {
    data,
    loading,
    errors,
    execute,
    reset
  }
}

/**
 * 分页数据钩子
 */
export function usePaginatedApi<T>(
  apiFunction: (page: number, pageSize: number, ...args: unknown[]) => Promise<{
    data: T[]
    total: number
    current: number
    pageSize: number
  }>,
  initialPageSize = 10
) {
  const data = ref<T[]>([])
  const loading = ref(false)
  const error = ref<string | null>(null)
  const pagination = ref({
    current: 1,
    pageSize: initialPageSize,
    total: 0
  })

  const loadData = async (...args: unknown[]) => {
    loading.value = true
    error.value = null

    try {
      const result = await apiFunction(
        pagination.value.current,
        pagination.value.pageSize,
        ...args
      )

      data.value = result.data
      pagination.value = {
        current: result.current,
        pageSize: result.pageSize,
        total: result.total
      }

      return result
    } catch (err) {
      const errorMessage = err instanceof Error ? err.message : '加载数据失败'
      error.value = errorMessage
      message.error(errorMessage)
      return null
    } finally {
      loading.value = false
    }
  }

  const changePage = async (page: number, pageSize?: number) => {
    pagination.value.current = page
    if (pageSize) {
      pagination.value.pageSize = pageSize
    }
    await loadData()
  }

  const refresh = () => loadData()

  const reset = () => {
    data.value = []
    pagination.value = {
      current: 1,
      pageSize: initialPageSize,
      total: 0
    }
    loading.value = false
    error.value = null
  }

  return {
    data,
    loading,
    error,
    pagination,
    loadData,
    changePage,
    refresh,
    reset
  }
}

/**
 * 表单提交钩子
 */
export function useFormSubmit<T, R>(
  submitFunction: (formData: T) => Promise<R>,
  options: {
    onSuccess?: (result: R) => void
    onError?: (error: string) => void
    resetForm?: () => void
    showSuccessMessage?: boolean
    successMessage?: string
  } = {}
) {
  const {
    onSuccess,
    onError,
    resetForm,
    showSuccessMessage = true,
    successMessage = '提交成功'
  } = options

  const submitting = ref(false)
  const error = ref<string | null>(null)

  const submit = async (formData: T): Promise<R | null> => {
    submitting.value = true
    error.value = null

    try {
      const result = await submitFunction(formData)

      if (showSuccessMessage) {
        message.success(successMessage)
      }

      if (onSuccess) {
        onSuccess(result)
      }

      if (resetForm) {
        resetForm()
      }

      return result
    } catch (err) {
      const errorMessage = err instanceof Error ? err.message : '提交失败'
      error.value = errorMessage
      message.error(errorMessage)

      if (onError) {
        onError(errorMessage)
      }

      return null
    } finally {
      submitting.value = false
    }
  }

  return {
    submitting,
    error,
    submit
  }
}
