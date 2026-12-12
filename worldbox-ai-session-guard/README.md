# worldbox-ai-session-guard

**用 Google Antigravity 等 AI 编程助手开发或审查 WorldBox / NML 模组时，防止走错仓库、混用项目、越权复用参考包、以编译通过冒充完成的 agent skill。**
**An agent skill that keeps AI coding sessions (e.g. Google Antigravity) on track when developing or reviewing WorldBox / NML mods: wrong source tree, mixed projects, unauthorized reuse of reference mods, and calling a build "done".**

## 这是什么 / What it is

- 先做的四件事：认工作区和活仓库、认当前是哪个项目、认参考包的授权边界、认 skill 和脚本的真正来源
- 完成情况只能按证据类型写：编译通过、已部署、玩家能用、自动化测试、移动端适配、性能达标各自需要什么证据
- 会话节奏：先策划时只交方案、按条修问题、不附赠内容、用户自己操作时不抢着启动、跨作品用语先确认
- 红旗表：列出助手常见的错误解释和应当采取的做法

- Four checks first: the workspace and live source tree, which project this is, the license boundary of reference mods, and where skills and scripts really come from
- Completion may only be reported by evidence type: what proves a build, a deployment, player usability, automated tests, mobile support and performance
- Session pacing: planning-only requests, fixing listed issues, no unrequested extras, not taking over when the user operates the game, confirming mixed-franchise terms
- A red-flag table of common assistant rationalizations and the correct response

## 适合谁 / Who it is for

用 AI 编程助手开发 WorldBox 模组、或审查助手产出的人，尤其是遇到过助手在下载目录里开写、把几个项目混在一起、或编译通过就说做完的情况。
People who build WorldBox mods with an AI coding assistant, or review its output, especially after seeing it edit inside a Downloads folder, mix projects, or declare success because the build passed.

## 安装 / Installation

把本仓库（或其中的 `worldbox-ai-session-guard/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-ai-session-guard/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-ai-session-guard/` | `%USERPROFILE%\.claude\skills\worldbox-ai-session-guard\` | `~/.claude/skills/worldbox-ai-session-guard/` |
| OpenAI Codex | `.agents/skills/worldbox-ai-session-guard/` | `%USERPROFILE%\.agents\skills\worldbox-ai-session-guard\` | `~/.agents/skills/worldbox-ai-session-guard/` |
| Cursor | `.cursor/skills/worldbox-ai-session-guard/` | `%USERPROFILE%\.cursor\skills\worldbox-ai-session-guard\` | `~/.cursor/skills/worldbox-ai-session-guard/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-ai-session-guard` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-ai-session-guard` explicitly.

## 使用示例 / Example prompts

```text
检查一下这次会话有没有在 Downloads 里改代码，以及它说的「已完成」有哪些证据。
Check whether this session edited code inside Downloads, and what evidence backs its claim that the work is done.
```

## 文件 / Files

- `SKILL.md` — skill 正文 / the skill itself
- `README.md` — 本说明 / this file
- `LICENSE` — MIT

## 配套 skill / Companion skills

同一作者整理的其它 WorldBox 通用 skill（各自独立，可单独使用）：
Other general skills by the same author (each works on its own):

- `worldbox-mod-engineering` — 工程总控：活仓库确认、风险分级、编译部署清缓存、实机验收证据 / overall workflow
- `worldbox-autotest` — Windows 上启动、控制、截图、读日志 / launch, control, screenshot, read logs on Windows
- `ilspy-worldbox` — 反编译核对真实 API 再写 Harmony 补丁 / verify real APIs before Harmony patches
- `worldbox-pixel-art` — 像素素材与 2D 特效的制作和图审 / pixel art and 2D VFX review rules
- `worldbox-ui-design` — UGUI 界面排版规范 / UGUI layout rules
- `worldbox-property-testing` — CsCheck 属性测试 / CsCheck property-based tests
- `worldbox-ai-session-guard` — AI 编程会话中的走偏防护与完成证据 / catching drift in AI coding sessions
- `worldbox-lore-adaptation` — 原作改编模组的作品约束与四步验收链 / canon adaptation rules and a four-step acceptance chain
- `worldbox-game-design` — 成长体系与数值设计、校准 / progression and balance design
- `worldbox-test-scenarios` — 可重复实机测试场景与日志验收 / repeatable in-game test scenarios
- `agent-rules-composer` — 长期规矩的整理与放置（通用 agent 流程）/ maintaining long-term agent rules

## 说明 / Notes

- 这个 skill 是作者在用 AI 助手开发 WorldBox 0.51 / NeoModLoader 模组时整理的经验，已去掉具体项目的路径和内容，改成通用版本。
- WorldBox 和 NeoModLoader 会更新。涉及 API、目录和 `mod.json` 字段的地方，请以你当前安装的版本为准。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- This skill collects practices from developing WorldBox 0.51 / NeoModLoader mods with AI assistants, generalized by removing project-specific paths and content.
- WorldBox and NeoModLoader change over time. For APIs, directories and `mod.json` fields, rely on the version you have installed.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
