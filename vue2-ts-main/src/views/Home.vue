<template>
  <div class="home">
    <h1>Vue2 TS 主应用</h1>
    <p>这是一个基于 Vue 2 + TypeScript 的微前端主应用</p>
    <nav>
      <router-link to="/vue2-ts-app1">Vue2 TS 子应用</router-link>
    </nav>
    <div id="subapp-container"></div>
  </div>
</template>

<script lang="ts">
import { Component, Vue } from 'vue-property-decorator'

@Component
export default class Home extends Vue {}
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
  background: #42b983;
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