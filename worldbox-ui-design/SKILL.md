---
name: worldbox-ui-design
description: >-
  Use when auditing, building, or refining WorldBox 0.51 UGUI for a
  NeoModLoader mod: unit/kingdom windows, side docks, HUD quick bars, tooltips,
  banners, popups, and draggable floating windows. Covers missing glyphs
  (tofu / "+"), NML tooltip localization, window layering and mutual exclusion,
  zero-GC refresh, drag bounds, and Esc handling.
  适用于审查、制作或精修 WorldBox 0.51 / NML 模组的 UGUI 界面：人物窗、侧栏、HUD 快捷栏、Tooltip、横幅、弹窗与悬浮窗。
---
# WorldBox UI Design — UGUI 排版与交互规范

目标：不重叠、不缺字、不挡住已有常用入口、空闲时零 GC、关闭和拖拽行为可预期。改动后必须在实机中按真实分辨率截图检查。

## 核心规范与避坑清单

1. **字体安全（零豆腐块 / 零 `+` 缺字）**：
   - WorldBox 的中文像素字体只完整覆盖 GB2312 范围内的常见字符和少量符号（如 `■□▲▼◆★○→≥≤×·…`）。按钮、标牌正文里不要使用彩色 Emoji 或不在字体里的符号。
   - 自定义文本在显示前统一经过一个清洗函数，把字体不支持的字符替换为安全字符或去掉。新增符号前在实机里确认能显示。
2. **Tooltip 本地化登记**：
   - 给原版 `TipButton` 设置提示时，不要直接塞入原始中文（或其它）字符串；通过 NML 的本地化接口（如 `NeoModLoader.General.LM.AddToCurrentLocale(key, text)`，以当前 NML 版本反编译结果为准）注册固定 Key，并正确设置提示类型。
   - 否则 `Player.log` 可能反复出现 `missing text`，提示也可能显示成 Key 本身。
3. **弹窗层级、互斥与边界保护**：
   - 打开全屏或主弹窗（如 `ScrollWindow.isWindowActive()`）时，地图标牌、HUD 快捷栏、`OnGUI` 标题/横幅等覆盖层应自动隐藏避让。
   - 重建 `ScrollRect` 内容时，先恢复默认布局和样式，再 `ForceRebuildLayoutImmediate`；首次打开或切换显示对象时，把滚动位置重置到顶部（如 `verticalNormalizedPosition = 1f`）。
   - 销毁旧子节点前，先 `go.SetActive(false); go.transform.SetParent(null, false);`，避免同一帧内 `LayoutGroup` 把待销毁节点算进布局而抖动。
4. **高频 UI 零 GC 刷新**：`LateUpdate` 或定时刷新的组件计算一个脏签名（如 `long` 哈希），数值未变时直接返回，不做字符串拼接，也不重复给 `Text.text` 赋值。
5. **拖拽窗口防越界与 Esc 关闭**：
   - 拖拽钳制要区分中心锚点 `(0.5, 0.5)` 与边角锚点 `(1, 1)`，按锚点换算边界，避免窗口被拖出屏幕。
   - 自定义悬浮窗统一支持 `Esc` 关闭，且不要吞掉游戏本身的 `Esc` 行为。
6. **不遮挡已有入口**：横幅、演出幕布、播报不要盖住该 Mod 或原版已有的快捷栏和常用按钮。
7. **布局随分辨率变化**：在用户常用的分辨率和 UI 缩放下检查；侧栏、堆叠行等按屏幕尺寸计算位置，避免小窗口下重叠或溢出。

## 审查步骤

1. 列出本次涉及的界面、入口和会出现的状态（空数据、长文本、多人、切换对象）。
2. 对照上面的清单逐条检查源码。
3. 部署后用新建测试世界，在实机中打开每个界面并截图：默认状态、长文本、切换对象后、打开主弹窗时、拖到边缘时、按 `Esc` 后。
4. 读 `Player.log`，检查 `missing text`、`NullReference`、`Exception`。
5. 报告中区分实机截图和源码检查；没打开看过的界面标「不可测」。
