import Vue from 'vue'
import Router from 'vue-router'
import Home from '../views/Home.vue'

Vue.use(Router)

export default new Router({
  mode: 'history',
  base: (window as any).__POWERED_BY_QIANKUN__ ? '/vue2-ts-app1' : '/',
  routes: [
    {
      path: '/',
      name: 'Home',
      component: Home
    }
  ]
})