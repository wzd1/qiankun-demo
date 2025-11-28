import { createRouter, createWebHistory } from 'vue-router'
import Home from '../views/Home.vue'

const routes = [
  {
    path: '/',
    name: 'Home',
    component: Home
  },
  {
    path: '/vue2-ts-app1',
    name: 'Vue2TsApp1',
    component: Home
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

export default router