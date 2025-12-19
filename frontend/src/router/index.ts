import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      component: () => import('@/views/layouts/MainLayout.vue'),
      children: [
        {
          path: '',
          name: 'home',
          component: () => import('@/views/HomeView.vue'),
          meta: { title: 'Home' }
        },
        {
          path: 'items',
          name: 'items',
          component: () => import('@/views/ItemsView.vue'),
          meta: { title: 'Items' }
        },
        {
          path: 'settings',
          name: 'settings',
          component: () => import('@/views/SettingsView.vue'),
          meta: { title: 'Settings' }
        }
      ]
    }
  ]
})

// Update document title
router.beforeEach((to) => {
  const title = to.meta.title as string
  document.title = title ? `${title} | Template Vue` : 'Template Vue'
})

export default router
