# WorldBox Agent Skills

一组面向 **WorldBox 0.51 / NeoModLoader** 模组开发的通用 agent skill（`SKILL.md`）。它们告诉 Claude Code、Codex、Cursor，以及其它能加载该格式的助手：改模组时先确认什么、按什么顺序做、怎样核对结果。本仓库不是游戏，也不是模组加载器。

General agent skills (`SKILL.md`) for **WorldBox 0.51 / NeoModLoader** mod development. They tell Claude Code, Codex, Cursor, and other assistants that load this format what to confirm first, which order to work in, and how to check the result. This repository is not the game and not the mod loader.

与 WorldBox 开发者、NeoModLoader 作者没有关联。
Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 适合谁 / Who it is for

用 AI 编程助手开发、修改、排查或准备发布 WorldBox 0.51 / NML 模组的作者。十一个 skill 各自独立，可以只装其中一个。其中 `agent-rules-composer` 不绑定 WorldBox，用来整理助手的长期规矩。
Mod authors who use an AI coding assistant to develop, change, debug, or prepare a release of a WorldBox 0.51 / NML mod. The eleven skills are independent; install only the ones you need. `agent-rules-composer` is not tied to WorldBox; it curates long-term assistant rules.

## 安装 / Install

每个 skill 是一个文件夹，里面直接放着 `SKILL.md`。把整个仓库放进一个 skill 目录，不会装上十一个 skill。装一个就复制那一个文件夹；全装就把下面十一个文件夹分别复制到工具的 skills 目录。复制完成后新开一个会话。在支持该用法的工具里，也可以用 `/<skill 名称>` 调用。

Each skill is a folder with `SKILL.md` directly inside it. Putting this whole repository into one skill directory does not install eleven skills. Copy one folder to install one skill, or copy each of the eleven folders to install them all. Start a new session after copying. In tools that support it, you can also invoke `/<skill-name>`.

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/<skill>/` | `%USERPROFILE%\.claude\skills\<skill>\` | `~/.claude/skills/<skill>/` |
| OpenAI Codex | `.agents/skills/<skill>/` | `%USERPROFILE%\.agents\skills\<skill>\` | `~/.agents/skills/<skill>/` |
| Cursor | `.cursor/skills/<skill>/` | `%USERPROFILE%\.cursor\skills\<skill>\` | `~/.cursor/skills/<skill>/` |

其它能加载 `SKILL.md` 的工具，放到该工具文档指定的 skills 目录。上表与本仓库各 skill 的 README 一致。目录会随工具版本变化；若与该工具当前文档不同，以当前文档为准。Google Antigravity 使用工作区的 skills 目录，具体路径以其当前文档为准。

Other tools that load `SKILL.md` use the skills directory in their own docs. The table matches the README in each skill folder here. Directories can change between tool versions; if a tool's current docs differ, follow those docs. Google Antigravity uses the workspace skills folder; see its current docs for the path.

只安装 `ilspy-worldbox`（用户级，macOS / Linux，Claude Code）/ Install only `ilspy-worldbox` (user level, macOS / Linux, Claude Code):

```bash
git clone https://github.com/stxincen/worldbox-skills.git
mkdir -p ~/.claude/skills
cp -R worldbox-skills/ilspy-worldbox ~/.claude/skills/
```

安装全部十一个，并把目标目录换成上表中你的工具对应的路径 / Install all eleven, using your tool's directory from the table instead of `~/.claude/skills` when needed:

```bash
dest="${HOME}/.claude/skills"
mkdir -p "${dest}"
for name in worldbox-mod-engineering worldbox-autotest ilspy-worldbox worldbox-pixel-art worldbox-ui-design worldbox-property-testing agent-rules-composer worldbox-ai-session-guard worldbox-lore-adaptation worldbox-game-design worldbox-test-scenarios
do
  cp -R "worldbox-skills/${name}" "${dest}/"
