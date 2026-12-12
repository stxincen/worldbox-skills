# agent-rules-composer

**整理、放置并维护 AI 助手长期规矩（AGENTS.md、CLAUDE.md、skill）的通用 agent skill。**
**A general agent skill for curating, placing and maintaining long-term assistant rules in AGENTS.md, CLAUDE.md and skills.**

## 这是什么 / What it is

- 判断一条偏好是否值得写成长期规矩：只保留跨会话仍有效的内容
- 分层放置：专用 skill、项目 `AGENTS.md` / `CLAUDE.md`、工具全局说明、记忆功能
- 确认哪份规矩文件才是权威位置，同一条规则只写一处
- 写法：条目化、高信噪比，不写事故经过
- 防冲突自检：新增前去重，并与已有规则逐条对照
- 先出建议稿，未经用户确认不改共享规矩文件

- Decide whether a preference deserves to become a long-term rule: keep only what stays valid across sessions
- Place rules by layer: dedicated skills, project `AGENTS.md` / `CLAUDE.md`, tool-wide instructions, memory features
- Identify the authoritative rules file; write each rule in one place only
- Wording: itemized, high signal-to-noise, without retelling the incident
- Conflict check: deduplicate and compare a new rule against every existing rule
- Draft first; do not edit shared rule files until the user confirms

## 适合谁 / Who it is for

经常纠正 AI 助手、希望把反复出现的偏好沉淀成项目规矩，又不想让规矩文件越写越长、互相矛盾的人。不依赖任何特定项目或工具。
People who often correct an AI assistant and want recurring preferences captured as project rules without the rules file growing long or contradictory. Not tied to any specific project or tool.

## 安装 / Installation

把本仓库（或其中的 `agent-rules-composer/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `agent-rules-composer/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/agent-rules-composer/` | `%USERPROFILE%\.claude\skills\agent-rules-composer\` | `~/.claude/skills/agent-rules-composer/` |
| OpenAI Codex | `.agents/skills/agent-rules-composer/` | `%USERPROFILE%\.agents\skills\agent-rules-composer\` | `~/.agents/skills/agent-rules-composer/` |
| Cursor | `.cursor/skills/agent-rules-composer/` | `%USERPROFILE%\.cursor\skills\agent-rules-composer\` | `~/.cursor/skills/agent-rules-composer/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/agent-rules-composer` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/agent-rules-composer` explicitly.

## 使用示例 / Example prompts

```text
我又一次发现你改错了目录，把「先确认活仓库」写成长期规矩，先给我建议稿，别直接改文件。
You edited the wrong folder again. Turn "confirm the live source tree first" into a long-term rule; show me a draft and don't edit files yet.
```

## 文件 / Files

- `SKILL.md` — skill 正文 / the skill itself
- `README.md` — 本说明 / this file
- `LICENSE` — MIT

## 配套 skill / Companion skills

同一作者整理的其它 skill（各自独立，可单独使用），例如本仓库中的 WorldBox 系列 skill `worldbox-mod-engineering`。
Other skills by the same author (each works on its own), such as the WorldBox skill `worldbox-mod-engineering` in this repository.

## 说明 / Notes

- 这个 skill 整理的是维护 AI 助手长期规矩的通用做法，已去掉具体项目的路径和内容。
- 各工具的规则文件位置和名称会随版本变化，以该工具当前文档为准。
- This skill describes a general way to maintain long-term assistant rules, with project-specific paths and content removed.
- Rule file locations and names differ between tools and versions; check the current docs of your tool.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
