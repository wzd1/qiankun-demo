<template>
  <div class="vue2-ts-main-app">
    <h1>Vue2 TypeScript 主应用</h1>
    <nav>
      <router-link to="/">首页</router-link>
      <router-link to="/vue2-ts-app1">Vue2 TS 子应用</router-link>
      <router-link to="/vue2-js-app1">Vue2 JS 子应用</router-link>
    </nav>
    <div id="subapp-container"></div>
  </div>
</template>

<script lang="ts">
import { Component, Vue } from 'vue-property-decorator'

@Component
export default class App extends Vue {
  name = 'App'
}
</script>

<style>
.vue2-ts-main-app {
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