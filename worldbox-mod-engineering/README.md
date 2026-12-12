# worldbox-mod-engineering

**WorldBox 0.51 / NeoModLoader 模组开发的工程总控 skill。**
**An agent skill for the engineering workflow of WorldBox 0.51 / NeoModLoader mods.**

## 这是什么 / What it is

`SKILL.md` 告诉 AI 编程助手在开发、修改、发版或排查 WorldBox 模组时按什么顺序做事：

- 先确认**活仓库**、包集合（`mod.json` 的 `GUID`、版本、依赖）和游戏路径，避免改到 Downloads 副本、旧线或助手 scratch 目录
- 按**风险分级**推进：低/中风险直接做候选并验证，存档协议、覆盖日常安装、写玩家存档等高风险先审查并取得授权
- **编译 → 部署 → 清理匹配的 NML `CompiledMods` 缓存 → 归档并记录 SHA256** 的闭环，以及统一版本与独立版本包的处理方式
- **实机验收**与**证据类型**表：区分实机截图/日志、夹具、源码核对、离线预览，没测到的标「不可测」
- 发版前质量门、红旗清单和长期规矩的维护方式

`SKILL.md` tells an AI coding assistant how to approach developing, modifying, releasing or debugging a WorldBox mod:

- Confirm the **live source tree**, the package set (`GUID`, version, dependencies in `mod.json`) and game paths first, so it does not edit Downloads copies, old branches or assistant scratch folders
- Work by **risk level**: low/medium-risk work proceeds as candidates with verification; high-risk work (save protocol, overwriting the daily install, writing player saves) is reviewed and authorized first
- The **build → deploy → clear matching NML `CompiledMods` cache → archive with SHA256** loop, including unified-version vs. independently versioned packages
- **In-game acceptance** and an **evidence-type** table separating screenshots/logs, fixtures, source review and offline previews; untested branches are marked "not testable"
- A pre-release quality gate, a red-flag list, and how to maintain long-term project rules

## 适合谁 / Who it is for

用 Claude Code、Codex、Cursor、Antigravity 等 AI 助手开发 WorldBox 0.51 / NML 模组的作者，尤其是遇到过「改错目录」「部署后还是旧版本」「编译通过就说完成」这类问题的人。
Mod authors who use AI coding assistants (Claude Code, Codex, Cursor, Antigravity, ...) for WorldBox 0.51 / NML mods, especially if they have hit problems like editing the wrong folder, old builds still loading after deployment, or "it compiles, so it's done".

## 安装 / Installation

把本仓库（或其中的 `worldbox-mod-engineering/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-mod-engineering/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-mod-engineering/` | `%USERPROFILE%\.claude\skills\worldbox-mod-engineering\` | `~/.claude/skills/worldbox-mod-engineering/` |
| OpenAI Codex | `.agents/skills/worldbox-mod-engineering/` | `%USERPROFILE%\.agents\skills\worldbox-mod-engineering\` | `~/.agents/skills/worldbox-mod-engineering/` |
| Cursor | `.cursor/skills/worldbox-mod-engineering/` | `%USERPROFILE%\.cursor\skills\worldbox-mod-engineering\` | `~/.cursor/skills/worldbox-mod-engineering/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-mod-engineering` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-mod-engineering` explicitly.

## 使用示例 / Example prompts

```text
给这个 WorldBox 模组加一个新的人物面板按钮，按 worldbox-mod-engineering 的流程先确认活仓库再动手。
Add a new button to the unit window of this WorldBox mod; follow worldbox-mod-engineering and confirm the live repo first.

部署后游戏里还是旧版本，帮我排查。
After deploying, the game still runs the old version. Help me investigate.

准备发版，按发版前质量门逐项检查。
Preparing a release; check each item in the pre-release quality gate.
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