done
```

Windows 上只安装一个（用户级，Claude Code）/ Install one skill on Windows (user level, Claude Code):

```powershell
git clone https://github.com/stxincen/worldbox-skills.git
$dest = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Recurse .\worldbox-skills\ilspy-worldbox $dest
```

项目级安装是把同一个 skill 文件夹复制到模组仓库里的 `.claude\skills`、`.agents\skills` 或 `.cursor\skills`。
For one project, copy the same skill folder into that mod repository's `.claude\skills`, `.agents\skills`, or `.cursor\skills`.

## Skills

### [worldbox-mod-engineering](worldbox-mod-engineering/)

工程总控。先确认活仓库、包集合（`mod.json` 的 `GUID`、版本、依赖）和游戏路径，再按风险分级修改；然后编译、部署、清理匹配的 NML `CompiledMods` 缓存，并按证据类型做验收。实机、反编译和部署在装有 WorldBox 的 Windows 电脑上进行。
Overall workflow. Confirm the live source tree, the package set (`GUID`, version, and dependencies in `mod.json`), and game paths before editing. Work by risk level, then build, deploy, clear the matching NML `CompiledMods` cache, and record evidence by type. In-game checks, decompilation, and deployment are done on a Windows PC where WorldBox is installed.

### [worldbox-autotest](worldbox-autotest/)

附带 `scripts/wb_pilot.ps1`。在 Windows 上经 Steam 启动或关闭 WorldBox，聚焦窗口，发送按键，按窗口内归一化坐标点击，滚轮缩放，截图，并读取或过滤 `Player.log`。路径通过参数、环境变量、配置文件或自动探测得到，不写死。
Includes `scripts/wb_pilot.ps1`. On Windows it can launch or close WorldBox through Steam, focus the window, send keys, click normalized window coordinates, scroll, take screenshots, and read or filter `Player.log`. Paths come from parameters, environment variables, a config file, or auto-detection.

### [ilspy-worldbox](ilspy-worldbox/)

写 Harmony 补丁或调用可能随版本变化的 API 之前，用 `ilspycmd` 反编译当前安装的 `Assembly-CSharp.dll` 或 `NeoModLoader.dll`，核对真实签名、私有字段和窗口层级。找不到工具或程序集时停下来说明，而不是凭记忆猜测。
Before writing a Harmony patch or calling an API that can change between versions, decompile the installed `Assembly-CSharp.dll` or `NeoModLoader.dll` with `ilspycmd` and check the real signature, private fields, and window hierarchy. If the tool or an assembly is missing, stop and say what is missing.

### [worldbox-pixel-art](worldbox-pixel-art/)

像素图标、人物、建筑和 2D 特效的制作与图审。新素材先放候选目录并出带编号的预览，确认后再写入正式资源；同时约定贴图规格、缺图检查和特效的对象回收与并发上限。
Production and review rules for pixel icons, characters, buildings, and 2D effects. New assets go to a candidate folder and a numbered preview sheet, and are installed only after approval. It also covers texture specs, missing-texture checks, effect cleanup, and concurrency limits.

### [worldbox-ui-design](worldbox-ui-design/)

WorldBox 0.51 UGUI 的排版与交互：人物窗、侧栏、HUD、Tooltip、弹窗和可拖拽悬浮窗。包括缺字、Tooltip 本地化登记、弹窗层级，以及空闲时少分配的刷新方式。
Layout and interaction rules for WorldBox 0.51 UGUI: unit windows, side docks, HUD, tooltips, popups, and draggable floating windows. Covers missing glyphs, tooltip localization, popup layering, and refreshes that avoid allocation while idle.

### [worldbox-property-testing](worldbox-property-testing/)

用 [CsCheck](https://github.com/AnthonyLloyd/CsCheck) 为难以手测的纯逻辑写属性测试，例如数值钳制、布局数学和存读档状态机。失败输入会收缩，便于收成回归用例。测试不代替实机验收。
Property-based tests with [CsCheck](https://github.com/AnthonyLloyd/CsCheck) for pure logic that is hard to hit by hand, such as numeric clamping, layout math, and save/load state machines. Failing inputs shrink so they can become regression cases. These tests do not replace in-game checks.

### [agent-rules-composer](agent-rules-composer/)

整理、放置并维护 AI 助手的长期规矩（`AGENTS.md`、`CLAUDE.md`、skill）。只保留跨会话仍有效的偏好，分层放在一处，先出建议稿，未经确认不改共享规矩文件。不绑定特定项目或工具。
Curates, places, and maintains long-term assistant rules in `AGENTS.md`, `CLAUDE.md`, and skills. Keep only preferences that stay valid across sessions, write each rule in one place, and draft first. Not tied to a specific project or tool.

### [worldbox-ai-session-guard](worldbox-ai-session-guard/)

用 AI 编程助手开发或审查 WorldBox / NML 模组时，先认活仓库、当前项目、参考包的授权边界和脚本来源，避免走错目录、混用项目、越权复用参考包，或把编译通过写成完成。完成情况按证据类型来写。
When developing or reviewing WorldBox / NML mods with an AI coding assistant, identify the live source tree, the current project, the license boundary of reference mods, and where scripts come from. This is meant to avoid the wrong folder, mixed projects, unauthorized reuse, or calling a build done. Completion is reported by evidence type.

### [worldbox-lore-adaptation](worldbox-lore-adaptation/)

把小说、漫画、游戏等原作改编成 WorldBox / NML 模组时的作品约束和原作验收链。原作证据、游戏规则、实际行为、世界后果分开写；待核实项不当作已证实依据。
Work rules and a canon acceptance chain for WorldBox / NML mods adapted from a novel, comic, game, or other source. Canon evidence, the game rule, actual behavior, and world consequences stay separate. Unverified items are not treated as proof.

### [worldbox-game-design](worldbox-game-design/)

设计与平衡 WorldBox / NML 模组的成长体系、战斗数值和势力机制。先读项目规格再改数，每条数值标明来源（原作、推演或适配）。离线结果标注为离线，不等于实机。
Designs and balances progression, combat numbers, and faction mechanics in WorldBox / NML mods. Read the project spec before changing numbers, and label each value as canon, inference, or game adaptation. Offline results stay labeled offline, not in-game.

### [worldbox-test-scenarios](worldbox-test-scenarios/)

为 WorldBox / NML 模组布置可重复的实机测试场景。部署前关游戏，构建失败即停，只同步本包并只清匹配缓存；再用 `Player.log` 核对版本、异常、`missing text` 和贴图缺失。实机操作只在装有 WorldBox 的 Windows 桌面上进行。
Sets up repeatable in-game test scenarios for WorldBox / NML mods. Close the game before deployment, stop on build failure, sync only this mod's packages, and clear only matching caches. Then check `Player.log` for version, exceptions, `missing text`, and missing textures. In-game work is on a Windows desktop where WorldBox is installed.

## 环境要求 / Requirements

这些 skill 是给助手看的说明。安装它们不会顺便装上 WorldBox、NeoModLoader 或 .NET。
These skills are instructions for an assistant. Installing them does not install WorldBox, NeoModLoader, or .NET.

- **worldbox-autotest** 的窗口操作（`launch`、`close`、`focus`、`screenshot`、`key`、`click`、`wheel`）需要 Windows，以及 Windows PowerShell 5.1 或 PowerShell 7。不要假设 Linux 或远程环境能启动游戏。细节和限制见该 skill 的 README。
  Window actions in **worldbox-autotest** (`launch`, `close`, `focus`, `screenshot`, `key`, `click`, `wheel`) require Windows and Windows PowerShell 5.1 or PowerShell 7. Do not assume Linux or a remote environment can launch the game. See that skill's README for limits.
- **ilspy-worldbox** 需要 .NET SDK 和 `ilspycmd`（`dotnet tool install -g ilspycmd`）。反编译在装有 WorldBox 的 Windows 电脑上，针对当前安装的程序集进行。
  **ilspy-worldbox** needs the .NET SDK and `ilspycmd` (`dotnet tool install -g ilspycmd`). Decompile on the Windows PC where WorldBox is installed, against the assemblies from that install.
- **worldbox-property-testing** 需要 .NET SDK 和 CsCheck。该 skill 写明：CsCheck 5.x 需要 .NET 10 或更高版本；`dotnet --version` 若是 .NET 8，改用 4.x，例如 `dotnet add package CsCheck --version 4.9.1`。
  **worldbox-property-testing** needs the .NET SDK and CsCheck. That skill states that CsCheck 5.x needs .NET 10 or newer; if `dotnet --version` is .NET 8, use 4.x, for example `dotnet add package CsCheck --version 4.9.1`.
- **worldbox-test-scenarios** 的实机操作只在装有 WorldBox 的 Windows 桌面上进行，路径在当前机器上当场确认。
  In-game work in **worldbox-test-scenarios** is only on a Windows desktop where WorldBox is installed. Paths are discovered on that machine.
- 其余 skill 没有单独的安装工具。涉及实机、部署或游戏路径时，仍以装有 WorldBox 的环境为准。
  The other skills add no separate tool install. When a task needs the live game, deployment, or game paths, use a machine where WorldBox is installed.

本仓库不包含可编译的示例模组。WorldBox 和 NeoModLoader 会更新；API、目录和 `mod.json` 字段以你安装的版本为准。
This repository does not include a compilable sample mod. WorldBox and NeoModLoader change; for APIs, directories, and `mod.json` fields, use the version you have installed.

## 参与贡献 / Contributing

问题和新建议请开 GitHub Issue，改动请开 Pull Request。说明里不要写个人电脑路径或某个私人项目的内容。具体步骤见 [CONTRIBUTING.md](CONTRIBUTING.md)。
Open a GitHub Issue for bugs and suggestions, and a pull request for changes. Do not include personal machine paths or content from a private project. See [CONTRIBUTING.md](CONTRIBUTING.md).

## 更新记录 / Changelog

[CHANGELOG.md](CHANGELOG.md) 中的 0.2.0（2026-12-13）加入五个 skill。0.1.0 是最初六个 skill 的首次公开发布。
[CHANGELOG.md](CHANGELOG.md) records 0.2.0 (2026-12-13), which adds five skills. 0.1.0 is the initial public release of the first six.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
