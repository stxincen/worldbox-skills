# worldbox-ui-design

**WorldBox 0.51 UGUI 界面（人物窗、侧栏、HUD、Tooltip、弹窗、悬浮窗）排版与交互规范 agent skill。**
**An agent skill with layout and interaction rules for WorldBox 0.51 UGUI (unit windows, side docks, HUD, tooltips, popups, floating windows).**

## 这是什么 / What it is

- 字体安全：避免中文像素字体缺字（豆腐块 / `+`），不使用字体不支持的符号和彩色 Emoji
- Tooltip 通过 NML 本地化接口登记，避免 `Player.log` 刷 `missing text`
- 弹窗层级与互斥、`ScrollRect` 重建顺序、销毁子节点前先脱离父节点避免布局抖动
- 高频刷新用脏签名，空闲时零 GC
- 拖拽窗口按锚点钳制防越界，悬浮窗支持 `Esc` 关闭
- 不遮挡已有快捷栏和常用入口；附实机审查步骤

- Font safety: avoid missing glyphs (tofu / `+`) in the Chinese pixel font; no unsupported symbols or color emoji
- Register tooltips through the NML localization API to avoid `missing text` spam in `Player.log`
- Popup layering and mutual exclusion, `ScrollRect` rebuild order, detaching children before destroying them to avoid layout jitter
- Dirty signatures for frequent refreshes, zero GC while idle
- Clamp draggable windows according to their anchors; floating windows close with `Esc`
- Don't cover existing quick bars and common entry points; includes an in-game review procedure

## 适合谁 / Who it is for

给 WorldBox 模组做或修改游戏内界面的作者，尤其是遇到界面重叠、缺字、提示不显示、界面刷新卡顿的人。
Authors building or modifying in-game UI for WorldBox mods, especially when facing overlapping panels, missing glyphs, tooltips not showing, or UI refresh stutter.

## 安装 / Installation

把本仓库（或其中的 `worldbox-ui-design/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-ui-design/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-ui-design/` | `%USERPROFILE%\.claude\skills\worldbox-ui-design\` | `~/.claude/skills/worldbox-ui-design/` |
| OpenAI Codex | `.agents/skills/worldbox-ui-design/` | `%USERPROFILE%\.agents\skills\worldbox-ui-design\` | `~/.agents/skills/worldbox-ui-design/` |
| Cursor | `.cursor/skills/worldbox-ui-design/` | `%USERPROFILE%\.cursor\skills\worldbox-ui-design\` | `~/.cursor/skills/worldbox-ui-design/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-ui-design` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-ui-design` explicitly.

## 使用示例 / Example prompts

```text
人物窗口里的自定义属性条和原版内容重叠了，按 UI 规范检查并修复。
The custom stat bars in the unit window overlap vanilla content; review and fix it using the UI rules.

我的按钮提示显示成了 missing text，怎么处理？
My button tooltip shows as missing text. How should I fix it?
```

## 文件 / Files

- `SKILL.md` — skill 正文 / the skill itself
- `README.md` — 本说明 / this file
- `LICENSE` — MIT

## 配套 skill / Companion skills

同一作者整理的其它 WorldBox 通用 skill（各自独立，可单独使用）：
Other general WorldBox skills by the same author (each works on its own):

- `worldbox-mod-engineering` — 工程总控：活仓库确认、风险分级、编译部署清缓存、实机验收证据 / overall workflow
- `worldbox-autotest` — Windows 上启动、控制、截图、读日志 / launch, control, screenshot, read logs on Windows
- `ilspy-worldbox` — 反编译核对真实 API 再写 Harmony 补丁 / verify real APIs before Harmony patches
- `worldbox-pixel-art` — 像素素材与 2D 特效的制作和图审 / pixel art and 2D VFX review rules
- `worldbox-ui-design` — UGUI 界面排版规范 / UGUI layout rules
- `worldbox-property-testing` — CsCheck 属性测试 / CsCheck property-based tests

## 说明 / Notes

- 这些 skill 是作者在开发 WorldBox 0.51 / NeoModLoader 模组时整理的工程经验，已去掉具体项目的路径和内容，改成通用版本。
- WorldBox 和 NeoModLoader 会更新。涉及 API、目录和 `mod.json` 字段的地方，请以你当前安装的版本为准；`ilspy-worldbox` 的做法就是为此准备的。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- This skill collects engineering practices from developing WorldBox 0.51 / NeoModLoader mods, generalized by removing project-specific paths and content.
- WorldBox and NeoModLoader change over time. For APIs, directories and `mod.json` fields, rely on the version you have installed.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
