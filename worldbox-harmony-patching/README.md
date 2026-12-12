# worldbox-harmony-patching

**在 WorldBox 0.51 / NML 模组中编写、修改和审查 Harmony 补丁的 agent skill。**
**An agent skill for writing, changing, and reviewing Harmony patches in WorldBox 0.51 / NML mods.**

## 这是什么 / What it is

- 选择 Prefix、Postfix、Transpiler、Finalizer，有重载时写明参数类型
- 逐个补丁类应用补丁，一个失败不影响其余补丁，并在加载日志中记录失败数量
- 补丁回调内隔离异常，出错时保留原版行为，不静默吞掉异常
- 处理高频钩子、读档期间数据未就绪、复用的 UI 对象、被内联的调用点和跨世界不复位的静态状态
- 用日志和新建测试世界证明补丁确实生效

- Choose Prefix, Postfix, Transpiler, or Finalizer, and name argument types when there are overloads
- Apply patch classes one by one so one failure does not stop the rest, and log the failure count
- Isolate exceptions inside patch callbacks, keep vanilla behavior on error, and do not swallow errors silently
- Handle high-frequency hooks, data not yet ready during loading, reused UI objects, inlined call sites, and static state that survives world changes
- Prove with logs and a new test world that the patch really runs

目标方法的真实签名先用 `ilspy-worldbox` 核对；本 skill 不重复反编译步骤。
Check the real signature of the target method with `ilspy-worldbox` first; this skill does not repeat decompilation steps.

## 适合谁 / Who it is for

写过 Harmony 补丁、遇到过补丁没挂上、一个补丁失败导致其它补丁失效、或补丁异常打断原版逻辑的 WorldBox 模组作者。
WorldBox mod authors who write Harmony patches and have seen patches not apply, one failed patch disabling others, or patch exceptions breaking vanilla logic.

## 安装 / Installation

把 `worldbox-harmony-patching/` 文件夹整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy the `worldbox-harmony-patching/` folder into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-harmony-patching/` | `%USERPROFILE%\.claude\skills\worldbox-harmony-patching` | `~/.claude/skills/worldbox-harmony-patching/` |
| OpenAI Codex | `.agents/skills/worldbox-harmony-patching/` | `%USERPROFILE%\.agents\skills\worldbox-harmony-patching` | `~/.agents/skills/worldbox-harmony-patching/` |
| Cursor | `.cursor/skills/worldbox-harmony-patching/` | `%USERPROFILE%\.cursor\skills\worldbox-harmony-patching` | `~/.cursor/skills/worldbox-harmony-patching/` |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。目录可能随工具版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from the skills directory in their docs. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可。
After installing, start a new session and describe your task.

## 使用示例 / Example prompts

```text
给 Actor 的某个方法加一个 Postfix，先核对重载，再按 worldbox-harmony-patching 写补丁。
Add a Postfix to a method on Actor; check the overloads first, then follow worldbox-harmony-patching.

游戏日志里有 Harmony 报错，帮我检查这些补丁。
Player.log shows Harmony errors; check these patches.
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
- `worldbox-localization` — 本地化、Tooltip 与 missing text（新增） / localization, tooltips, and missing text (new)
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
