# WorldBox Agent Skills

一组面向 WorldBox 0.51 / NeoModLoader 模组开发的通用 agent skill（`SKILL.md` 格式），可用于 Claude Code、Codex、Cursor 等支持该格式的工具。

A set of general agent skills (`SKILL.md` format) for WorldBox 0.51 / NeoModLoader mod development, usable with Claude Code, Codex, Cursor and other tools that support this format.

| 目录 / Folder | 内容 / Contents |
| :--- | :--- |
| [`worldbox-mod-engineering`](worldbox-mod-engineering/) | 工程总控：活仓库确认、风险分级、编译部署清缓存、实机验收证据 / overall engineering workflow |
| [`worldbox-autotest`](worldbox-autotest/) | Windows 上启动、控制、截图、读日志（附 `wb_pilot.ps1`）/ launch, control, screenshot, read logs on Windows |
| [`ilspy-worldbox`](ilspy-worldbox/) | 反编译核对真实 API 再写 Harmony 补丁 / verify real APIs before Harmony patches |
| [`worldbox-pixel-art`](worldbox-pixel-art/) | 像素素材与 2D 特效的制作和图审 / pixel art and 2D VFX review rules |
| [`worldbox-ui-design`](worldbox-ui-design/) | UGUI 界面排版规范 / UGUI layout rules |
| [`worldbox-property-testing`](worldbox-property-testing/) | CsCheck 属性测试 / CsCheck property-based tests |

每个目录都可以单独作为一个 skill 安装，安装方法见各自的 README。
Each folder can be installed as a separate skill; see its README for instructions.

与 WorldBox 开发者、NeoModLoader 作者没有关联。Not affiliated with the WorldBox developers or the NeoModLoader authors.

License: MIT © 2026 xincen
