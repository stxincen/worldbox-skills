# worldbox-autotest

**在 Windows 上启动、控制、截图并读取日志，用来自动测试 WorldBox 模组的 agent skill 和 PowerShell 脚本。**
**An agent skill plus a PowerShell script to launch, control, screenshot and read logs of WorldBox on Windows for mod testing.**

## 这是什么 / What it is

- `scripts/wb_pilot.ps1`：通过 Win32 API 操作 WorldBox 窗口，支持 `locate`（列出探测到的路径）、`status`、`launch`（经 Steam 启动）、`close`（先正常关闭，超时才结束进程）、`focus`、`screenshot`、`key`、`click`（窗口内归一化坐标）、`wheel`、`log`（可按正则过滤）。
- 路径不写死：命令行参数 → 环境变量 → 配置文件 → 自动探测（Steam 注册表路径与 `libraryfolders.vdf`，默认日志路径）。
- `SKILL.md`：告诉 AI 助手怎么调用脚本，以及「关游戏 → 部署 → 启动 → 新建测试世界 → 操作 → 截图逐张查看 → 读日志」的验收循环。

- `scripts/wb_pilot.ps1`: drives the WorldBox window through Win32 APIs. Actions: `locate` (print detected paths), `status`, `launch` (via Steam), `close` (asks the window to close, terminates only after a timeout), `focus`, `screenshot`, `key`, `click` (normalized window coordinates), `wheel`, `log` (optional regex filter).
- No hard-coded paths: command-line parameters → environment variables → config file → auto-detection (Steam registry paths and `libraryfolders.vdf`, default log path).
- `SKILL.md`: tells the AI assistant how to call the script and follow the loop "close game → deploy → launch → new test world → interact → view each screenshot → read the log".

## 适合谁 / Who it is for

希望 AI 助手能自己启动游戏、截图、看日志来验证 WorldBox 模组的 Windows 用户。需要 Windows PowerShell 5.1 或 PowerShell 7，以及通过 Steam 安装的 WorldBox（其它安装方式可用参数指定路径）。
Windows users who want an AI assistant to launch the game, take screenshots and read logs to verify WorldBox mods. Requires Windows PowerShell 5.1 or PowerShell 7, and WorldBox installed through Steam (other installs can pass the path explicitly).

## 安装 / Installation

把本仓库（或其中的 `worldbox-autotest/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-autotest/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-autotest/` | `%USERPROFILE%\.claude\skills\worldbox-autotest\` | `~/.claude/skills/worldbox-autotest/` |
| OpenAI Codex | `.agents/skills/worldbox-autotest/` | `%USERPROFILE%\.agents\skills\worldbox-autotest\` | `~/.agents/skills/worldbox-autotest/` |
| Cursor | `.cursor/skills/worldbox-autotest/` | `%USERPROFILE%\.cursor\skills\worldbox-autotest\` | `~/.cursor/skills/worldbox-autotest/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-autotest` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-autotest` explicitly.

## 使用示例 / Example usage

先查看探测到的路径 / First check the detected paths:

```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\wb_pilot.ps1" -Action locate
```

自动探测不到时指定游戏根 / Pass the game root if detection fails:

```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\wb_pilot.ps1" -Action locate -GameRoot "<path-to-steamapps>\common\WorldBox"
```

截图并读日志 / Screenshot and read the log:

```powershell
powershell -ExecutionPolicy Bypass -File ".\scripts\wb_pilot.ps1" -Action screenshot -OutPath ".\shots\01.png"
powershell -ExecutionPolicy Bypass -File ".\scripts\wb_pilot.ps1" -Action log -Lines 120 -Filter "Exception|NullReference|missing text"
```

对 AI 助手说 / Ask the assistant:

```text
关掉 WorldBox，部署新版本后重新启动，进一个新世界，截图并检查 Player.log 有没有异常。
Close WorldBox, deploy the new build, relaunch, start a new world, take screenshots and check Player.log for errors.
```

## 已知限制 / Known limitations

- 截图是屏幕拷贝，窗口被遮挡时会截到遮挡物；点击和按键需要窗口能获得焦点。
- `close` 超时后会强制结束进程，未保存的进度会丢失，测试请用新建世界。
- 脚本在 Linux 上用 PowerShell 7 做过语法解析和 `locate` / `status` / `log` 的运行检查；窗口相关操作需要在 Windows 上运行，尚未在所有 Windows 环境中测试。
- Screenshots copy from the screen, so overlapping windows are captured too; clicks and keys need the window to take focus.
- `close` terminates the process after a timeout, losing unsaved progress; test in a new world.
- The script was parse-checked, and `locate` / `status` / `log` were run, with PowerShell 7 on Linux. Window actions require Windows and have not been tested on every Windows setup.

## 文件 / Files

- `SKILL.md` — skill 正文 / the skill itself
- `scripts/wb_pilot.ps1` — 桌面操作脚本 / desktop pilot script
- `scripts/wb_pilot.config.example.json` — 配置示例 / example config (copy to `wb_pilot.config.json`)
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
