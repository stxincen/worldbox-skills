---
name: worldbox-harmony-patching
description: >-
  Use when writing, changing, or reviewing Harmony patches in a WorldBox 0.51 /
  NeoModLoader mod: choosing Prefix, Postfix, Transpiler, or Finalizer; targeting
  overloads; applying patches so one failure does not disable the rest; isolating
  exceptions inside patch callbacks; handling high-frequency hooks, hooks that
  also run during save listing or loading, reused UI objects, and inlined call
  sites; and logging enough to prove a patch is actually applied.
  适用于在 WorldBox 0.51 / NML 模组中编写、修改或审查 Harmony 补丁：选择补丁类型、定位重载、逐类应用、隔离异常、处理高频钩子和读档期间的钩子，并证明补丁确实生效。
---
# WorldBox Harmony Patching — 补丁写法与核对

本 skill 讲**怎么写补丁、怎么核对补丁真的生效**。**目标方法的真实签名、重载、私有字段和调用顺序**，先用配套 skill `ilspy-worldbox` 在当前安装的程序集上核对；工程流程、部署和证据类型见 `worldbox-mod-engineering`。本 skill 不重复反编译命令。

文中的代码是写法示意。类名、方法名、Harmony ID 都要换成当前 Mod 和当前游戏版本里真实存在的名字，并与反编译结果逐项对照。

## 1. 动手前

1. 用 `ilspy-worldbox` 确认：目标方法是否存在、有哪些重载、参数名与类型、返回值、是否 `static`、方法体里有哪些副作用（事件、统计、存档标记、死亡链）。
2. 看目标方法被谁调用、多久调用一次。原版 AI 或 UI 每帧调用的方法，和一年调用一次的方法，写法要求不同（见第 5 节）。
3. 看目标方法是否也被其它场景调用。例如某个读取存档的静态方法，可能在存档列表只读元数据时也会被调用；挂错位置会让「正在读档」之类的标志一直不复位。
4. 能用 NML 提供的注册接口或事件完成的事，优先用接口，不要为了省事直接打补丁。

## 2. 选择补丁类型

| 类型 | 适合 | 注意 |
| :--- | :--- | :--- |
| `Prefix` | 在原方法前观察，或在特定条件下跳过原方法 | 返回 `false` 跳过原方法时，必须给 `__result` 赋值（非 `void` 时），并自己补上原方法本应完成的必要副作用；不要跳过后什么都不做 |
| `Postfix` | 原方法执行完后补充行为，或用 `ref __result` 修改返回值 | 原方法抛异常时 `Postfix` 不会执行；需要兜底时考虑 `Finalizer` |
| `Transpiler` | 前缀/后缀做不到的调用点改写，例如目标调用被内联、前缀拦不住 | 最后手段。必须统计替换了几处，替换为 0 时记录并保留其它兜底；游戏更新后 IL 可能变化，要重新核对 |
| `Finalizer` | 捕获目标方法抛出的异常，防止日志刷屏或中断后续流程 | 只吞掉已确认原因、且吞掉后状态安全的异常类型，其它异常原样返回；吞掉异常会掩盖真正的 bug，要写清理由 |

```csharp
// 示意：按重载的参数类型精确定位目标方法
[HarmonyPatch(typeof(SomeGenerator), nameof(SomeGenerator.Generate),
    new[] { typeof(Actor), typeof(MetaType), typeof(long) })]
internal static class GeneratePatch
{
    private static void Postfix(Actor pActor, ref string __result)
    {
        try
        {
            if (pActor == null) return;
            // 只在本 Mod 需要时改 __result；不需要时保持原值
        }
        catch (Exception e)
        {
            ModLog.Warn("GeneratePatch: " + e.Message); // 出错时保留原版结果
        }
    }
}
```

- 有重载时一定写参数类型列表，否则 Harmony 可能找不到目标或匹配到错误的重载。
- 补丁方法的参数名要和原方法参数名一致（如 `pActor`），或者用 Harmony 的位置参数写法；以当前 Harmony 版本为准。
- 目标方法签名随版本变化、但名字稳定时，可以用 `TargetMethods()` 按名字和返回类型筛选；一个都没匹配到时要记日志，不要静默什么都不挂。

## 3. 应用补丁：一个失败不要拖垮全部

`PatchAll` 遇到一个补丁类失败时可能抛异常，导致后面的补丁都没应用。逐个补丁类应用并分别记录失败，可以让一个 UI 目标变更不影响核心逻辑：

