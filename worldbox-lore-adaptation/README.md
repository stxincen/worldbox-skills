# worldbox-lore-adaptation

**把小说、漫画、游戏等原作改编成 WorldBox / NML 模组时的作品约束与原作验收链 agent skill。**
**An agent skill with work rules and a canon acceptance chain for WorldBox / NML mods adapted from a novel, comic, game or other source work.**

## 这是什么 / What it is

- 作品红线：玩家改过的名字以玩家为准、原作约束写进代码、模组势力与原版王国的关系、洁净室原创、性能与存档
- 原作证据：区分原典事实 / 人物说法 / 待核实 / 游戏适配数值，待核项不当作已证实依据
- 四步验收链：原作证据 → 游戏规则 → 实际行为 → 世界后果
- 原作风格美术的辨识度、一致性与性能核对
- 交付时按证据类型说明验收链每一步

- Work rules: player-edited names win, canon constraints go into code, the relation between mod factions and vanilla kingdoms, clean-room originality, performance and saves
- Canon evidence: separate canon facts, character claims, unverified items and game-adapted numbers; unverified items are not proof
- Four-step acceptance chain: canon evidence → game rule → actual behavior → world consequences
- Readability, consistency and performance checks for art in the source work's style
- Delivery explains which evidence was used at each step of the chain

## 适合谁 / Who it is for

做原作改编类 WorldBox 模组的作者，希望 AI 助手不要凭印象写设定，也不要把「编译通过」当成「符合原作」。
Authors of WorldBox mods adapted from an existing work, who want the AI assistant not to write lore from memory and not to treat "it compiles" as "it matches the canon".

## 安装 / Installation

把本仓库（或其中的 `worldbox-lore-adaptation/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-lore-adaptation/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-lore-adaptation/` | `%USERPROFILE%\.claude\skills\worldbox-lore-adaptation\` | `~/.claude/skills/worldbox-lore-adaptation/` |
| OpenAI Codex | `.agents/skills/worldbox-lore-adaptation/` | `%USERPROFILE%\.agents\skills\worldbox-lore-adaptation\` | `~/.agents/skills/worldbox-lore-adaptation/` |
| Cursor | `.cursor/skills/worldbox-lore-adaptation/` | `%USERPROFILE%\.cursor\skills\worldbox-lore-adaptation\` | `~/.cursor/skills/worldbox-lore-adaptation/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-lore-adaptation` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-lore-adaptation` explicitly.

## 使用示例 / Example prompts

```text
这次改了突破条件，按原作验收链检查，并写明每一步用了什么证据。
I changed the breakthrough conditions; check them with the canon acceptance chain and state the evidence for each step.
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
