# worldbox-property-testing

**用 CsCheck 为 WorldBox / NML 模组中难复现的逻辑写随机属性测试的 agent skill。**
**An agent skill for writing CsCheck property-based tests for hard-to-reproduce logic in WorldBox / NML mods.**

## 这是什么 / What it is

- 什么时候值得用属性测试：数值溢出与钳制、成长/概率曲线、UI 布局数学、存读档状态机
- 在发布目录之外搭建独立测试工程的步骤，以及如何链接 Mod 中不依赖 Unity 的纯逻辑源文件
- 两个可运行的示例：钳制后不应溢出为负、布局钳制始终在屏幕内
- 失败后利用 CsCheck 的收缩结果，把最小输入固化为回归用例
- 版本提示：CsCheck 5.x 需要 .NET 10+，.NET 8 可用 4.x

- When property tests are worth it: numeric overflow and clamping, growth/probability curves, UI layout math, save/load state machines
- How to set up a separate test project outside the release folders, and how to link pure-logic mod sources that don't depend on Unity
- Two runnable examples: clamped values must not overflow to negative; layout clamping stays on screen
- Using CsCheck shrinking to turn the minimal failing input into a regression case
- Version note: CsCheck 5.x needs .NET 10+; use 4.x on .NET 8

## 适合谁 / Who it is for

模组里有复杂数值或状态逻辑、手工测试很难覆盖边界的 WorldBox / NML 模组作者。需要 .NET SDK。
WorldBox / NML mod authors whose mods contain complex numeric or state logic where manual tests rarely hit the edges. Requires the .NET SDK.

## 安装 / Installation

把本仓库（或其中的 `worldbox-property-testing/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-property-testing/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-property-testing/` | `%USERPROFILE%\.claude\skills\worldbox-property-testing\` | `~/.claude/skills/worldbox-property-testing/` |
| OpenAI Codex | `.agents/skills/worldbox-property-testing/` | `%USERPROFILE%\.agents\skills\worldbox-property-testing\` | `~/.agents/skills/worldbox-property-testing/` |
| Cursor | `.cursor/skills/worldbox-property-testing/` | `%USERPROFILE%\.cursor\skills\worldbox-property-testing\` | `~/.cursor/skills/worldbox-property-testing/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-property-testing` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-property-testing` explicitly.

## 使用示例 / Example prompts

```text
高伤害偶尔会变成回血，帮我用 CsCheck 写属性测试找出边界。
High damage occasionally turns into healing; write a CsCheck property test to find the edge case.

存档和附属数据偶尔对不上，用随机操作序列测试保存/读取状态机。
Save files and sidecar data occasionally disagree; test the save/load state machine with random operation sequences.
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
