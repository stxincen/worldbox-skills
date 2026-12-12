---
name: worldbox-release-packaging
description: >-
  Use when turning a built WorldBox 0.51 / NeoModLoader mod into a release
  archive and writing its release notes: check that every package in the release
  has the right version, build a per-file hash manifest, verify the zip after
  writing it, record the archive SHA256, avoid overwriting a different package
  with the same name, keep rollback copies, and write player-facing install
  notes, change notes, known issues, and a test checklist that separates
  offline checks from in-game checks still to do.
  适用于把已构建的 WorldBox 0.51 / NML 模组打成发布压缩包并编写版本说明：核对版本、生成逐文件哈希清单、校验压缩包、记录 SHA256、避免覆盖同名的不同包、保留回退件，并写出面向玩家的安装说明、更新说明、已知问题和测试清单。
---
# WorldBox Release Packaging — 发布打包与版本说明

本 skill 从「构建已经成功」开始，讲怎么打出可核对的发布包、怎么写给玩家看的说明。确认活仓库、编译、部署、清理 NML 缓存和发版前质量门，见配套 skill `worldbox-mod-engineering`；本 skill 不重复那些步骤。

## 1. 打包前核对

1. 确认打包的是活仓库里本次构建的产物，不是旧线、副本或 scratch 目录里的文件。
2. 列出本次发布包含的所有包。对每个包读取 `mod.json` 的 `version`：
   - 共同发布、统一计版的包，版本必须一致；
   - 独立计版的包，按依赖关系确认组合兼容。
   版本以 `mod.json` 和入口代码中的声明为准。入口代码里如果也写了版本常量，确认它和 `mod.json` 一致。
3. 确认 `mod.json` 的 `author` 正确，`description` 只写已经验收的内容，不写规划中的功能。
4. 排除不应发布的文件：源码工程的 `bin`、`obj`，测试工程，临时文件，备份，日志，以及其它 Mod 的文件。

## 2. 生成发布包

1. 为包内每个文件计算 SHA256，写成清单（每行 `哈希  相对路径`）。清单可以一起放进压缩包，方便玩家或接手的人核对。
2. 压缩时保持包目录结构：解压到 `Mods` 后应直接得到 `Mods/<包名>/mod.json`，不要多套一层目录。
3. 文件名带版本号。
4. 如果同名压缩包已经存在，先比较哈希：内容不同就不要覆盖，换名字或先确认旧包已经归档。

PowerShell 示例（路径换成实际路径）：

```powershell
$version = "<version>"
$packages = @("<package_a>", "<package_b>")   # 本次发布包含的包目录名
$root = "<live_repo>"
$out = Join-Path $root "dist"
New-Item -ItemType Directory -Force -Path $out | Out-Null

foreach ($p in $packages) {
    $v = (Get-Content -Raw -Encoding UTF8 (Join-Path $root "$p\mod.json") | ConvertFrom-Json).version
    if ($v -ne $version) { throw "$p mod.json version is $v, expected $version" }
}

$files = foreach ($p in $packages) {
    Get-ChildItem -LiteralPath (Join-Path $root $p) -Recurse -File |
        Where-Object { $_.FullName -notmatch '\\(bin|obj)\\' }
}
$manifest = Join-Path $out "manifest_$version.txt"
$files | Sort-Object FullName | ForEach-Object {
    $rel = $_.FullName.Substring($root.Length + 1)
    "{0}  {1}" -f (Get-FileHash -Algorithm SHA256 -LiteralPath $_.FullName).Hash.ToLower(), $rel
} | Set-Content -Encoding UTF8 -LiteralPath $manifest

$zip = Join-Path $out "<mod_name>_$version.zip"
if (Test-Path -LiteralPath $zip) { throw "Archive already exists: $zip" }
Compress-Archive -LiteralPath (@($packages | ForEach-Object { Join-Path $root $_ }) + $manifest) -DestinationPath $zip
Get-FileHash -Algorithm SHA256 -LiteralPath $zip
```

示例脚本没有经过完整测试，目录排除规则要按项目实际情况调整。说明文档（安装说明、更新说明等）需要一起发布时，把它们也加入压缩包。

## 3. 打包后校验

1. 压缩包能正常打开，没有损坏条目。
2. 压缩包里每个 Mod 文件的内容与源文件一致（逐个比较或比较哈希）。
3. 压缩包里每个 `mod.json` 的版本等于本次版本。
4. 记录压缩包的 SHA256，和文件名一起保存。
5. 部署这个压缩包解压出的内容，按 `worldbox-mod-engineering` 做实机加载检查；打包校验不能代替实机验收。

## 4. 归档与回退件

- 默认保留当前验收版、前两版，以及对应的回退件（替换前备份下来的旧包）。
- 仍被脚本引用、作为测试基准、或是唯一原始证据的旧文件，保留并标明用途。
- 清理旧文件前，确认它不属于以上几类，也不属于其它任务正在使用的文件。

## 5. 版本说明

给玩家或委托方的说明用他们能看懂的话写，不贴代码。建议分成几份：

| 文档 | 内容 |
| :--- | :--- |
| 安装说明 | 先关闭游戏；需要放入 `Mods` 的包；解压后的目录结构；需要停用的已知冲突 Mod（只写已确认冲突的）；建议用新开的世界测试 |
| 更新说明 | 这一版改了什么，按玩家能感知的变化写；每条标明是否已在实机中验证 |
| 已知问题 | 尚未修复或只做了离线检查的问题；哪些情况可能被误判 |
| 测试清单 | 分成「离线已过」和「实机待测」两部分，实机待测写成测试者可以照做的步骤 |
| 反馈模板 | 请反馈者提供游戏版本、Mod 版本、一起启用的其它 Mod、复现步骤、截图和 `Player.log` |

写作规则：

- 只写有证据的内容。离线测试通过要写明「离线」，不能写成实机通过。
- 不写「全部修复」「彻底解决」这类全称，按条列出。
- 没有在对应平台上实际运行过，不写「已适配手机/平板」。
- 编译结果如果来自抑制了警告的工程，不要写成「零警告」。

## 检查清单

- [ ] 打包来源是活仓库本次构建的产物
- [ ] 所有包的版本按统一计版或独立计版规则核对，入口代码中的版本常量一致
- [ ] `author` 正确，`description` 只写已验收内容
- [ ] 已生成逐文件哈希清单，压缩包结构正确
- [ ] 没有覆盖同名但内容不同的旧压缩包
- [ ] 压缩包已校验，SHA256 已记录
- [ ] 当前版、前两版和回退件已保留
- [ ] 版本说明区分了离线检查和实机验证，没有夸大
