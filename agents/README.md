# WorldBox agents — 项目规矩模板与只读审查子代理

**给 Codex、Claude Code 等 AI 编程助手用的通用 `AGENTS.md` 模板，以及两个只读审查子代理。**
**A general `AGENTS.md` template for AI coding assistants such as Codex and Claude Code, plus two read-only review subagents.**

这些文件配合 [worldbox-skills](https://github.com/stxincen/worldbox-skills) 里的 skill 使用。模板和子代理只负责调度和审查，具体做法以各 skill 为准。
These files work with the skills in [worldbox-skills](https://github.com/stxincen/worldbox-skills). The template and subagents route and review work; the skills describe how to do it.

## 文件 / Files

| 文件 / File | 用途 / Purpose |
| :--- | :--- |
| `AGENTS.template.md` | 模组项目根目录的 `AGENTS.md` 模板：项目信息、按任务路由到 skill、基本规则、完成标准 / `AGENTS.md` template for a mod repo: project info, routing tasks to skills, basic rules, definition of done |
| `worldbox-patch-reviewer.md` | 只读审查 Harmony 补丁：目标与重载、补丁类型、异常隔离、高频钩子、读档期间的钩子、是否有生效证据 / read-only Harmony patch review |
| `worldbox-release-checker.md` | 只读发版前检查：版本一致、`mod.json` 字段、压缩包内容与哈希、回退件、版本说明是否夸大 / read-only pre-release check |

## 安装 / Installation

### AGENTS.template.md

1. 把 `AGENTS.template.md` 复制到模组仓库根目录，改名为 `AGENTS.md`。Claude Code 项目也可以复制为 `CLAUDE.md`。
2. 把 `<...>` 换成项目实际情况，删掉用不到的小节。
3. 如果仓库里已经有 `AGENTS.md`，不要直接覆盖；先比较内容，再合并。

1. Copy `AGENTS.template.md` to the mod repository root and rename it to `AGENTS.md`. Claude Code projects can also copy it as `CLAUDE.md`.
2. Replace `<...>` with your project's details and delete sections you do not need.
3. If the repository already has an `AGENTS.md`, do not overwrite it; compare and merge.

### 子代理 / Subagents

子代理的目录和格式会随工具版本变化，以各工具当前文档为准。下面是常见位置：
Subagent folders and formats change between tool versions; follow each tool's current docs. Common locations:

| 工具 / Tool | 项目级 / Project | 用户级 / User |
| :--- | :--- | :--- |
| Claude Code | `.claude/agents/` | `~/.claude/agents/`（Windows: `%USERPROFILE%\.claude\agents`） |
| OpenAI Codex | 以 Codex 当前文档中自定义代理的说明为准 / see the custom agents section of the current Codex docs | 同左 / same |

两个子代理文件使用 Markdown 加 YAML frontmatter（`name`、`description`）。如果目标工具要求其它格式（例如 TOML），按该工具文档转换，正文保持不变。
Both subagent files use Markdown with YAML frontmatter (`name`, `description`). If your tool needs another format (for example TOML), convert it as its docs describe and keep the body unchanged.

## 配合哪些 skill / Which skills they use

| 文件 / File | 主要配合 / Main skills | 也会引用 / Also refers to |
| :--- | :--- | :--- |
| `AGENTS.template.md` | `worldbox-mod-engineering` | 仓库中的其它 WorldBox skill，以及本批新增的 `worldbox-harmony-patching`、`worldbox-localization`、`worldbox-save-compat`、`worldbox-performance`、`worldbox-release-packaging` |
| `worldbox-patch-reviewer.md` | `worldbox-harmony-patching`、`ilspy-worldbox` | `worldbox-save-compat` |
| `worldbox-release-checker.md` | `worldbox-release-packaging`、`worldbox-mod-engineering` | `worldbox-localization`、`worldbox-save-compat`、`worldbox-performance` |

没有安装对应 skill 时，子代理会使用文件里自带的检查清单，并说明缺少哪些 skill。
If the matching skills are not installed, the subagents use the checklist inside the file and say which skills are missing.

## 说明 / Notes

- 模板和子代理不绑定任何具体作品、项目或个人配置，不包含路径、账号或密钥。
- 两个子代理都是只读的：不修改文件、不构建、不部署、不发布。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- The template and subagents are not tied to any specific work, project, or personal setup, and contain no paths, accounts, or keys.
- Both subagents are read-only: they do not edit, build, deploy, or publish.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

MIT © 2026 xincen
