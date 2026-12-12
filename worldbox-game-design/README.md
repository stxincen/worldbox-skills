# worldbox-game-design

**设计与平衡 WorldBox / NML 模组成长体系、战斗数值和势力机制的 agent skill。**
**An agent skill for designing and balancing progression systems, combat numbers and faction mechanics in WorldBox / NML mods.**

## 这是什么 / What it is

- 先读项目规格再改数；没有规格先补规格
- 每条数值标明来源：原作（出处）/ 推演 / 适配
- 数值安全：绝对量与比例分开、收益递减、防整型溢出、时间单位一致、临时单位不进入长期系统
- 势力与世界模拟：写清与原版王国的关系，避免全局扫描
- 校准步骤与检查清单，离线结果标注「离线，不等于实机」

- Read the project spec before changing numbers; write the spec first if it is missing
- Label every value by source: canon (with citation), inference, or game adaptation
- Numeric safety: separate absolute values from ratios, diminishing returns, integer overflow, consistent time units, temporary units kept out of long-term systems
- Factions and world simulation: state the relation to vanilla kingdoms, avoid global scans
- Calibration steps and a checklist; offline results are labeled as offline, not in-game

## 适合谁 / Who it is for

给 WorldBox 模组设计等级、天赋、技能、战斗曲线或势力规则的作者，尤其是遇到过数值爆炸、受伤反而回血、或设定来源说不清的情况。
Authors designing levels, talents, skills, combat curves or faction rules for WorldBox mods, especially after runaway numbers, damage turning into healing, or unclear sources for design values.

## 安装 / Installation

把本仓库（或其中的 `worldbox-game-design/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-game-design/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-game-design/` | `%USERPROFILE%\.claude\skills\worldbox-game-design\` | `~/.claude/skills/worldbox-game-design/` |
| OpenAI Codex | `.agents/skills/worldbox-game-design/` | `%USERPROFILE%\.agents\skills\worldbox-game-design\` | `~/.agents/skills/worldbox-game-design/` |
| Cursor | `.cursor/skills/worldbox-game-design/` | `%USERPROFILE%\.cursor\skills\worldbox-game-design\` | `~/.cursor/skills/worldbox-game-design/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-game-design` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-game-design` explicitly.

## 使用示例 / Example prompts

```text
高阶单位受伤偶尔会回血，帮我检查伤害和生命值有没有溢出，并给出调整方案。
High-tier units sometimes heal when hit; check damage and health for overflow and propose a fix.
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
