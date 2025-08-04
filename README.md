# Horizon Desktop 🖥️

一个现代化的Flutter桌面游戏管理平台，为玩家提供统一的游戏管理入口。

## 📋 项目概述

Horizon Desktop 是一款专为游戏玩家设计的桌面应用程序，旨在整合多个游戏平台的管理功能，提供统一的游戏入口和个性化体验。

### ✨ 核心特性

- **🎮 多游戏支持**: 支持WoW、FF14、Diablo 4等多个主流游戏
- **🎨 现代化UI**: 采用Material 3设计语言，支持深色主题
- **🔄 响应式布局**: 自适应不同屏幕尺寸，优化桌面体验
- **🔐 用户认证**: 集成本地认证和用户状态管理
- **⚡ 流畅动画**: 使用flutter_animate提供丝滑的交互动画
- **🎯 模块化设计**: 基于Clean Architecture的清晰代码结构

### 🎯 应用场景

- 游戏玩家的统一管理平台
- 游戏工具和资源的聚合入口
- 游戏社区和交流平台
- 个人游戏成就和数据展示

## 🏗️ 技术架构

### 架构模式
- **Clean Architecture**: 分层架构设计，关注点分离
- **MVVM模式**: 使用Riverpod进行状态管理
- **Repository模式**: 数据访问层抽象

### 技术栈
- **前端框架**: Flutter 3.0+
- **状态管理**: Riverpod
- **UI设计**: Material 3 + 自定义主题
- **动画**: flutter_animate
- **桌面端**: window_manager
- **数据格式**: JSON
- **代码生成**: json_annotation

### 项目结构

```
lib/
├── core/                    # 核心配置和工具
│   ├── config/             # 配置文件
│   ├── constants/          # 常量定义
│   │   ├── app_colors.dart      # 应用颜色
│   │   └── app_constants.dart   # 应用常量
│   ├── services/           # 核心服务
│   ├── theme/              # 主题配置
│   │   └── app_theme.dart       # 应用主题
│   └── utils/              # 工具类
├── data/                   # 数据层
│   ├── datasources/        # 数据源
│   └── models/             # 数据模型
│       ├── game_module.dart     # 游戏模块模型
│       ├── navigation_item.dart  # 导航项模型
│       ├── user.dart            # 用户模型
│       └── wow_character.dart   # WoW角色模型
├── domain/                 # 领域层
│   └── entities/           # 领域实体
├── presentation/           # 表现层
│   ├── pages/              # 页面
│   │   └── simple_auth_page.dart # 认证页面
│   ├── providers/          # 状态管理
│   │   ├── auth_provider.dart        # 认证provider
│   │   ├── game_module_provider.dart # 游戏模块provider
│   │   └── navigation_provider.dart  # 导航provider
│   └── widgets/            # UI组件
│       ├── common/         # 通用组件
│       └── layout/         # 布局组件
│           ├── main_layout.dart      # 主布局
│           ├── sidebar.dart          # 侧边栏
│           └── navigation_panel.dart  # 导航面板
├── debug/                  # 调试相关
└── main.dart               # 应用入口
```

## 🚀 快速开始

### 环境要求

- Flutter 3.0 或更高版本
- Dart 3.0 或更高版本
- 支持 Windows/macOS/Linux

### 安装步骤

1. **克隆项目**
```bash
git clone <repository-url>
cd horizon_desktop
```

2. **安装依赖**
```bash
flutter pub get
```

3. **运行项目**
```bash
# 开发模式
flutter run

# 指定平台
flutter run -d windows
flutter run -d macos
flutter run -d linux
```

### 代码生成

本项目使用json_annotation进行JSON序列化，需要运行代码生成命令：

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📁 功能模块

### 1. 认证系统 (Authentication)
- **本地认证**: 基于 biometric 的本地用户认证
- **用户状态**: 在线/离线状态管理
- **会话管理**: 自动登录和记住登录状态

### 2. 游戏模块管理 (Game Modules)
- **模块加载**: 从JSON配置文件动态加载游戏模块
- **状态管理**: 启用/禁用模块状态
- **版本控制**: 游戏版本信息管理

