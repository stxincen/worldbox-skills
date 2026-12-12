# Changelog

## 0.2.0 — 2026-12-13

新增五个 skill，每个仍自带 `SKILL.md`、双语 `README.md` 和 MIT `LICENSE`：

- `agent-rules-composer` — 整理并放置 AI 助手的长期规矩（`AGENTS.md`、`CLAUDE.md`、skill）
- `worldbox-ai-session-guard` — 开发或审查时防止走错仓库、混用项目、越权复用参考包，以及把编译通过当成完成
- `worldbox-lore-adaptation` — 原作改编模组的作品约束与原作验收链
- `worldbox-game-design` — 成长体系、战斗数值和势力机制的设计与平衡
- `worldbox-test-scenarios` — 可重复实机测试场景、部署后清理匹配缓存，并用 `Player.log` 验收

Added five skills. Each includes `SKILL.md`, a bilingual `README.md`, and an MIT `LICENSE`:

- `agent-rules-composer` — curate and place long-term assistant rules (`AGENTS.md`, `CLAUDE.md`, skills)
- `worldbox-ai-session-guard` — while developing or reviewing, avoid the wrong source tree, mixed projects, unauthorized reuse of reference mods, and calling a build done
- `worldbox-lore-adaptation` — work rules and a canon acceptance chain for mods adapted from an existing work
- `worldbox-game-design` — design and balance progression, combat numbers, and faction mechanics
- `worldbox-test-scenarios` — repeatable in-game test scenarios, clear matching caches after deployment, and check `Player.log`

## 0.1.0 — 2026-12-13

六个 WorldBox 0.51 / NeoModLoader agent skill 的首次公开发布：

- `worldbox-mod-engineering` — 工程总控：活仓库、风险分级、编译部署、清理 NML 缓存、验收证据
- `worldbox-autotest` — Windows 上启动、控制、截图、读日志（`scripts/wb_pilot.ps1`）
- `ilspy-worldbox` — 用 `ilspycmd` 核对当前安装的 API 后再写 Harmony 补丁
- `worldbox-pixel-art` — 像素素材与 2D 特效的制作和图审
- `worldbox-ui-design` — UGUI 排版与交互
- `worldbox-property-testing` — CsCheck 属性测试

每个 skill 自带 `SKILL.md`、`README.md` 和 MIT `LICENSE`。仓库说明、贡献指南和 Issue 模板随这一版一并提供。

Initial public release of six agent skills for WorldBox 0.51 / NeoModLoader mod development:

- `worldbox-mod-engineering` — workflow: live source tree, risk levels, build and deploy, clear the NML cache, acceptance evidence
- `worldbox-autotest` — launch, control, screenshot, and read logs on Windows (`scripts/wb_pilot.ps1`)
- `ilspy-worldbox` — check the installed API with `ilspycmd` before writing Harmony patches
- `worldbox-pixel-art` — production and review rules for pixel art and 2D effects
- `worldbox-ui-design` — UGUI layout and interaction rules
- `worldbox-property-testing` — CsCheck property-based tests

Each skill includes `SKILL.md`, `README.md`, and an MIT `LICENSE`. The repository README, contributing guide, and issue templates are part of this version.
