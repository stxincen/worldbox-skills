# worldbox-test-scenarios

**为 WorldBox / NML 模组布置可重复实机测试场景、部署后清理缓存并用 Player.log 验收的 agent skill。**
**An agent skill for setting up repeatable in-game test scenarios for WorldBox / NML mods, clearing caches after deployment, and checking Player.log.**

## 这是什么 / What it is

- 路径当场发现，不用旧脚本或别的机器上的路径
- 部署前置：关游戏、构建失败即停、只同步本包、只清匹配缓存
- 优先走模组已有的确定性测试入口，记录场景定义以便复现，使用新建测试世界
- 日志验收：版本一致、无异常、无 `missing text`、无贴图缺失
- 环境边界：只在装有 WorldBox 的 Windows 桌面上实机操作

- Discover paths on the current machine instead of reusing old scripts or another machine's paths
- Before deployment: close the game, stop on build failure, sync only this mod's packages, clear only matching caches
- Prefer the mod's existing deterministic test entries, record scenario definitions for reproduction, use a new test world
- Log checks: matching versions, no exceptions, no `missing text`, no missing textures
- Environment limits: in-game work only on a Windows desktop where WorldBox is installed

## 适合谁 / Who it is for

希望 AI 助手每次用同样的场景验证 WorldBox 模组改动，并能从日志判断是否真的加载了新版本的作者。
Authors who want an AI assistant to verify WorldBox mod changes with the same scenarios each time, and to tell from the log whether the new version really loaded.

## 安装 / Installation

把本仓库（或其中的 `worldbox-test-scenarios/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-test-scenarios/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-test-scenarios/` | `%USERPROFILE%\.claude\skills\worldbox-test-scenarios\` | `~/.claude/skills/worldbox-test-scenarios/` |
| OpenAI Codex | `.agents/skills/worldbox-test-scenarios/` | `%USERPROFILE%\.agents\skills\worldbox-test-scenarios\` | `~/.agents/skills/worldbox-test-scenarios/` |
| Cursor | `.cursor/skills/worldbox-test-scenarios/` | `%USERPROFILE%\.cursor\skills\worldbox-test-scenarios\` | `~/.cursor/skills/worldbox-test-scenarios/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-test-scenarios` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-test-scenarios` explicitly.

## 使用示例 / Example prompts

```text
部署新版本后，用模组自带的测试入口复现上次的战斗场景，截图并检查日志。
After deploying the new build, reproduce the previous battle scenario with the mod's test entry, take screenshots and check the log.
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
