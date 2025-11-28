import { createApp } from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import { registerMicroApps, start } from 'qiankun'

const app = createApp(App)
app.use(store)
app.use(router)
app.mount('#app')

// 注册微应用
registerMicroApps([
  {
    name: 'vue2-ts-app1',
    entry: '//localhost:8085',
    container: '#subapp-container',
    activeRule: '/vue2-ts-app1'
  }
])

// 启动 qiankun
start()