### 3. 用户界面 (UI/UX)
- **侧边栏**: 可折叠的游戏模块导航
- **导航面板**: 功能菜单导航
- **主内容区**: 游戏相关内容展示
- **响应式设计**: 适配不同屏幕尺寸

### 4. 主题系统 (Theming)
- **深色主题**: 专为游戏优化的深色主题
- **颜色系统**: 统一的颜色管理
- **组件样式**: 可复用的组件样式

## 🎨 设计特色

### 视觉设计
- **现代化UI**: 基于Material 3的设计语言
- **渐变效果**: 精美的渐变背景和按钮
- **霓虹效果**: 选中状态的霓虹光晕效果
- **阴影层次**: 精心设计的阴影系统

### 交互设计
- **流畅动画**: 页面切换和组件交互动画
- **悬停效果**: 鼠标悬停时的视觉反馈
- **过渡动画**: 状态切换的平滑过渡

## 🔄 迭代规划

### Phase 1: 基础架构 ✅
- [x] 项目初始化和基础架构搭建
- [x] 认证系统实现
- [x] 侧边栏导航组件
- [x] 主题和样式系统
- [x] 响应式布局

### Phase 2: 核心功能 🚧
- [ ] 游戏模块详情页面
- [ ] 游戏工具集成
- [ ] 用户设置页面
- [ ] 数据持久化
- [ ] 错误处理和日志

### Phase 3: 高级功能 📋
- [ ] 游戏社区集成
- [ ] 语音聊天功能
- [ ] 游戏数据统计
- [ ] 多语言支持
- [ ] 自动更新功能

### Phase 4: 生态扩展 🎯
- [ ] 插件系统
- [ ] 第三方游戏支持
- [ ] 直播集成
- [ ] 云存档同步
- [ ] 移动端适配

## 🛠️ 开发指南

### 代码规范
- 遵循Flutter官方代码规范
- 使用Dart格式化工具: `dart format .`
- 提交前运行代码检查: `flutter analyze`

### Git工作流
- 使用feature分支进行开发
- 提交信息遵循约定式提交:
  ```
  feat: 新功能
  fix: 修复bug
  docs: 文档更新
  style: 代码格式化
  refactor: 重构
  test: 测试
  chore: 构建或辅助工具变动
  ```

### 调试技巧
- 使用Flutter DevTools进行调试
- 利用print语句进行日志输出
- 使用断点调试复杂逻辑

## 📦 依赖管理

### 核心依赖
```yaml
dependencies:
  flutter_riverpod: ^2.4.9      # 状态管理
  flutter_animate: ^4.3.0      # 动画库
  window_manager: ^0.3.7       # 窗口管理
  json_annotation: ^4.8.1      # JSON注解
  flutter_secure_storage: ^8.0  # 安全存储
```

### 开发依赖
```yaml
dev_dependencies:
  build_runner: ^2.4.6         # 代码生成
  json_serializable: ^6.7.1    # JSON序列化
  flutter_lints: ^2.0.3        # 代码检查
```

## 🤝 贡献指南

### 贡献流程
1. Fork 项目
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'feat: Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建 Pull Request

### 代码审查
- 所有代码变更需要经过代码审查
- 确保代码符合项目规范
- 添加必要的测试用例

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙋‍♂️ 贡献者

- **项目负责人**: [@your-username](https://github.com/your-username)
- **UI设计**: [@designer](https://github.com/designer)
- **后端开发**: [@backend-dev](https://github.com/backend-dev)

## 📞 联系方式

- 项目主页: [GitHub Repository](https://github.com/your-repo/horizon_desktop)
- 问题反馈: [Issues](https://github.com/your-repo/horizon_desktop/issues)
- 开发讨论: [Discussions](https://github.com/your-repo/horizon_desktop/discussions)

---

<div align="center">
  <p> Made with ❤️ by Horizon Desktop Team</p>
  <p>为游戏玩家打造的现代化桌面平台</p>
</div>