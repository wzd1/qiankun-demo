<template>
  <div class="home" :class="{ 'qiankun-child': isQiankun }">
    <h1>Vue2 TS 子应用</h1>
    <p>这是一个基于 Vue 2 + TypeScript 的微前端子应用</p>
    <div class="info">
      <h3>应用信息</h3>
      <ul>
        <li>框架：Vue 2.7.16</li>
        <li>语言：TypeScript</li>
        <li>路由：Vue Router 3.x</li>
        <li>状态管理：Vuex 3.x</li>
        <li>端口：8085</li>
        <li>运行模式：{{ isQiankun ? 'qiankun 微前端' : '独立运行' }}</li>
      </ul>
    </div>
  </div>
</template>

<script lang="ts">
import { Component, Vue } from 'vue-property-decorator'

@Component
export default class Home extends Vue {
  get isQiankun(): boolean {
    return !!(window as any).__POWERED_BY_QIANKUN__
  }
}
</script>

<style scoped>
.home {
  padding: 20px;
  text-align: center;
  background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
  color: #333;
}

/* 独立运行时全屏 */
.home:not(.qiankun-child) {
  height: 100vh;
}

/* 微前端环境中适应容器 */
.home.qiankun-child {
  min-height: 400px;
}

.info {
  margin-top: 30px;
  padding: 20px;
  background: #f5f5f5;
  border-radius: 8px;
}

.info ul {
  list-style: none;
  padding: 0;
}

.info li {
  margin: 10px 0;
  padding: 8px;
  background: white;
  border-radius: 4px;
}
</style>