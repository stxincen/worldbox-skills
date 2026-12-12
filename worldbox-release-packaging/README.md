# worldbox-release-packaging

**把 WorldBox 0.51 / NML 模组打成可核对的发布包并编写版本说明的 agent skill。**
**An agent skill for building verifiable release archives of WorldBox 0.51 / NML mods and writing release notes.**

## 这是什么 / What it is

- 打包前核对各包版本、入口代码中的版本常量、`author` 和 `description`，排除构建产物和测试文件
- 生成逐文件 SHA256 清单，保持解压后的目录结构，不覆盖同名但内容不同的旧包
- 打包后校验压缩包内容与版本，记录压缩包 SHA256
- 保留当前版、前两版和回退件
- 安装说明、更新说明、已知问题、测试清单和反馈模板的写法，区分离线检查和实机验证

- Before packaging, check package versions, version constants in entry code, `author`, and `description`, and exclude build output and tests
- Create a per-file SHA256 manifest, keep the folder layout after extraction, and never overwrite a different archive with the same name
- Verify archive contents and versions afterwards, and record the archive SHA256
- Keep the current release, the previous two, and rollback copies
- How to write install notes, change notes, known issues, a test checklist, and a feedback template, separating offline checks from in-game verification

确认活仓库、编译、部署、清理缓存和发版前质量门见 `worldbox-mod-engineering`。示例 PowerShell 脚本没有经过完整测试。
Confirming the live repo, building, deploying, clearing caches, and the pre-release gate are covered by `worldbox-mod-engineering`. The example PowerShell script has not been fully tested.

## 适合谁 / Who it is for

要把模组分发给玩家或委托方，并希望发布包可核对、说明不夸大的 WorldBox 模组作者。
WorldBox mod authors who distribute mods to players or clients and want verifiable archives and release notes that do not overclaim.

## 安装 / Installation

把 `worldbox-release-packaging/` 文件夹整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy the `worldbox-release-packaging/` folder into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-release-packaging/` | `%USERPROFILE%\.claude\skills\worldbox-release-packaging` | `~/.claude/skills/worldbox-release-packaging/` |
| OpenAI Codex | `.agents/skills/worldbox-release-packaging/` | `%USERPROFILE%\.agents\skills\worldbox-release-packaging` | `~/.agents/skills/worldbox-release-packaging/` |
| Cursor | `.cursor/skills/worldbox-release-packaging/` | `%USERPROFILE%\.cursor\skills\worldbox-release-packaging` | `~/.cursor/skills/worldbox-release-packaging/` |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。目录可能随工具版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from the skills directory in their docs. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可。
After installing, start a new session and describe your task.

## 使用示例 / Example prompts

```text
准备发布 1.2.0，按 worldbox-release-packaging 打包并写更新说明。
Preparing release 1.2.0; package it and write change notes with worldbox-release-packaging.

检查这个压缩包里的版本和文件是否和源码一致。
Check whether the versions and files in this archive match the source.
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
- `worldbox-save-compat` — 存档兼容与回档排查（新增） / save compatibility and rollback investigation (new)
- `worldbox-performance` — 性能：避免全局扫描、分帧、对象回收（新增） / performance: avoid global scans, spread work, recycle objects (new)

## 说明 / Notes

- 本 skill 根据作者开发 WorldBox 0.51 / NeoModLoader 模组时的经验整理，已去掉具体项目的路径和内容，改成通用版本。
- WorldBox、NeoModLoader 和 Harmony 会更新。涉及 API、目录和文件格式的地方，请以你当前安装的版本为准。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- This skill is generalized from the author's experience developing WorldBox 0.51 / NeoModLoader mods, with project-specific paths and content removed.
- WorldBox, NeoModLoader, and Harmony change over time. For APIs, folders, and file formats, rely on the versions you have installed.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
