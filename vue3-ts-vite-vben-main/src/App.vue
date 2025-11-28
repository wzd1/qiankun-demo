<template>
  <div class="vben-main-app">
    <header class="app-header">
      <h1>Vben Admin 主应用</h1>
      <nav class="app-nav">
        <router-link to="/">首页</router-link>
        <router-link to="/vue2-ts-app1">Vue2 TS 子应用</router-link>
        <router-link to="/vue2-js-app1">Vue2 JS 子应用</router-link>
      </nav>
    </header>
    
    <main class="app-main">
      <router-view v-slot="{ Component }">
        <transition name="fade" mode="out-in">
          <component :is="Component" />
        </transition>
      </router-view>
      
      <!-- 子应用容器 -->
      <div id="subapp-container" class="subapp-container"></div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { onMounted, onUnmounted } from 'vue'

// Vben Admin 相关配置和生命周期管理
onMounted(() => {
  console.log('Vben Admin 主应用已挂载')
})

onUnmounted(() => {
  console.log('Vben Admin 主应用已卸载')
})
</script>

<style scoped>
.vben-main-app {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  min-height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
}

.app-header {
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  padding: 1rem 2rem;
  box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 100;
}

.app-header h1 {
  margin: 0 0 1rem 0;
  color: #333;
  font-size: 1.5rem;
}

.app-nav {
  display: flex;
  gap: 1rem;
}

.app-nav a {
  color: #666;
  text-decoration: none;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  transition: all 0.3s ease;
}

.app-nav a:hover,
.app-nav a.router-link-active {
  background: #667eea;
  color: white;
}

.app-main {
  padding: 2rem;
  max-width: 1200px;
  margin: 0 auto;
}

.subapp-container {
  margin-top: 2rem;
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  min-height: 400px;
  overflow: hidden;
}

.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>