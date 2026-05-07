import { defineNuxtConfig } from 'nuxt'

export default defineNuxtConfig({
  ssr: true,
  app: {
    head: {
      title: 'Rahul Lore — Software Engineer',
      meta: [{ name: 'description', content: 'Rahul Lore — Engineering portfolio' }]
    }
  }
})
