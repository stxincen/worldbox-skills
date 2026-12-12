# worldbox-save-compat

**设计 WorldBox 0.51 / NML 模组附属存档、迁移旧档和排查回档的 agent skill。**
**An agent skill for sidecar saves, save migration, and rollback investigation in WorldBox 0.51 / NML mods.**

## 这是什么 / What it is

- 附属文件的目录定位、保存与读取钩子的选择、新世界清空和读档标志复位
- 临时文件加替换的原子写入，后台写盘与读档前等待
- 带格式版本、分模块的数据结构，保留不认识的数据块，单模块失败不影响其它模块
- 旧档缺字段的迁移、损坏文件的处理
- 地图与附属文件成对备份，回退 Mod 与回退世界分开处理
- 排查崩溃或回档时先保留现场，确认实际加载的包，缺少一半配对数据时不凭时间戳拼档

- Locating the sidecar folder, choosing save and load hooks, clearing data for new worlds, and resetting load flags
- Atomic writes with a temp file and replace, background writes, and waiting before loading
- Versioned, module-based data that keeps unknown blocks and isolates a failed module
- Migrating old saves with missing fields, and handling corrupt files
- Paired backups of the map and sidecar data; rolling back the mod and rolling back the world are separate
- When investigating crashes or rollbacks, keep the scene, identify the package actually loaded, and never join halves by timestamp

存档兼容属于高风险改动，先按 `worldbox-mod-engineering` 的风险分级处理。
Save compatibility is high-risk work; follow the risk levels in `worldbox-mod-engineering` first.

## 适合谁 / Who it is for

模组会保存自己的数据，或遇到过更新后旧档进度丢失、读档后状态错乱的 WorldBox 模组作者。
WorldBox mod authors whose mods store their own data, or who have seen progress lost or state corrupted after an update or reload.

## 安装 / Installation

把 `worldbox-save-compat/` 文件夹整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy the `worldbox-save-compat/` folder into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-save-compat/` | `%USERPROFILE%\.claude\skills\worldbox-save-compat` | `~/.claude/skills/worldbox-save-compat/` |
| OpenAI Codex | `.agents/skills/worldbox-save-compat/` | `%USERPROFILE%\.agents\skills\worldbox-save-compat` | `~/.agents/skills/worldbox-save-compat/` |
| Cursor | `.cursor/skills/worldbox-save-compat/` | `%USERPROFILE%\.cursor\skills\worldbox-save-compat` | `~/.cursor/skills/worldbox-save-compat/` |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。目录可能随工具版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from the skills directory in their docs. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可。
After installing, start a new session and describe your task.

## 使用示例 / Example prompts

```text
我要给模组加一个附属存档文件，按 worldbox-save-compat 设计。
I want to add a sidecar save file to the mod; design it with worldbox-save-compat.

玩家说读档后进度回到了之前，帮我排查，先不要动原档。
A player says progress went back after loading; investigate without touching the original save.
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
- `agent-rules-composer` — 整理 AI 助手的长期规矩 / curate long-term assistant rules
- `worldbox-ai-session-guard` — 防止 AI 会话走偏、按证据判断完成 / keep AI sessions on track and judge completion by evidence
- `worldbox-lore-adaptation` — 原作改编模组的约束与验收 / constraints and acceptance for adapted works
- `worldbox-game-design` — 成长体系与数值平衡 / progression and balance
- `worldbox-test-scenarios` — 可重复的实机测试场景 / repeatable in-game test scenarios
- `worldbox-harmony-patching` — Harmony 补丁写法与生效核对（新增） / Harmony patch writing and verification (new)
- `worldbox-localization` — 本地化、Tooltip 与 missing text（新增） / localization, tooltips, and missing text (new)
- `worldbox-performance` — 性能：避免全局扫描、分帧、对象回收（新增） / performance: avoid global scans, spread work, recycle objects (new)
- `worldbox-release-packaging` — 发布打包与版本说明（新增） / release packaging and release notes (new)

## 说明 / Notes

- 本 skill 根据作者开发 WorldBox 0.51 / NeoModLoader 模组时的经验整理，已去掉具体项目的路径和内容，改成通用版本。
- WorldBox、NeoModLoader 和 Harmony 会更新。涉及 API、目录和文件格式的地方，请以你当前安装的版本为准。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- This skill is generalized from the author's experience developing WorldBox 0.51 / NeoModLoader mods, with project-specific paths and content removed.
- WorldBox, NeoModLoader, and Harmony change over time. For APIs, folders, and file formats, rely on the versions you have installed.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
