---
name: worldbox-property-testing
description: >-
  Use when writing or running CsCheck property-based tests for hard-to-reproduce
  logic in a WorldBox 0.51 / NeoModLoader mod: numeric calculations, integer
  overflow and clamping, UI layout math, and save/load state machines. Shrinks
  failing inputs into regression cases.
  适用于用 CsCheck 为 WorldBox / NML 模组中难复现的计算、溢出、布局数学或存读档状态机写随机属性测试。
---
# WorldBox Property Testing — CsCheck 随机属性测试

用 [CsCheck](https://github.com/AnthonyLloyd/CsCheck) 对大量随机输入检查不变量，发现失败时自动收缩到最小复现输入。需要 .NET SDK（`dotnet --version` 确认）。测试只证明被测逻辑本身；涉及游戏运行时的结论仍要在实机中验证。

## 适用场景

手工用例很难打到边界时，优先用属性测试验证不变量：

- **数值与溢出**：大数值血量/伤害在 64 位与 32 位之间转换、钳制后是否变负、乘法是否溢出。
- **成长与概率曲线**：随等级或时间变化的增长曲线、换算、概率是否始终落在合法范围内、是否单调。
- **布局数学**：面板位置钳制、堆叠行、缩放后保持某角不动等，结果是否始终在屏幕内、是否保持预期锚点。
- **存读档状态机**：配对保存、登记、幂等、回滚，随机操作序列后是否仍满足不变量。

单个固定用例就能覆盖的问题，直接写普通单元测试即可，不必建属性测试工程。

## 搭建独立测试工程

测试工程放在活仓库旁边的临时目录，不要放进要发布的 Mod 目录：

```powershell
$root = "<mod_repo_parent>\scratch_tests\PropertyTests"
dotnet new console -n PropertyTests -o $root
cd $root
dotnet add package CsCheck
```

**版本提示：** CsCheck 5.x 需要 .NET 10 或更高版本。如果 `dotnet --version` 是 .NET 8，请改用 4.x，例如 `dotnet add package CsCheck --version 4.9.1`。

如果要直接测试 Mod 里的纯逻辑代码，在测试工程的 `.csproj` 中用 `<Compile Include="...">` 链接那些不依赖 Unity / 游戏程序集的源文件，并让 `TargetFramework` 和 `LangVersion` 与 Mod 工程兼容；不要复制一份逻辑另改。依赖 `UnityEngine` 或游戏类型的代码，先把纯计算部分抽出来再测。

## 示例：钳制后不应溢出为负数

```csharp
using System;
using CsCheck;

Gen.Float[0f, 3e9f].Sample(raw =>
{
    float clamped = Math.Clamp(raw, 0f, 1_800_000_000f);
    int asInt = (int)clamped;
    if (asInt < 0) throw new Exception($"Overflowed int32 after clamp: {clamped}");
}, iter: 5000);
```

## 示例：布局钳制始终在屏幕内

```csharp
using System;
using CsCheck;

static (float x, float y) ClampPos(float x, float y, float w, float h, float sw, float sh)
    => (Math.Clamp(x, 0f, Math.Max(0f, sw - w)), Math.Clamp(y, 0f, Math.Max(0f, sh - h)));

Gen.Float[-5000f, 5000f].Select(Gen.Float[-5000f, 5000f], Gen.Float[1f, 800f], Gen.Float[1f, 600f])
   .Sample((x, y, w, h) =>
   {
       var (cx, cy) = ClampPos(x, y, w, h, 1920f, 1080f);
       if (cx < 0f || cy < 0f) throw new Exception($"Negative position: ({cx}, {cy})");
   }, iter: 5000);
```

示例只示范写法；真正的不变量要来自当前 Mod 的规则和代码。

## 工作步骤

1. 先用一句话写出要验证的不变量（例如「钳制后的伤害不为负」「保存再读取后状态相同」）。
2. 选择能覆盖边界的生成器范围，包括 0、最大值、负数、极大值和刚好越界的值。
3. 运行 `dotnet run`。失败时 CsCheck 会输出收缩后的最小输入和种子；记录它们。
4. 修复后重跑，并把最小输入固化为普通回归用例。
5. 报告写清：验证了哪些不变量、迭代次数、失败与修复情况。离线测试结果要标明「离线，不等于实机」。
