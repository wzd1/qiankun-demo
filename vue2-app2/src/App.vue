<template>
  <div class="app">
    <h1>Vue2 子应用 2</h1>
    <p>这是一个运行在 qiankun 微前端架构中的 Vue2 子应用。</p>
  </div>
</template>

<script>
export default {
  name: 'App'
}
</script>

<style>
html,
body,
h1 {
  padding: 0;
  margin: 0;
}
.app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  height: 100vh;
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
  color: white;
  padding: 20px;
  text-align: center;
}
</style>