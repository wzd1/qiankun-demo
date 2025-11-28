import Vue from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'

Vue.config.productionTip = false

let instance = null

function render(props = {}) {
  const { container } = props
  instance = new Vue({
    router,
    store,
    render: h => h(App)
  }).$mount(container ? container.querySelector('#app') : '#app')
}

// 独立运行时
if (!window.__POWERED_BY_QIANKUN__) {
  render()
}

// qiankun 生命周期
export async function bootstrap() {
  console.log('vue2-js-app1 bootstraped')
}

export async function mount(props) {
  console.log('vue2-js-app1 mounted', props)
  render(props)
}

export async function unmount() {
  console.log('vue2-js-app1 unmounted')
  if (instance) {
    instance.$destroy()
    instance = null
  }
}