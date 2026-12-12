---
name: ilspy-worldbox
description: >-
  Use before writing Harmony patches or inspecting WorldBox 0.51 / NeoModLoader
  APIs, private fields, or UI hierarchy: locate the installed ilspycmd and the
  current game assemblies, then decompile Assembly-CSharp.dll or
  NeoModLoader.dll to verify real signatures instead of guessing.
  写 Harmony 补丁或核对 WorldBox 0.51 / NML 真实 API 之前使用：用 ilspycmd 反编译当前安装的程序集。
---
# ILSpy — WorldBox 0.51 精准反编译查证

编写任何新的 `[HarmonyPatch]`、调用可能随版本变化的 WorldBox / NML API、或需要弄清原版 UI 层级之前，先用 `ilspycmd` 确认当前安装的真实签名，不凭记忆猜测。反编译在装有 WorldBox 的 Windows 电脑上执行。

## 1. 找到工具和程序集

不要假设固定路径，先当场确认：

```powershell
# ilspycmd 是否可用；.NET 全局工具默认装在用户目录下的 .dotnet\tools
Get-Command ilspycmd -ErrorAction SilentlyContinue
Get-ChildItem "$env:USERPROFILE\.dotnet\tools\ilspycmd*" -ErrorAction SilentlyContinue

# 游戏根：含 worldbox.exe 的目录，通常在某个 Steam 库的 steamapps\common\WorldBox
# 也可以看项目 csproj 里 HintPath 指向的位置
```

- `ilspycmd` 不在 `PATH` 里时，用完整路径调用；没有安装时可安装：`dotnet tool install -g ilspycmd`（需要 .NET SDK，安装前先问用户）。
- 游戏核心程序集：`<游戏根>\worldbox_Data\Managed\Assembly-CSharp.dll`。
- NML 程序集：`NeoModLoader.dll`，位置以本次安装和项目 `csproj` 为准。
- 下文用 `<ilspycmd>` 和 `<asm>` 表示实际确认过的路径。

找不到 `ilspycmd` 或程序集时，停止补丁编写并说明缺什么，不要用过期的反编译缓存或其它游戏版本的签名代替。

## 2. 常用反编译命令（PowerShell）

查看指定类的完整源码（如 `UnitWindow`、`Actor`、`SaveManager`、`MapBox`）：

```powershell
& "<ilspycmd>" -t UnitWindow "<asm>\Assembly-CSharp.dll"
```

反编译并筛选关键方法/字段（把类名和方法名换成当前要查的）：

```powershell
& "<ilspycmd>" -t Actor "<asm>\Assembly-CSharp.dll" | Select-String -Pattern "getHit|restoreHealth|updateAge" -Context 2,15
```

列出类型，按关键字搜索：

```powershell
& "<ilspycmd>" -l c "<asm>\Assembly-CSharp.dll" | Select-String -Pattern "UnitWindow|KingdomWindow|StatBar"
```

把某个类型导出到临时目录，方便反复查阅（临时目录放在发布用的 Mod 目录之外）：

```powershell
& "<ilspycmd>" -t Actor -o "<temp_dir>\wb_src" "<asm>\Assembly-CSharp.dll"
```

查看 NML 的 API 时，对实际找到的 `NeoModLoader.dll` 运行同样的命令。

## 3. 使用规范

- 编写任何新的 `[HarmonyPatch]` 前，先确认当前游戏 Build 的真实参数签名、返回值类型及副作用。尤其是：
  - `Prefix` 返回 `false` 跳过原版逻辑时，确认原方法还有哪些副作用（事件、统计、存档标记）需要自己补上；
  - 访问私有字段或私有方法时，确认字段名、类型和可访问性，必要时用 `AccessTools` 并在找不到时给出明确报错；
  - 改 `Actor`、存档读写、窗口层级时，确认调用顺序和生命周期。
- 补丁目标写成明确的参数类型列表（重载方法尤其如此），并与反编译结果逐项对照。
- 检查 `UnitWindow` / `KingdomWindow` 等窗口的节点层级与原版按钮坐标时，先反编译确认再落位。
- 在补丁代码或说明里记下依据：查的是哪个程序集、哪个游戏版本、哪个方法签名。游戏更新后重新核对。
- 反编译结果只证明签名和代码结构存在，不证明运行时一定会走到这条路径；补丁效果仍要在游戏里验证。
