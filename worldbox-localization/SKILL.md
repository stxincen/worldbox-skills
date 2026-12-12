---
name: worldbox-localization
description: >-
  Use when adding or fixing displayed text in a WorldBox 0.51 / NeoModLoader mod:
  locale files, names and descriptions of traits, buildings, powers, windows and
  tabs, tooltips on vanilla TipButton components, dynamically created rows,
  language switching, leftover text from a reused base mod, and "missing text"
  warnings in Player.log.
  适用于为 WorldBox 0.51 / NML 模组添加或修复显示文本：本地化文件、特质/建筑/神力/窗口/标签页的名称与描述、TipButton 提示、动态生成的行、切换语言、复用底座遗留的旧文案，以及 Player.log 中的 missing text。
---
# WorldBox Localization — 本地化、Tooltip 与 missing text

目标：游戏里每个由本 Mod 引入的文本都能显示成正确的文字，`Player.log` 不出现 `missing text`，切换语言后也不丢。界面排版、字体缺字（豆腐块）见配套 skill `worldbox-ui-design`；工程流程见 `worldbox-mod-engineering`。

NML 的本地化接口和目录约定可能随版本变化。下文描述的是常见做法，使用前用 `ilspy-worldbox` 对当前安装的 `NeoModLoader.dll` 核对，或对照一个已知能正常加载的 NML Mod。

## 1. 两种登记方式

1. **本地化文件（首选）。** 实现了 NML 本地化接口的 Mod，会在加载时读取包内 `Locales` 目录下的文件：
   - `Locales/<语言代码>.json`：一个 `{ "key": "文本" }` 的字典，文件名（不含扩展名）就是语言代码，例如简体中文、英文各一个文件。语言代码以当前游戏和 NML 版本为准。
   - `.csv` 格式也可以被读取，分隔符可按 NML 约定设置。
   - 文件放错目录、文件名不是语言代码、JSON 格式错误时，这些文本不会被登记，表现为显示 Key 或 `missing text`。
2. **代码登记。** 运行时生成的内容（按数据表注册的特质、建筑、按钮）可以在代码里调用 NML 的本地化接口登记，例如 `LM.AddToCurrentLocale(key, text)`。
   - 注意：按名字看，这个接口只写入**当前语言**。如果玩家之后切换语言，这些 Key 可能没有对应译文。需要支持多语言时，优先写进各语言的本地化文件，或在语言切换后重新登记，并实际切换语言验证。

## 2. Key 的命名规律

原版和 NML 通常按固定后缀查找文本。新增一种内容时，把相关的 Key 一起登记，不要只登记名字：

| 内容 | 常见 Key |
| :--- | :--- |
| 特质 | `trait_<id>`、`trait_<id>_info`、`trait_<id>_info_2` |
| 特质分组 | `trait_group_<id>` |
| 建筑 / 物品 / 神力按钮 | `<id>`、`<id>_description` |
| 窗口、按钮、标签页 | `<id>`、`<id>_description`（标签页常用 `<tab_id>` 与 `<tab_id>_description`） |

具体后缀以当前版本反编译结果或原版同类内容为准。登记前先在原版文本里找一个同类例子对照。

- 给本 Mod 的 Key 加统一前缀，避免和原版或其它 Mod 的 Key 冲突。
- 不要覆盖原版 Key，除非这正是需求，并且已确认影响。

## 3. Tooltip

- 给原版 `TipButton` 设置提示时，不要把原始中文或其它文字直接当作 Key 传入；应传入已登记的 Key，并正确设置提示类型。否则提示可能显示成原文以外的内容，`Player.log` 也会反复出现 `missing text`。
- 按钮的标题和描述通常是两个 Key，两个都要登记。
- 动态生成的行、列表项或标签，如果用文本本身拼 Key，要在生成前确保这个 Key 已登记；可以在登记处记录已登记的 Key，遇到新 Key 时补登记，但这只是兜底，正式内容仍应在加载时统一登记。

## 4. 字体与字符

- 文本能被找到，不代表能显示。WorldBox 的像素字体不一定包含所有字符；Emoji 和少见符号可能显示为方块或 `+`。细则见 `worldbox-ui-design`。
- 自定义 UI 文本的字体优先复用游戏当前语言的字体，不要用默认字体导致中文无法显示。

## 5. 复用或合并其它 Mod 时

- 从其它 Mod 底座合并内容时，扫描旧的名称、描述、日志前缀、特质名和播报文字，把与当前主题无关的旧文案清掉。前提是已确认有复用授权（见 `worldbox-ai-session-guard`）。
- 玩家自己改过的名字、称号和文本不得被本 Mod 的本地化或刷新逻辑覆盖。

## 6. 排查 missing text

1. 读 `Player.log`，找出 `missing text` 后面的 Key。
2. 判断 Key 属于哪一类：本地化文件里漏了、文件没被加载、代码登记的时机太晚、动态生成的 Key 没登记、或者 `TipButton` 被传入了原文。
3. 检查文件：目录是否为 `Locales`，文件名是否为语言代码，JSON 是否能解析，是否为 UTF-8。
4. 检查时机：代码登记是否发生在对应界面第一次显示之前。
5. 修复后重新部署、清缓存，在新建测试世界里打开相关界面、悬停相关按钮，再读日志确认没有新的 `missing text`。
6. 如果支持多语言，切换到另一种语言再检查一遍。

## 检查清单

- [ ] 本地化文件位于正确目录，文件名是语言代码，JSON 可解析
- [ ] 每个新增内容的名称和描述 Key 都已登记，后缀与原版同类内容一致
- [ ] `TipButton` 使用已登记的 Key，没有直接传入原文
- [ ] 动态生成的 Key 有登记来源
- [ ] 代码登记只写入当前语言的限制已考虑，切换语言后检查过
- [ ] 没有遗留复用底座的旧文案；玩家自定义文本未被覆盖
- [ ] 实机日志中没有本 Mod 引起的 `missing text`
