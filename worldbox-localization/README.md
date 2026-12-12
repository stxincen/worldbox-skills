# worldbox-localization

**为 WorldBox 0.51 / NML 模组处理本地化文件、Tooltip 登记和 missing text 的 agent skill。**
**An agent skill for locale files, tooltip registration, and missing text in WorldBox 0.51 / NML mods.**

## 这是什么 / What it is

- 本地化文件的目录、按语言代码命名的 JSON，以及代码登记两种方式
- 特质、建筑、按钮、窗口、标签页常见的名称与描述 Key 后缀
- `TipButton` 提示要使用已登记的 Key，动态生成的 Key 也要有登记来源
- 代码登记只写入当前语言的限制，以及切换语言后的检查
- 排查 `Player.log` 中 `missing text` 的步骤，以及复用其它 Mod 时清理旧文案

- Locale files in the locales folder named by language code, and registration from code
- Common name and description key suffixes for traits, buildings, buttons, windows, and tabs
- `TipButton` tooltips must use registered keys, and dynamically created keys need a registration source
- The limit that code registration writes only the current language, and checking after switching language
- Steps to trace `missing text` in `Player.log`, and removing leftover text when reusing another mod

字体缺字和界面排版见 `worldbox-ui-design`。
Missing glyphs and UI layout are covered by `worldbox-ui-design`.

## 适合谁 / Who it is for

模组里出现 Key 原文、空白提示，或 `Player.log` 反复出现 `missing text` 的 WorldBox 模组作者。
WorldBox mod authors whose mods show raw keys or empty tooltips, or whose `Player.log` keeps reporting `missing text`.

## 安装 / Installation

把 `worldbox-localization/` 文件夹整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy the `worldbox-localization/` folder into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-localization/` | `%USERPROFILE%\.claude\skills\worldbox-localization` | `~/.claude/skills/worldbox-localization/` |
| OpenAI Codex | `.agents/skills/worldbox-localization/` | `%USERPROFILE%\.agents\skills\worldbox-localization` | `~/.agents/skills/worldbox-localization/` |
| Cursor | `.cursor/skills/worldbox-localization/` | `%USERPROFILE%\.cursor\skills\worldbox-localization` | `~/.cursor/skills/worldbox-localization/` |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。目录可能随工具版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from the skills directory in their docs. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可。
After installing, start a new session and describe your task.

## 使用示例 / Example prompts

```text
新加的特质提示显示成 trait_xxx，帮我查原因。
The tooltip of a new trait shows trait_xxx; find out why.

Player.log 里一直刷 missing text，按 worldbox-localization 排查。
Player.log keeps repeating missing text; investigate with worldbox-localization.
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
- `worldbox-save-compat` — 存档兼容与回档排查（新增） / save compatibility and rollback investigation (new)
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
