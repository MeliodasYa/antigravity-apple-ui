---
name: apple-ui
description: >-
  Enforce authentic Apple Human Interface Guidelines (HIG) aesthetics—macOS desktop apps,
  iOS mobile interfaces, or Apple.com editorial pages—whenever creating or redesigning an app,
  web page, dashboard, prototype, or UI component. Use before writing any UI/layout/CSS code.
---

# Apple UI Design System Playbook

本技能用于将页面与应用的视觉质感、层级结构和微交互统一到地道 **Apple Human Interface Guidelines (HIG)** 标准。

## 1. 先选择匹配的 Apple 子范式

根据当前产品形态，从以下 3 种核心范式中择一主导布局（避免混搭失衡）：

1. **macOS 桌面端 / 复杂工具与后台看板**
   - **布局骨架**：半透明毛玻璃侧边栏（`220–260px`）+ 统一顶部工具栏（`44–52px`）+ 主内容工作区 + 可选右侧 Inspector（`260–300px`）。
   - **关键特征**：紧凑清晰的信息密度、分段控制器（Segmented Control）、搜索过滤栏、明确的键盘焦点环（`0 0 0 3px rgba(0,113,227,0.28)`）。
   - **边界**：仅在明确演示“macOS 桌面窗口概念”时绘制红黄绿交通灯；全屏真实 Web 应用不要画假窗口标题栏。
2. **iOS 移动端 / 轻量效率 App**
   - **布局骨架**：大标题导航栏（Large Title `34px`，滚动时收起为 `17px` 毛玻璃吸顶栏）+ Inset Grouped 圆角分组列表（`12–16px` 圆角）+ 底部半透明 Tab Bar。
   - **关键特征**：带顶部 Grabber 拖拽条的底部 Sheet、`≥44px` 触控热区、右向 Disclosure Chevron 箭头与极细分隔线。
3. **Apple.com 官网 / 产品展示与营销落地页**
   - **布局骨架**：极简顶部通透导航（`44–48px`）+ 超大对比度 Hero 标题（`48–72px`）+ 充沛呼吸留白 + Bento Grid 特性卡片（`24–28px` 圆角，`#F5F5F7` / `#1D1D1F`）。
   - **关键特征**：单主 CTA 胶囊按钮（`#0071E3`）配文本箭头次级链接（`了解更多 ›`），靠字号反差与留白制造高级感，而非堆砌背景装饰。

## 2. 复用设计令牌（Design Tokens）

动手写样式前，先读取并复用 [tokens.css](./references/tokens.css)，其中已内置：
- `:root` 浅色与 `@media (prefers-color-scheme: dark)` / `[data-theme="dark"]` 深色双主题系统色板、分层表面与半透明填充；
- SF Pro / PingFang 系统字体栈与字阶、`.tabular-nums` 等宽数字类；
- 毛玻璃材质（`.apple-glass` / `.apple-glass-bar`）、同心圆角、环境光阴影与缓动曲线变量；
- 开箱即用的组件基础类：`.apple-btn-primary`、`.apple-btn-tinted`、`.apple-btn-secondary`、`.apple-segmented`、`.apple-inset-group`、`.apple-card`、`.apple-bento`、`.apple-input`、`.apple-badge`、`.apple-divider`。

## 3. 关键组件结构规范

- **Buttons**：主按钮使用胶囊形或大圆角（`border-radius: 9999px` 或 `10px`），高度与内边距克制；次要操作优先使用 Tinted（淡蓝底蓝字）或 Plain 文本链接，一个视觉区域内只保留一个 Primary CTA。
- **Segmented Control**：外层浅灰填充轨道（`rgba(118,118,128,0.12)`），内层纯白/深灰高光滑块 + 极轻投影，严格满足同心圆角（外 `10px` / 内 `8px` / `padding: 2px`）。
- **Inset Grouped List**：外层组卡片内各项之间使用左侧缩进 `16px` 的 `1px`（或 `0.5px`）半透明分隔线，首尾项无需外框重描边。
- **Search Field & Inputs**：浅灰微填充底色（`--apple-fill-tertiary`），聚焦时切换更亮背景并呈现柔和系统蓝焦点环，不生硬使用黑边框。
- **Data & Charts**：所有数字、百分比、表格列与轴刻度必须使用 `tabular-nums`；图表网格线保持极低透明度（`0.06–0.08`），数据线圆润（`stroke-linecap="round"`），Tooltip 使用毛玻璃浮层。
- **Icons**：使用统一 `1.5px`–`1.75px` 线宽的极简线性 SVG 图标（类 SF Symbols），禁止在按钮、导航、状态徽章中用 Emoji 充当 UI 图标。

## 4. 动效与交互质感

- **物理曲线**：优先使用类弹簧缓动 `cubic-bezier(0.22, 1, 0.36, 1)`，常规微交互控制在 `180–280ms`。
- **按压反馈**：可点击卡片与按钮提供克制的按压微缩（`transform: scale(0.98)`）与悬浮透明度/背景微调，不使用夸张的弹跳或炫光动画。
- **无障碍兼容**：始终在样式末尾尊重 `@media (prefers-reduced-motion: reduce)`，减弱或关闭非必要位移。

## 5. 交付前自检清单

- [ ] 字体是否为系统无衬线栈，所有统计数字/表格/时间是否启用 `tabular-nums`？
- [ ] Light / Dark 两种主题下文字对比度、分隔线与毛玻璃背景是否均清晰自然？
- [ ] 嵌套卡片与控件是否满足同心圆角（`外圆角 = 内圆角 + 内边距`）？
- [ ] 是否清除了所有充当 UI 图标的 Emoji、廉价紫蓝渐变、霓虹发光与厚重黑阴影？
- [ ] 页面主次信息层级是否靠留白、字重和中性灰阶拉开，而非边框堆砌？
