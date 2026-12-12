---
name: worldbox-test-scenarios
description: >-
  Use when setting up repeatable in-game test scenarios for a WorldBox /
  NeoModLoader mod, deploying a build, clearing the NML CompiledMods cache,
  launching WorldBox through Steam, triggering the mod's own test hotkeys or
  debug entries, or checking Player.log after a run.
  适用于为 WorldBox / NML 模组布置可重复的实机测试场景、部署构建、清理 NML 缓存、经 Steam 启动游戏、触发模组自带的测试热键或调试入口，以及运行后检查 Player.log。
---
# WorldBox Test Scenarios — 可重复实机场景与日志验收

用于在装有 WorldBox 的 Windows 电脑上，把一次模组改动放进**可重复**的实机场景里验证。编译、部署、归档的完整步骤和证据类型表见配套 skill `worldbox-mod-engineering`；窗口操作、截图和读日志的脚本见 `worldbox-autotest`。不要假设 Linux 或远程环境能启动 WorldBox。

## 一、路径当场发现

活仓库、Steam 游戏根、`Mods`、NML `CompiledMods` 缓存和 `Player.log` 都在当前机器上确认，不沿用文档、旧脚本或别的机器上的路径。旧线目录、下载目录副本或助手 scratch 里的部署/编译脚本，不能当作活线的入口。发现方法见 `worldbox-mod-engineering` 第 1 节；`worldbox-autotest` 的 `wb_pilot.ps1 -Action locate` 可以列出探测到的路径。

## 二、部署前置

1. 游戏在运行时先安全关闭（例如 `wb_pilot.ps1 -Action close`）。
2. 按项目的版本体系构建本次要发布的包；任一包失败就停，不部署。
3. 只把本包集合同步到核对过的 `Mods`，需要回退时先备份当前对应包。
4. 只清理 `CompiledMods` 中与本包名称匹配的缓存。

## 三、布置可重复的测试场景

1. **优先走模组已有的确定性入口。** 先查模组源码和文档，看是否已有调试热键、测试面板、演武场或事件触发入口。不要给没有测试入口的模组虚构热键。
2. **记录场景定义。** 每个场景写清：入口、初始条件（境界/等级、单位、地点、世界状态）、要观察的结果、通过标准。下次用同样的定义复现。
3. **用新建测试世界。** 不在玩家存档里测试。
4. **没有确定性入口时**，用游戏本身的生成和操作手段布置场景，并在报告里写明场景是怎么搭的、哪些条件无法固定。
5. 场景涉及大规模战斗或大地图时，同时观察帧率和卡顿，性能也是验收项。

## 四、日志验收

运行后读 `Player.log`（例如 `wb_pilot.ps1 -Action log -Filter "Exception|NullReference|missing text"`），核对：

- 本次加载的包版本与预期一致（以日志和已部署的 `mod.json` 为准，不以文件夹名或压缩包名为准）
- 没有 `Exception`、`NullReference`
- 没有 `missing text`（通常是 Tooltip 或本地化没登记）
- 没有贴图缺失；模组若输出贴图加载数量，核对数量

## 五、环境边界

- 在用户可见的 Windows 桌面上启动游戏（常用 `steam://rungameid/1206560`）、关闭进程、清缓存和读日志。
- 需要在游戏内截图或点击复杂 UI 时，用 `worldbox-autotest`，或请用户在桌面操作后贴图反馈。
- 交付时区分实机截图/日志、夹具、源码检查、离线预览；没测到的场景标「不可测」。
