import Vue from 'vue'
import App from './App.vue'
import router from './router'
import store from './store'

Vue.config.productionTip = false

let instance: Vue | null = null

interface QiankunProps {
  container?: HTMLElement
  message?: string
}

function render(props: QiankunProps = {}) {
  const { container } = props
  instance = new Vue({
    router,
    store,
    render: h => h(App)
  }).$mount(container ? container.querySelector('#app') as Element : '#app')
}

// 独立运行时
if (!(window as any).__POWERED_BY_QIANKUN__) {
  render()
}

// qiankun 生命周期
export async function bootstrap(): Promise<void> {
  console.log('vue2-ts-app1 bootstraped')
}

export async function mount(props: QiankunProps): Promise<void> {
  console.log('vue2-ts-app1 mounted', props)
  render(props)
}

export async function unmount(): Promise<void> {
  console.log('vue2-ts-app1 unmounted')
  if (instance) {
    instance.$destroy()
    instance = null
  }
}