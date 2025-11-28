# 贡献指南

## 提交规范

本项目使用 [Conventional Commits](https://www.conventionalcommits.org/) 规范。

### 提交类型

- `feat`: 新功能
- `fix`: 修复 bug
- `docs`: 文档更新
- `style`: 代码格式调整（不影响功能）
- `refactor`: 重构代码
- `perf`: 性能优化
- `test`: 添加或修改测试
- `chore`: 构建过程或辅助工具的变动

### 提交格式

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

### 示例

```bash
feat(vue3-main): 添加子应用路由导航
fix(vue2-app1): 修复微前端生命周期问题
docs: 更新 README 安装说明
chore: 更新依赖版本
```

## 开发流程

1. **安装依赖**
   ```bash
   # 安装所有应用依赖
   install-all.bat
   ```

2. **启动开发环境**
   ```bash
   # 启动基础版（Vue3 主应用 + Vue2 子应用）
   start-basic.bat
   
   # 启动 Vue2 版（Vue2 主应用 + Vue2 子应用）
   start-vue2.bat
   ```

3. **提交代码**
   ```bash
   # 使用快速提交脚本
   commit.bat "feat: 添加新功能"
   
   # 或手动提交
   git add .
   git commit -m "feat: 添加新功能"
   ```

## 项目结构

```
qiankun-demo/
├── vue3-main/                     # Vue3 主应用 (Vite)
├── vue2-main/                     # Vue2 主应用 (Vue CLI)
├── vue2-app1/                     # Vue2 子应用 1 (Vue CLI)
├── vue2-app2/                     # Vue2 子应用 2 (Vue CLI)
├── vue2-js-app1/                  # Vue2 JS 子应用 (Vue CLI)
├── vue2-ts-app1/                  # Vue2 TS 子应用 (Vue CLI)
├── vue2-ts-main/                  # Vue2 TS 主应用 (Vue CLI)
├── vue3-ts-webpack-main/          # Vue3 TS Webpack 主应用 (Vue CLI)
├── vue3-ts-vite-vben-main/        # Vue3 TS Vite Vben 主应用 (Vite)
└── 各种脚本和配置文件
```

## 注意事项

1. **端口分配**: 确保各应用使用不同端口，避免冲突
2. **依赖管理**: 统一使用 pnpm 管理依赖
3. **代码规范**: 遵循 ESLint 配置
4. **提交规范**: 使用约定式提交格式

## 故障排除

如遇到问题，请参考 [TROUBLESHOOTING.md](./TROUBLESHOOTING.md) 文件。