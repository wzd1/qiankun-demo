module.exports = {
  transpileDependencies: true,
  devServer: {
    port: 8085,
    headers: {
      'Access-Control-Allow-Origin': '*'
    }
  },
  configureWebpack: {
    output: {
      library: 'vue2-ts-app1',
      libraryTarget: 'umd'
    }
  }
}