```csharp
// 示意：逐类应用带 [HarmonyPatch] 的补丁类
public static int SafePatch(Harmony harmony, Assembly asm, string tag)
{
    int failed = 0;
    Type[] types;
    try { types = asm.GetTypes(); }
    catch (ReflectionTypeLoadException e) { types = Array.FindAll(e.Types, t => t != null); }
    foreach (var t in types)
    {
        if (t.GetCustomAttributes(typeof(HarmonyPatch), false).Length == 0) continue;
        try { harmony.CreateClassProcessor(t).Patch(); }
        catch (Exception e)
        {
            failed++;
            Debug.LogError("[" + tag + "] patch " + t.Name + " failed (skipped): " + e.Message);
        }
    }
    return failed;
}
```

- 每个 Mod 用自己唯一的 Harmony ID，不要和其它 Mod 相同。
- 加载完成后在日志里写一行：Mod 版本、补丁失败数量。失败数量不为 0 时，验收不能写「补丁全部生效」。

## 4. 补丁回调里的异常

- 补丁回调抛出的异常会进入原版调用链，可能让原版逻辑中断、UI 报错或日志刷屏。回调内部用 `try/catch` 包住本 Mod 的逻辑，出错时**保留原版行为**（前缀返回 `true`，后缀不改 `__result`）。
- 不要静默吞掉异常。至少限频记录一次（例如每游戏年最多几条），否则问题会被藏起来。
- 回调里不要做耗时操作、文件读写或大量分配（见 `worldbox-performance`）。

## 5. 常见陷阱

1. **高频调用。** 某个「每年检查」的方法，可能被 AI 每帧反复调用。需要「每单位每游戏年只做一次」的逻辑，要自己按单位 ID 和游戏年去重，并考虑加总量上限，避免同一帧大量单位同时触发。
2. **读档期间。** 读档或生成新世界时，单位状态、寿命、附属数据可能还没合并完。此时触发的判定（例如老死判定）可能按不完整的数据做决定。需要时在读档开始到读档完成之间暂缓这类判定，并保证标志在 `finally` 中复位。存档相关细节见 `worldbox-save-compat`。
3. **复用的 UI 对象。** 原版提示框、列表项常复用同一个对象。`Postfix` 给某个对象加了装饰后，要在显示其它对象前（例如 `Prefix`）把它恢复，否则装饰会残留到不属于本 Mod 的内容上。
4. **内联。** 目标调用被标记为激进内联时，给被调用方法打前缀可能拦不住某些调用点。先确认现象，再考虑 `Transpiler` 改写调用点，并保留前缀作为兜底。
5. **静态状态不复位。** 补丁类里的静态计数器、年份、队列，在换世界或读档后要复位，否则累计到某个阈值后功能会停摆。
6. **多个 Mod 同时补丁同一方法。** 不要假设自己的补丁先执行或后执行；与其它 Mod 冲突时，在报告里写明一起启用的 Mod。

## 6. 核对补丁是否生效

1. 编译通过只说明语法正确，不说明补丁挂上了。
2. 部署、清缓存后启动游戏，读 `Player.log`：确认本 Mod 的加载行、补丁失败数量，以及有没有 Harmony 报错。
3. 在新建测试世界里走真实入口触发目标方法，用截图或日志证明行为改变。可以在补丁里加临时的限频诊断日志（记录关键参数和调用栈），确认后再去掉或默认关闭。
4. 对 `Transpiler`，记录替换次数；为 0 说明没有改到调用点。
5. 分别验证：正常路径、目标条件不满足时原版行为不变、读档后、冷启动后、与其它常用 Mod 同时启用时。
6. 报告按证据类型写：源码核对只能证明补丁写法存在；日志和实机画面才能证明它被执行。没验证的分支标「不可测」。

## 审查清单

- [ ] 目标签名、重载和副作用已在当前安装的程序集上核对
- [ ] 跳过原方法的前缀已设置 `__result`，并补上必要副作用
- [ ] 补丁逐类应用，失败会记录，加载日志能看到失败数量
- [ ] 回调内异常不会破坏原版行为，也不会被静默吞掉
- [ ] 高频钩子已去重或限量；读档期间的判定已考虑数据未就绪
- [ ] 复用 UI 对象的装饰会恢复；静态状态在换世界时复位
- [ ] `Finalizer` 只处理已确认的异常类型；`Transpiler` 记录了替换次数
- [ ] 已用日志和新建测试世界证明补丁生效
