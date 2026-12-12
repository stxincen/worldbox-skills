---
name: worldbox-autotest
description: >-
  Use when launching, closing, controlling, screenshotting, or inspecting WorldBox
  on a Windows machine to test WorldBox 0.51 / NeoModLoader mods: send hotkeys,
  click normalized coordinates, scroll, and read or filter Player.log with the
  bundled wb_pilot.ps1 (auto-detected or configurable paths).
  适用于在 Windows 上启动、关闭、控制、截图或检查 WorldBox，以测试 0.51 / NML 模组。
---
# WorldBox Automated Test & Desktop Pilot

用附带的 `scripts/wb_pilot.ps1` 在 Windows 电脑上启动和关闭 WorldBox、发送按键、点击、滚轮缩放、截取游戏窗口并读取 `Player.log`。只在装有 WorldBox 的 Windows 桌面上执行；不要假设 Linux / 远程环境能启动游戏。

## 脚本位置与配置

脚本在本 skill 目录的 `scripts/wb_pilot.ps1`。先确认它在当前机器上的实际路径，下文用 `<skill>\scripts\wb_pilot.ps1` 表示。

路径不写死，按以下优先级取值（高到低）：

1. 命令行参数 `-GameRoot`、`-LogPath`、`-SteamAppId`
2. 环境变量 `WORLDBOX_GAME_ROOT`、`WORLDBOX_LOG_PATH`、`WORLDBOX_STEAM_APPID`
3. 配置文件：`-ConfigPath` 指定的文件，或 `WORLDBOX_PILOT_CONFIG`，或脚本同目录的 `wb_pilot.config.json`（可从 `wb_pilot.config.example.json` 复制）
4. 自动探测：从 Steam 注册表路径和 `libraryfolders.vdf` 找 `steamapps\common\WorldBox\worldbox.exe`；日志默认 `%USERPROFILE%\AppData\LocalLow\mkarpenko\WorldBox\Player.log`；Steam AppId 默认 `1206560`

第一次使用先运行 `-Action locate`，确认探测到的游戏根、`Mods`、NML 缓存目录和日志路径就是本次要测的那一套。探测不到时，请用户给出游戏根目录，不要猜盘符。如果用户用的不是 Steam 启动，先确认实际启动器指向同一游戏根。

## 命令

查看探测到的路径：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action locate
```

查看游戏是否在运行：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action status
```

通过 Steam 启动（已在运行则不重复启动）：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action launch
```

聚焦窗口并截图（之后要打开截图逐张查看）：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action screenshot -OutPath "<artifact_dir>\wb_shot.png"
```

发送按键（支持 `F1`–`F12`、`A`–`Z`、`0`–`9`、`Space`、`Esc`、`Enter`、`Tab`、方向键）。某个键在该 Mod 里做什么，以该 Mod 的说明为准，不要假设：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action key -Key F7
```

点击窗口内归一化坐标（`-X` / `-Y` 为 0.0..1.0，相对游戏窗口左上角）：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action click -X 0.5 -Y 0.5
```

滚轮缩放（正数放大，负数缩小）：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action wheel -Delta 480
```

读 `Player.log` 末尾，可用 `-Filter` 只看关心的行：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action log -Lines 120 -Filter "Exception|NullReference|missing text"
```

部署新包前安全关闭游戏（先请求正常关闭窗口，超过 `-CloseTimeoutSec`（默认 10 秒）仍未退出才强制结束）：

```powershell
powershell -ExecutionPolicy Bypass -File "<skill>\scripts\wb_pilot.ps1" -Action close
```

## 标准可视验收循环

1. 若游戏在跑，先 `-Action close`，再编译并部署本次要测的包，并清理与本包匹配的 NML `CompiledMods` 缓存。游戏开着时文件常被占用，部署失败先确认游戏已关闭。
2. `-Action launch`，等到窗口出现且 `Player.log` 打出本包的加载信息。
3. 用新建测试世界，不要动玩家存档。
4. 优先走该 Mod 已有的确定性测试入口（热键或按钮）；没有就通过正常菜单和点击进入，不要虚构热键。
5. 按改动截图：主界面、相关面板、放大后的细节等，并逐张查看。没打开看过的截图不算已验收。
6. `-Action log` 检查 `Exception`、`NullReference`、`missing text`、贴图缺失，并核对日志里的版本与本次部署的 `mod.json` 一致。
7. 报告时区分证据：实机截图和日志只能证明这一次运行；没跑到的分支标「不可测」，不要标「通过」。

## 限制

- 截图用的是屏幕拷贝，游戏窗口被其它窗口遮挡时会截到遮挡物；截图前确认窗口在前台。
- 点击和按键依赖窗口焦点，远程桌面或锁屏状态下可能无效。
- `close` 在超时后会强制结束进程，未保存的游戏进度可能丢失；测试时只用新建测试世界。
