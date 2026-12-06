# Apple UI Design System (`antigravity-apple-ui`)

<p align="center">
  <a href="https://github.com/MeliodasYa/antigravity-apple-ui/releases/latest">
    <img src="https://img.shields.io/github/v/release/MeliodasYa/antigravity-apple-ui?label=Release&color=2563eb" alt="Latest Release" />
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/github/license/MeliodasYa/antigravity-apple-ui?label=License" alt="License" />
  </a>
</p>

一个适用于 **Google Antigravity** 的全局界面风格插件：当你在对话中让 AI 生成 App、网页、数据看板或交互原型时，默认采用 **Apple Human Interface Guidelines (HIG)** 设计语言（macOS / iOS / Apple.com）。

## 核心特性

- **默认触发、自动生效**：通过插件内 `rules/AGENTS.md` 自动注入全局规范，无需每次手动提示“做成苹果风”。
- **三大 Apple 子范式**：按需加载 `skills/apple-ui/SKILL.md`，自动匹配 **macOS 桌面端**、**iOS 移动端** 或 **Apple.com 官网展示页** 布局骨架。
- **开箱即用双主题令牌**：内置 `references/tokens.css`，完整提供 Light/Dark 双主题变量、系统字体栈、`tabular-nums` 等宽数字、毛玻璃材质、同心圆角、类弹簧曲线及常用组件类。
- **克制且清晰的让步边界**：当你明确要求赛博朋克、Material Design 等其他风格，或在已有非 Apple 设计体系的存量项目中做局部修改时，规则会自动让步。

## 目录结构

```text
apple-ui/
├── plugin.json                        # 插件清单
├── assets/logo.svg                    # 插件图标
├── rules/AGENTS.md                    # 常驻全局规则：默认触发 Apple UI 规范与让步边界
├── skills/apple-ui/
│   ├── SKILL.md                       # 详细设计指南（布局子范式、组件结构、动效与自检）
│   └── references/tokens.css          # Light/Dark 双主题 CSS 设计令牌与基础组件类
├── install.ps1                        # Windows 自动安装脚本（自动适配用户插件目录）
├── 一键安装.bat                        # Windows 双击一键安装入口
├── install.sh                         # macOS / Linux 自动安装脚本
├── LICENSE                            # MIT License
└── README.md
```

## 安装方法

### 方式一：下载 Release 一键安装（推荐，无需 Git）

1. 前往 [**Releases 页面**](https://github.com/MeliodasYa/antigravity-apple-ui/releases/latest) 下载 `antigravity-apple-ui-v*.zip` 并解压到任意临时文件夹。
2. **Windows**：双击运行 **`一键安装.bat`**（或在 PowerShell 执行 `./install.ps1`），自动安装到当前用户的 `~/.gemini/config/plugins/apple-ui`。
3. **macOS / Linux**：在解压目录执行 `bash install.sh`。

### 方式二：通过 Git 克隆安装

**Windows (PowerShell)**：
```powershell
git clone https://github.com/MeliodasYa/antigravity-apple-ui.git "$env:USERPROFILE\.gemini\config\plugins\apple-ui"
```

**macOS / Linux**：
```bash
git clone https://github.com/MeliodasYa/antigravity-apple-ui.git ~/.gemini/config/plugins/apple-ui
```

## 管理与开关

可在 Antigravity 的 Customizations（插件管理）页面中随时一键开启或关闭 `apple-ui`，关闭后全局规范与配套技能会同步停用。

## 开源协议

本项目基于 [MIT License](./LICENSE) 开源。
