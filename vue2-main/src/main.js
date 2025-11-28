import Vue from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'
import { registerMicroApps, start } from 'qiankun'

Vue.config.productionTip = false

// 注册微应用
registerMicroApps([
  {
    name: 'vue2-app1',
    entry: '//localhost:8081',
    container: '#subapp-container',
    activeRule: '/vue2-app1'
  },
  {
    name: 'vue2-app2',
    entry: '//localhost:8082',
    container: '#subapp-container',
    activeRule: '/vue2-app2'
  }
])

// 启动 qiankun
start()

new Vue({
  router,
  store,
  render: h => h(App)
}).$mount('#app')