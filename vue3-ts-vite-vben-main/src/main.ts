import { createApp } from 'vue'
import { createRouter, createWebHistory } from 'vue-router'
import { createPinia } from 'pinia'
import App from './App.vue'
import { registerMicroApps, start, type MicroApp } from 'qiankun'

// 创建应用实例
const app = createApp(App)
const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: '/',
      component: () => import('./views/Home.vue')
    }
  ]
})
const pinia = createPinia()

// 注册微应用
registerMicroApps([
  {
    name: 'vue2-ts-app1',
    entry: '//localhost:8085',
    container: '#subapp-container',
    activeRule: '/vue2-ts-app1',
    props: {
      message: '来自 Vben Admin 主应用的消息'
    }
  },
  {
    name: 'vue2-js-app1',
    entry: '//localhost:8084',
    container: '#subapp-container',
    activeRule: '/vue2-js-app1'
  }
])

// 启动 qiankun
start()

// 挂载插件
app.use(router)
app.use(pinia)
app.mount('#app')