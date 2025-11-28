<template>
  <div class="home">
    <h1>Vben Admin 主应用首页</h1>
    <h1>Vue3 TS Vite Vben 主应用测试</h1>
    <p>这是一个基于 Vue 3 + TypeScript + Vite + Ant Design Vue 的微前端主应用</p>
  </div>
</template>

<script setup lang="ts">
</script>

<style scoped>
.home {
  padding: 20px;
}

nav {
  margin: 20px 0;
}

nav a {
  margin-right: 20px;
  padding: 10px 20px;
  background: #1890ff;
  color: white;
  text-decoration: none;
  border-radius: 4px;
}

#subapp-container {
  margin-top: 20px;
  border: 1px solid #ddd;
  min-height: 400px;
}
</style>