module.exports = {
  transpileDependencies: true,
  devServer: {
    port: 8084,
    headers: {
      'Access-Control-Allow-Origin': '*'
    }
  },
  configureWebpack: {
    output: {
      library: 'vue2-js-app1',
      libraryTarget: 'umd'
    }
  }
}