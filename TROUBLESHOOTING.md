# 故障排除指南

## 常见问题及解决方案

### 1. pnpm install 失败

**问题描述**：执行 `pnpm install` 时出现依赖安装失败

**解决方案**：
```bash
# 清理缓存
pnpm store prune

# 删除 node_modules 和 pnpm-lock.yaml
rm -rf node_modules pnpm-lock.yaml

# 重新安装
pnpm install
```

### 2. ESLint 版本冲突

**问题描述**：ESLint 9.x 与 Vue CLI 5.x 不兼容

**解决方案**：已在所有项目中降级到兼容版本
- ESLint: ^7.32.0
- @typescript-eslint/eslint-plugin: ^5.62.0
- @typescript-eslint/parser: ^5.62.0

### 3. 端口被占用

**问题描述**：启动时提示端口被占用

**解决方案**：
```bash
# 查看端口占用情况
netstat -ano | findstr :8080

# 杀死占用端口的进程
taskkill /PID <进程ID> /F
```

### 4. 子应用无法加载

**问题描述**：主应用中子应用显示加载失败

**可能原因及解决方案**：

1. **子应用未启动**
   - 确保子应用已启动并运行在正确端口

2. **CORS 问题**
   - 检查子应用的 vue.config.js 中是否配置了 CORS 头

3. **子应用导出问题**
   - 检查子应用的 main.js 是否正确导出生命周期函数

### 5. TypeScript 编译错误

**问题描述**：TS 项目编译失败

**解决方案**：
```bash
# 检查 TypeScript 版本
npx tsc --version

# 重新生成类型声明
npx tsc --noEmit
```

### 6. Vite 项目启动失败

**问题描述**：Vite 项目无法启动

**解决方案**：
```bash
# 清理 Vite 缓存
rm -rf node_modules/.vite

# 重新安装依赖
pnpm install
```

### 7. Vue CLI 项目启动失败

**问题描述**：Vue CLI 项目无法启动

**解决方案**：
```bash
# 检查 Vue CLI 版本
vue --version

# 如果版本过低，升级 Vue CLI
npm install -g @vue/cli@latest
```

## 调试技巧

### 1. 查看网络请求
打开浏览器开发者工具，查看 Network 面板，检查子应用的加载请求是否成功

### 2. 查看控制台错误
查看 Console 面板中的错误信息，通常会提供具体的错误原因

### 3. 检查 qiankun 状态
在浏览器控制台中执行：
```javascript
// 查看已注册的微应用
window.__POWERED_BY_QIANKUN__

// 查看当前激活的应用
console.log(window.history.location)
```

## Git 提交规范

使用约定式提交格式：

```bash
# 使用快速提交脚本
commit.bat "fix: 修复子应用加载问题"

# 或手动提交
git add .
git commit -m "fix: 修复子应用加载问题"
```

## 联系支持

如果以上解决方案都无法解决问题，请：

1. 检查项目的 GitHub Issues
2. 提供详细的错误信息和环境信息
3. 包含复现步骤

## 环境要求

- Node.js >= 16.0.0
- pnpm >= 7.0.0
- 现代浏览器（Chrome、Firefox、Safari、Edge）