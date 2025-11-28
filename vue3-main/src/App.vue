<template>
  <div class="main-app">
    <h1>Vue3 主应用</h1>
    <nav>
      <router-link to="/">首页</router-link>
      <router-link to="/vue2-app1">Vue2 子应用1</router-link>
      <router-link to="/vue2-app2">Vue2 子应用2</router-link>
    </nav>
    <router-view/>
    <div id="subapp-container"></div>
  </div>
</template>

<script>
export default {
  name: 'App'
}
</script>

<style>
.main-app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  margin-top: 60px;
}
nav {
  margin: 20px 0;
}
nav a {
  margin: 0 10px;
  color: #42b983;
  text-decoration: none;
}
nav a:hover {
  text-decoration: underline;
}
</style>