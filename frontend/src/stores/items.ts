import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import axios from 'axios'

export interface Item {
  id: string
  name: string
  description: string
  status: 'active' | 'inactive' | 'pending'
  createdAt: string
  updatedAt: string
}

export interface PaginatedResponse {
  items: Item[]
  total: number
  page: number
  perPage: number
  totalPages: number
}

const API_URL = import.meta.env.VITE_API_URL || ''

export const useItemStore = defineStore('items', () => {
  const items = ref<Item[]>([])
  const total = ref(0)
  const page = ref(1)
  const perPage = ref(10)
  const totalPages = ref(0)
  const isLoading = ref(false)
  const error = ref<string | null>(null)
  const searchQuery = ref('')
  const statusFilter = ref<string>('')

  const hasItems = computed(() => items.value.length > 0)
  const isEmpty = computed(() => !isLoading.value && items.value.length === 0)

  const fetchItems = async (newPage = 1) => {
    isLoading.value = true
    error.value = null

    try {
      const params = new URLSearchParams({
        page: newPage.toString(),
        perPage: perPage.value.toString()
      })

      if (searchQuery.value) {
        params.append('search', searchQuery.value)
      }
      if (statusFilter.value) {
        params.append('status', statusFilter.value)
      }

      const response = await axios.get<PaginatedResponse>(
        `${API_URL}/api/v1/items?${params.toString()}`
      )

      items.value = response.data.items
      total.value = response.data.total
      page.value = response.data.page
      totalPages.value = response.data.totalPages
    } catch (err: unknown) {
      error.value = err instanceof Error ? err.message : 'Failed to fetch items'
      console.error('Error fetching items:', err)
    } finally {
      isLoading.value = false
    }
  }

  const createItem = async (data: Partial<Item>) => {
    isLoading.value = true
    error.value = null

    try {
      await axios.post(`${API_URL}/api/v1/items`, data)
      await fetchItems(page.value)
      return true
    } catch (err: unknown) {
      error.value = err instanceof Error ? err.message : 'Failed to create item'
      console.error('Error creating item:', err)
      return false
    } finally {
      isLoading.value = false
    }
  }

  const updateItem = async (id: string, data: Partial<Item>) => {
    isLoading.value = true
    error.value = null

    try {
      await axios.put(`${API_URL}/api/v1/items/${id}`, data)
      await fetchItems(page.value)
      return true
    } catch (err: unknown) {
      error.value = err instanceof Error ? err.message : 'Failed to update item'
      console.error('Error updating item:', err)
      return false
    } finally {
      isLoading.value = false
    }
  }

  const deleteItem = async (id: string) => {
    isLoading.value = true
    error.value = null

    try {
      await axios.delete(`${API_URL}/api/v1/items/${id}`)
      await fetchItems(page.value)
      return true
    } catch (err: unknown) {
      error.value = err instanceof Error ? err.message : 'Failed to delete item'
      console.error('Error deleting item:', err)
      return false
    } finally {
      isLoading.value = false
    }
  }

  const setSearch = (query: string) => {
    searchQuery.value = query
    fetchItems(1)
  }

  const setStatusFilter = (status: string) => {
    statusFilter.value = status
    fetchItems(1)
  }

  return {
    items,
    total,
    page,
    perPage,
    totalPages,
    isLoading,
    error,
    searchQuery,
    statusFilter,
    hasItems,
    isEmpty,
    fetchItems,
    createItem,
    updateItem,
    deleteItem,
    setSearch,
    setStatusFilter
  }
})
