# worldbox-pixel-art

**WorldBox 0.51 / NML 模组像素素材与 2D 特效的制作、图审和性能规范 agent skill。**
**An agent skill with production, review and performance rules for pixel art and 2D VFX in WorldBox 0.51 / NML mods.**

## 这是什么 / What it is

- **先图审、后实装**：新素材先放候选目录、拼带编号的预览总览图，用户确认后才写入正式资源目录
- 贴图规格：透明底、脏边处理、`FilterMode.Point` / `Bilinear` 的选择、与 WorldBox 0.51 俯视像素风的一致性、洁净室原创
- 打包验收：核对加载路径与命名，检查 `Player.log` 的贴图缺失
- 三项美术验收：实际尺寸下的辨识度、视觉一致性、预先写明目标的性能表现
- 2D 特效：着色器选择、避免刺眼全屏叠加、临时对象必回收、对象池、可见单位遍历、同屏互斥、并发上限

- **Preview before installing**: new assets go to a candidate folder and a numbered preview sheet; they are installed only after the user approves
- Asset specs: clean transparency, fringe removal, choosing `FilterMode.Point` / `Bilinear`, consistency with the WorldBox 0.51 top-down pixel style, clean-room originality
- Packaging checks: verify load paths and names, check `Player.log` for missing textures
- Three review criteria: readability at real display size, visual consistency, and performance against a target written down in advance
- 2D VFX: shader choice, avoiding blinding full-screen overlays, always cleaning up temporary objects, pooling, iterating visible units, on-screen mutual exclusion, concurrency limits

## 适合谁 / Who it is for

让 AI 助手生成或整理 WorldBox 模组图标、建筑、人物素材或战斗特效的作者，希望避免素材直接覆盖正式资源、特效出现品红方块或残留贴图等问题。
Authors who have AI assistants generate or organize icons, buildings, sprites or combat effects for WorldBox mods, and want to avoid assets overwriting production files, magenta shader squares, or leftover effect sprites.

## 安装 / Installation

把本仓库（或其中的 `worldbox-pixel-art/` 文件夹）整个复制到你所用工具的 skills 目录，确保目录里直接包含 `SKILL.md`：

Copy this repository (or its `worldbox-pixel-art/` folder) into the skills directory of your tool, so that `SKILL.md` sits directly inside the skill folder:

| 工具 / Tool | 项目级 / Project | 用户级 / User (Windows) | 用户级 / User (macOS, Linux) |
| :--- | :--- | :--- | :--- |
| Claude Code | `.claude/skills/worldbox-pixel-art/` | `%USERPROFILE%\.claude\skills\worldbox-pixel-art\` | `~/.claude/skills/worldbox-pixel-art/` |
| OpenAI Codex | `.agents/skills/worldbox-pixel-art/` | `%USERPROFILE%\.agents\skills\worldbox-pixel-art\` | `~/.agents/skills/worldbox-pixel-art/` |
| Cursor | `.cursor/skills/worldbox-pixel-art/` | `%USERPROFILE%\.cursor\skills\worldbox-pixel-art\` | `~/.cursor/skills/worldbox-pixel-art/` |
| Google Antigravity | 工作区的 skills 目录 / workspace skills folder | 以该工具当前文档为准 / see current docs | 以该工具当前文档为准 / see current docs |

其它支持 `SKILL.md` 格式的 agent 工具，放到该工具文档指定的 skills 目录即可。不同工具的目录可能随版本变化，以各工具当前文档为准。
Other agents that support the `SKILL.md` format can load it from whatever skills directory their docs specify. Directories may change between tool versions; check the current docs.

安装后新开一个会话，直接描述任务即可；也可以在支持的工具里用 `/worldbox-pixel-art` 显式调用。
After installing, start a new session and describe your task; in tools that support it you can also invoke `/worldbox-pixel-art` explicitly.

## 使用示例 / Example prompts

```text
给模组做 6 个新建筑图标，先出预览总览图给我看，不要直接装进资源目录。
Make 6 new building icons for the mod; show me a preview sheet first and don't install them yet.

这个光环特效在大战时很卡，而且结束后地图上留了贴图，帮我按特效规范检查。
This aura effect lags in big battles and leaves sprites on the map afterwards; review it against the VFX rules.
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
