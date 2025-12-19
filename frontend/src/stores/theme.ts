import { defineStore } from 'pinia'
import { ref, watch } from 'vue'
import { useColorMode } from '@vueuse/core'

export type Theme = 'light' | 'dark' | 'auto'

export const useThemeStore = defineStore('theme', () => {
  const colorMode = useColorMode({
    attribute: 'class',
    modes: {
      light: 'light',
      dark: 'dark'
    }
  })

  const theme = ref<Theme>(colorMode.value === 'auto' ? 'auto' : colorMode.value as Theme)

  const setTheme = (newTheme: Theme) => {
    theme.value = newTheme
    colorMode.value = newTheme
    localStorage.setItem('theme', newTheme)
  }

  const toggleTheme = () => {
    const themes: Theme[] = ['light', 'dark', 'auto']
    const currentIndex = themes.indexOf(theme.value)
    const nextIndex = (currentIndex + 1) % themes.length
    setTheme(themes[nextIndex])
  }

  // Sync with color mode changes
  watch(colorMode, (newValue) => {
    if (newValue !== 'auto') {
      theme.value = newValue as Theme
    }
  })

  return {
    theme,
    colorMode,
    setTheme,
    toggleTheme
  }
})
