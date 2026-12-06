# Apple 界面设计默认规范（Global Apple UI Rule）

## 1. 适用范围与触发条件
- 每当新建或重构任意 App（Web App、Electron/Tauri 桌面应用、React Native/Flutter/SwiftUI 移动端应用）、网页、数据看板、交互式 HTML 演示或独立页面组件时，**默认采用 Apple Human Interface Guidelines (HIG)** 视觉与交互风格（macOS / iOS / Apple.com）。
- **先读技能再写 UI**：在编写任何页面布局、CSS 样式或 UI 组件前，必须先读取本插件的 `apple-ui` 技能（`skills/apple-ui/SKILL.md`），并按需复用其 `references/tokens.css` 中的设计令牌。

## 2. 不可妥协的核心基线
- **字体与数字排版**：优先使用系统原生字体栈 `-apple-system, BlinkMacSystemFont, "SF Pro Display", "SF Pro Text", "PingFang SC", sans-serif`；所有数字、指标、金额、时间戳和表格数值必须开启 `font-variant-numeric: tabular-nums`；大标题使用紧凑字距（`-0.025em` ~ `-0.04em`）。
- **中性画布与克制配色**：以中性浅色/深色画布为主（Light `#F5F5F7` / `#FFFFFF`，Dark `#000000` / `#1C1C1E`），单一主强调色（Apple Blue `#0071E3` / `#0A84FF`），完整支持 Light/Dark 双主题与语义色；克制使用重阴影，优先使用 `1px` 极细半透明分隔线与柔和环境光阴影。
- **材质通透感与同心圆角**：导航栏、侧边栏、工具栏与浮层优先采用毛玻璃效果（`backdrop-filter: blur(20px) saturate(180%)` + 极细半透明高光边框）；嵌套容器必须遵循同心圆角原则（`外圆角 = 内圆角 + 内边距`）。
- **图标规范与反模式禁令**：使用统一线宽的极简线性 SVG 图标（类 SF Symbols），**严禁**将 Emoji（如 🚀🔥✨）用作正式界面图标；**严禁**使用廉价 AI 紫蓝渐变背景、霓虹发光边框、厚重黑色投影或无意义的卡片多层嵌套。

## 3. 豁免与让步边界
- 若用户**明确指定**其他视觉风格（如赛博朋克、复古像素、Material Design、新粗野主义等），以用户明确要求为准。
- 若在**已有成熟非 Apple 设计体系的存量项目**中做局部增量修改，优先保持该项目既有 UI 风格一致，除非用户明确要求按 Apple 风格改版。
