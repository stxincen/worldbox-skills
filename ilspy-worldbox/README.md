# ilspy-worldbox

**写 Harmony 补丁前，先用 ILSpy 命令行工具反编译，核对 WorldBox 0.51 / NeoModLoader 真实 API 的 agent skill。**
**An agent skill that decompiles with the ILSpy CLI to verify the real WorldBox 0.51 / NeoModLoader APIs before writing Harmony patches.**

## 这是什么 / What it is

AI 助手容易凭记忆写出已经变化或不存在的游戏 API。这个 skill 要求助手：

- 先在当前机器上找到 `ilspycmd` 和当前安装的 `Assembly-CSharp.dll` / `NeoModLoader.dll`，不假设固定路径
- 用 `ilspycmd -t <类型>`、`-l c` 等命令查看真实签名、私有字段和窗口层级
- 在 `Prefix` 跳过原版逻辑、访问私有成员、改存档或窗口层级之前，确认参数、返回值和副作用
- 找不到工具或程序集时停下来说明，而不是猜

AI assistants often write game APIs from memory, which may be outdated or nonexistent. This skill requires the assistant to:

- Locate `ilspycmd` and the currently installed `Assembly-CSharp.dll` / `NeoModLoader.dll` on the machine, without assuming fixed paths
- Inspect real signatures, private fields and window hierarchies with `ilspycmd -t <type>`, `-l c`, etc.
- Check parameters, return values and side effects before skipping original logic in a `Prefix`, touching private members, or changing saves or window layers
- Stop and report what is missing instead of guessing when the tool or assemblies cannot be found

## 适合谁 / Who it is for

用 AI 助手给 WorldBox 写 Harmony 补丁、或需要了解原版实现的 NML 模组作者。需要 .NET SDK 和 `ilspycmd`（`dotnet tool install -g ilspycmd`）。
NML mod authors who write Harmony patches for WorldBox with an AI assistant, or need to understand vanilla behavior. Requires the .NET SDK and `ilspycmd` (`dotnet tool install -g ilspycmd`).

## 安装 / Installation

把本仓库（或其中的 `ilspy-worldbox/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `ilspy-worldbox/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/ilspy-worldbox/` | `%USERPROFILE%\.claude\skills\ilspy-worldbox\` | `~/.claude/skills/ilspy-worldbox/` |
| OpenAI Codex | `.agents/skills/ilspy-worldbox/` | `%USERPROFILE%\.agents\skills\ilspy-worldbox\` | `~/.agents/skills/ilspy-worldbox/` |
| Cursor | `.cursor/skills/ilspy-worldbox/` | `%USERPROFILE%\.cursor\skills\ilspy-worldbox\` | `~/.cursor/skills/ilspy-worldbox/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/ilspy-worldbox` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/ilspy-worldbox` explicitly.

## 使用示例 / Example prompts

```text
我想用 Harmony Prefix 拦截 Actor 的受伤逻辑，先反编译确认当前版本的方法签名。
I want to intercept Actor damage logic with a Harmony Prefix; decompile first to confirm the signature in my installed version.

UnitWindow 里原版按钮挂在哪个节点下？
Which node are the vanilla buttons under in UnitWindow?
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

## 说明 / Notes

- 这些 skill 是作者在开发 WorldBox 0.51 / NeoModLoader 模组时整理的工程经验，已去掉具体项目的路径和内容，改成通用版本。
- WorldBox 和 NeoModLoader 会更新。涉及 API、目录和 `mod.json` 字段的地方，请以你当前安装的版本为准；`ilspy-worldbox` 的做法就是为此准备的。
- 本项目与 WorldBox 开发者、NeoModLoader 作者没有关联。
- This skill collects engineering practices from developing WorldBox 0.51 / NeoModLoader mods, generalized by removing project-specific paths and content.
- WorldBox and NeoModLoader change over time. For APIs, directories and `mod.json` fields, rely on the version you have installed.
- Not affiliated with the WorldBox developers or the NeoModLoader authors.

## 许可证 / License

[MIT](LICENSE) © 2026 xincen
