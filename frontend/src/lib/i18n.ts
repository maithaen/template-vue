import { createI18n } from 'vue-i18n'
import en from '@/locales/en.json'
import lo from '@/locales/lo.json'

export type Locale = 'en' | 'lo'

export const LOCALES: { code: Locale; name: string; nativeName: string }[] = [
  { code: 'en', name: 'English', nativeName: 'English' },
  { code: 'lo', name: 'Lao', nativeName: 'ພາສາລາວ' }
]

// Get stored locale or default to English
const getStoredLocale = (): Locale => {
  const stored = localStorage.getItem('locale') as Locale | null
  if (stored && LOCALES.some(l => l.code === stored)) {
    return stored
  }
  // Check browser language
  const browserLang = navigator.language.split('-')[0]
  if (browserLang === 'lo') return 'lo'
  return 'en'
}

export const i18n = createI18n({
  legacy: false,
  locale: getStoredLocale(),
  fallbackLocale: 'en',
  messages: {
    en,
    lo
  }
})

// Helper to change locale
export const setLocale = (locale: Locale) => {
  i18n.global.locale.value = locale
  localStorage.setItem('locale', locale)
  document.querySelector('html')?.setAttribute('lang', locale)
}

// Get current locale
export const getCurrentLocale = (): Locale => {
  return i18n.global.locale.value as Locale
}
