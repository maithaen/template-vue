import { defineStore } from 'pinia'
import { ref } from 'vue'

export const useSidebarStore = defineStore('sidebar', () => {
  const isCollapsed = ref(false)
  const isMobileOpen = ref(false)

  const toggle = () => {
    isCollapsed.value = !isCollapsed.value
    localStorage.setItem('sidebar-collapsed', String(isCollapsed.value))
  }

  const collapse = () => {
    isCollapsed.value = true
    localStorage.setItem('sidebar-collapsed', 'true')
  }

  const expand = () => {
    isCollapsed.value = false
    localStorage.setItem('sidebar-collapsed', 'false')
  }

  const toggleMobile = () => {
    isMobileOpen.value = !isMobileOpen.value
  }

  const closeMobile = () => {
    isMobileOpen.value = false
  }

  // Initialize from localStorage
  const init = () => {
    const stored = localStorage.getItem('sidebar-collapsed')
    if (stored !== null) {
      isCollapsed.value = stored === 'true'
    }
  }

  init()

  return {
    isCollapsed,
    isMobileOpen,
    toggle,
    collapse,
    expand,
    toggleMobile,
    closeMobile
  }
})
