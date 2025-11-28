# Qiankun 微前端 Demo

本项目演示了基于 qiankun 的微前端架构，包含以下应用：

## 项目结构

```
qiankun-demo/
├── vue3-main/                     # Vue3 主应用 (基础版)
├── vue2-main/                     # Vue2 主应用 (基础版) 
├── vue2-app1/                     # Vue2 子应用 1 (基础版)
├── vue2-app2/                     # Vue2 子应用 2 (基础版)
├── vue3-ts-vite-vben-main/        # Vue3 + TS + Vite + Vben Admin 主应用
├── vue3-ts-webpack-main/          # Vue3 + TS + Webpack 主应用
├── vue2-ts-main/                  # Vue2 + TS 主应用
├── vue2-ts-app1/                  # Vue2 + TS 子应用
└── vue2-js-app1/                  # Vue2 + JS 子应用
```

## 快速开始

### 安装依赖

**方式一：使用批处理脚本（推荐）**
```bash
# Windows 用户
install-all.bat

# 或者使用 pnpm 工作区
pnpm install:all
```

**方式二：手动安装**
```bash
# 为每个应用安装依赖
cd vue3-main && pnpm install
cd ../vue2-main && pnpm install
cd ../vue2-app1 && pnpm install
cd ../vue2-app2 && pnpm install
```

### 启动应用

**方式一：使用批处理脚本（推荐）**

1. **启动 Vue3 主应用 + Vue2 子应用**
   ```bash
   # Windows 用户
   start-basic.bat
   
   # 访问 http://localhost:8080
   ```

2. **启动 Vue2 主应用 + Vue2 子应用**
   ```bash
   # Windows 用户
   start-vue2.bat
   
   # 访问 http://localhost:8083
   ```

**方式二：手动启动**

1. **启动 Vue3 主应用 + Vue2 子应用**
   ```bash
   # 启动 Vue3 主应用 (端口 8080)
   cd vue3-main && pnpm dev
   
   # 启动 Vue2 子应用 1 (端口 8081)
   cd vue2-app1 && pnpm serve
   
   # 启动 Vue2 子应用 2 (端口 8082)
   cd vue2-app2 && pnpm serve
   
   # 访问 http://localhost:8080
   ```

2. **启动 Vue2 主应用 + Vue2 子应用**
   ```bash
   # 启动 Vue2 主应用 (端口 8083)
   cd vue2-main && pnpm serve
   
   # 启动 Vue2 子应用 1 (端口 8081)
   cd vue2-app1 && pnpm serve
   
   # 启动 Vue2 子应用 2 (端口 8082)
   cd vue2-app2 && pnpm serve
   
   # 访问 http://localhost:8083
   ```

## 技术栈

- **主应用**：Vue 3 + Vite / Vue 2 + Vue CLI
- **子应用**：Vue 2 + Vue CLI
- **微前端框架**：qiankun

## 关键配置说明

### 主应用配置

1. **注册微应用**：在 `main.js` 中使用 `registerMicroApps` 注册子应用
2. **启动 qiankun**：调用 `start()` 方法启动微前端框架

### 子应用配置

1. **导出生命周期函数**：`bootstrap`、`mount`、`unmount`
2. **配置 webpack**：设置 `library` 和 `libraryTarget`
3. **处理路由**：根据 `window.__POWERED_BY_QIANKUN__` 判断是否在 qiankun 环境中运行

## 端口分配

| 应用 | 端口 | 访问地址 |
|------|------|----------|
| Vue3 主应用 | 8080 | http://localhost:8080 |
| Vue2 主应用 | 8083 | http://localhost:8083 |
| Vue2 子应用 1 | 8081 | http://localhost:8081 |
| Vue2 子应用 2 | 8082 | http://localhost:8082 |
| Vue2 JS 子应用 | 8084 | http://localhost:8084 |
| Vue2 TS 子应用 | 8085 | http://localhost:8085 |
| Vue2 TS 主应用 | 8086 | http://localhost:8086 |
| Vue3 TS Webpack 主应用 | 8087 | http://localhost:8087 |
| Vue3 TS Vite Vben 主应用 | 8088 | http://localhost:8088 |

## 注意事项

1. **依赖安装**：推荐使用 pnpm，如果没有安装请先执行 `npm install -g pnpm`
2. **ESLint 版本**：已修复 ESLint 9.x 与 Vue CLI 5.x 的兼容性问题
3. **端口冲突**：所有应用已配置不同端口，避免冲突
4. **CORS 配置**：所有应用已配置 CORS 头以允许主应用访问
5. **启动顺序**：建议先启动子应用，再启动主应用
6. **Vben Admin**：已替换为 Ant Design Vue，避免依赖问题

## Git 版本控制

项目已配置基本的 Git 设置：

```bash
# 初始化 Git 仓库
init-git.bat

# 快速提交更改
commit.bat "提交信息"
```

详细的贡献指南请参考 [CONTRIBUTING.md](./CONTRIBUTING.md)。