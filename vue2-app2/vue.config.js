const { defineConfig } = require('@vue/cli-service')

module.exports = defineConfig({
  transpileDependencies: true,
  devServer: {
    port: 8082,
    headers: {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type'
    },
    allowedHosts: 'all'
  },
  configureWebpack: {
    output: {
      library: 'vue2-app2',
      libraryTarget: 'umd',
      globalObject: 'window'
    }
  }
})