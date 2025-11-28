# Qiankun 微前端 Demo

本项目是一个完整的基于 qiankun 的微前端架构演示项目，包含多种技术栈组合的主应用和子应用。

## 🏗️ 项目架构

### 主应用 (5个)
- **vue3-main** - Vue 3 + Vite 基础主应用
- **vue2-main** - Vue 2 + Vue CLI 基础主应用  
- **vue2-ts-main** - Vue 2 + TypeScript + Vue CLI 主应用
- **vue3-ts-webpack-main** - Vue 3 + TypeScript + Webpack + Pinia 主应用
- **vue3-ts-vite-vben-main** - Vue 3 + TypeScript + Vite + Ant Design Vue 主应用 (Select导航)

### 子应用 (4个)
- **vue2-app1** - Vue 2 基础子应用 (蓝紫色渐变背景)
- **vue2-app2** - Vue 2 基础子应用 (粉红色渐变背景)
- **vue2-js-app1** - Vue 2 + JavaScript 子应用 (蓝色渐变背景)
- **vue2-ts-app1** - Vue 2 + TypeScript 子应用 (薄荷绿渐变背景)

## 🚀 快速开始

### 环境要求
- Node.js >= 16.0.0
- pnpm >= 7.0.0

### 安装依赖

**一键安装所有应用依赖：**
```bash
# Windows 批处理脚本
install-all.bat

# 或使用 pnpm 脚本
pnpm install:all
```

### 启动应用

**方式一：启动所有子应用 + 单独选择主应用**
```bash
# 1. 启动所有子应用（只需执行一次）
start-subapps.bat

# 2. 选择启动任意主应用
start-vue3-main.bat                    # Vue3 基础主应用
start-vue2-main.bat                    # Vue2 基础主应用
start-vue2-ts-main.bat                 # Vue2 TS 主应用
start-vue3-ts-webpack-main.bat         # Vue3 TS Webpack 主应用
start-vue3-ts-vite-vben-main.bat       # Vue3 TS Vite Vben 主应用
```

**方式二：使用 pnpm 脚本**
```bash
# 启动所有子应用
pnpm dev:subapps

# 启动指定主应用
pnpm dev:vue3-main
pnpm dev:vue2-main
pnpm dev:vue2-ts-main
pnpm dev:vue3-ts-webpack-main
pnpm dev:vue3-ts-vite-vben-main
```

## 🌐 端口分配

| 应用类型 | 应用名称 | 端口 | 访问地址 | 特色功能 |
|---------|---------|------|----------|----------|
| 主应用 | Vue3 基础版 | 8080 | http://localhost:8080 | Vite + 基础导航 |
| 主应用 | Vue2 基础版 | 8083 | http://localhost:8083 | Vue CLI + 基础导航 |
| 主应用 | Vue2 TS 版 | 8086 | http://localhost:8086 | TypeScript + 基础导航 |
| 主应用 | Vue3 TS Webpack 版 | 8087 | http://localhost:8087 | Webpack + Pinia |
| 主应用 | Vue3 TS Vite Vben 版 | 8088 | http://localhost:8088 | Ant Design + Select导航 |
| 子应用 | Vue2 子应用 1 | 8081 | http://localhost:8081 | 蓝紫色背景 |
| 子应用 | Vue2 子应用 2 | 8082 | http://localhost:8082 | 粉红色背景 |
| 子应用 | Vue2 JS 子应用 | 8084 | http://localhost:8084 | 蓝色背景 |
| 子应用 | Vue2 TS 子应用 | 8085 | http://localhost:8085 | 薄荷绿背景 |

## 🎨 特色功能

### 视觉设计
- **子应用背景色**：每个子应用都有独特的全屏渐变背景色
- **响应式设计**：子应用在独立运行时全屏显示，在微前端环境中适应容器
- **现代化 UI**：使用 Ant Design Vue 和自定义样式

### 导航方式
- **传统导航**：大部分主应用使用 router-link 导航
- **Select 导航**：vue3-ts-vite-vben-main 使用下拉选择框导航

### 技术栈覆盖
- **构建工具**：Vite、Webpack、Vue CLI
- **语言支持**：JavaScript、TypeScript
- **状态管理**：Vuex、Pinia
- **UI 框架**：Ant Design Vue
- **代码规范**：ESLint 配置优化

## 🛠️ 技术实现

### 微前端配置
- **主应用**：使用 qiankun 的 `registerMicroApps` 和 `start` API
- **子应用**：导出标准的 `bootstrap`、`mount`、`unmount` 生命周期
- **路由配置**：支持 history 模式，动态 base 路径
- **样式隔离**：子应用样式不影响主应用

### 构建优化
- **依赖管理**：统一使用 pnpm，版本兼容性优化
- **ESLint 配置**：修复 ESLint 9.x 与 Vue CLI 5.x 兼容性
- **TypeScript 支持**：完整的类型定义和配置
- **CORS 配置**：所有应用支持跨域访问

## 📁 项目结构

```
qiankun-demo/
├── 主应用/
│   ├── vue3-main/                     # Vue3 + Vite 基础版
│   ├── vue2-main/                     # Vue2 + Vue CLI 基础版
│   ├── vue2-ts-main/                  # Vue2 + TS 版
│   ├── vue3-ts-webpack-main/          # Vue3 + TS + Webpack 版
│   └── vue3-ts-vite-vben-main/        # Vue3 + TS + Vite + Ant Design 版
├── 子应用/
│   ├── vue2-app1/                     # Vue2 基础子应用
│   ├── vue2-app2/                     # Vue2 基础子应用
│   ├── vue2-js-app1/                  # Vue2 + JS 子应用
│   └── vue2-ts-app1/                  # Vue2 + TS 子应用
├── 脚本工具/
│   ├── install-all.bat               # 批量安装依赖
│   ├── start-subapps.bat             # 启动所有子应用
│   ├── start-*-main.bat              # 启动各个主应用
│   ├── init-git.bat                  # Git 初始化
│   └── commit.bat                    # 快速提交
└── 配置文件/
    ├── .gitignore                    # Git 忽略配置
    ├── CONTRIBUTING.md               # 贡献指南
    └── TROUBLESHOOTING.md            # 故障排除指南
```

## 🔧 开发指南

### 添加新的主应用
1. 安装 qiankun：`pnpm add qiankun`
2. 注册微应用并启动 qiankun
3. 添加子应用容器：`<div id="subapp-container"></div>`
4. 配置路由匹配子应用的 activeRule

### 添加新的子应用
1. 配置 webpack 输出：`library` 和 `libraryTarget: 'umd'`
2. 导出生命周期函数：`bootstrap`、`mount`、`unmount`
3. 设置动态路由 base：`window.__POWERED_BY_QIANKUN__ ? '/app-name' : '/'`
4. 配置 CORS 头允许主应用访问

### 样式最佳实践
- 子应用使用 scoped 样式避免污染
- 根据 `window.__POWERED_BY_QIANKUN__` 判断运行环境
- 独立运行时使用全屏样式，微前端环境中适应容器

## 🐛 故障排除

常见问题请参考 [TROUBLESHOOTING.md](./TROUBLESHOOTING.md)

## 🤝 贡献指南

详细的贡献指南请参考 [CONTRIBUTING.md](./CONTRIBUTING.md)

## 📄 许可证

MIT License