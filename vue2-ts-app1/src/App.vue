<template>
  <div class="app">
    <h1>Vue2 TypeScript 子应用</h1>
    <p>这是一个使用 TypeScript 开发的 Vue2 子应用。</p>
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
  background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
  color: #333;
}
</style>