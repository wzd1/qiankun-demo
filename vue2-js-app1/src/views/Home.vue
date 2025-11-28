<template>
  <div class="home">
    <h1>Vue2 JS 子应用</h1>
    <p>这是一个基于 Vue 2 + JavaScript 的微前端子应用</p>
    <div class="info">
      <h3>应用信息</h3>
      <ul>
        <li>框架：Vue 2.7.16</li>
        <li>语言：JavaScript</li>
        <li>路由：Vue Router 3.x</li>
        <li>状态管理：Vuex 3.x</li>
        <li>端口：8084</li>
        <li>运行模式：{{ isQiankun ? 'qiankun 微前端' : '独立运行' }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'Home',
  computed: {
    isQiankun() {
      return window.__POWERED_BY_QIANKUN__
    }
  }
}
</script>

<style scoped>
body,
h1 {
  padding: 0;
  margin: 0;
}
.home {
  text-align: center;
  height: 100vh;
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

.info {
  margin-top: 30px;
  padding: 20px;
  /* background: #f5f5f5; */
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