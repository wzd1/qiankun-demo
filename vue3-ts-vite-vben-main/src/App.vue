<template>
  <div class="vben-main-app">
    <nav class="app-nav">
      <select @change="handleRouteChange" v-model="currentRoute">
        <option value="/">首页</option>
        <option value="/vue2-ts-app1">Vue2 TS 子应用</option>
        <option value="/vue2-js-app1">Vue2 JS 子应用</option>
      </select>
    </nav>
    <router-view/>
    <!-- 子应用容器 -->
    <div id="subapp-container"></div>
  </div>
</template>

<script>
export default {
  name: 'App',
  data() {
    return {
      currentRoute: this.$route.path
    }
  },
  methods: {
    handleRouteChange(event) {
      const route = event.target.value
      this.$router.push(route)
    }
  },
  watch: {
    '$route'(to) {
      this.currentRoute = to.path
    }
  }
}
</script>

<style>
.vben-main-app{
  position: relative;
}
.app-nav {
  position: fixed;
  right: 50px;
  top: 5px;
}
.app-nav select {
  padding: 8px 12px;
  border: 1px solid #42b983;
  border-radius: 4px;
  background: white;
  color: #42b983;
  font-size: 14px;
  cursor: pointer;
}

.app-nav select:focus {
  outline: none;
  border-color: #369870;
}
</style>