# AGENTS.md — WorldBox 0.51 / NeoModLoader 模组项目模板

<!--
通用模板。复制到模组仓库根目录并改名为 AGENTS.md（Claude Code 项目可同时复制为 CLAUDE.md）。
把 <...> 换成你项目的实际情况；用不到的小节删掉。不要在这里写个人盘符、账号或密钥。
路径一律在当前机器上当场确认，不要写死。
-->

## 项目

- 模组：<模组名>
- 包集合：<包目录名列表>；版本体系：<统一计版 / 各自独立计版>
- 活源码根：<相对仓库根的路径>。旧线、副本、下载目录和助手临时目录不是活线。
- 目标游戏与加载器版本：<WorldBox 版本> / <NeoModLoader 版本>（以当前安装为准）

## 任务路由

| 当前在做的事 | 使用的 skill |
| :--- | :--- |
| 任何开发、修改、部署、发版或排查 | `worldbox-mod-engineering` |
| 写或审查 Harmony 补丁 | `ilspy-worldbox` → `worldbox-harmony-patching` |
| 调用可能随版本变化的游戏或 NML API | `ilspy-worldbox` |
| 文本、本地化、Tooltip、`missing text` | `worldbox-localization` |
| 界面排版、字体缺字、高频 UI 刷新 | `worldbox-ui-design` |
| 附属存档、旧档迁移、回档排查 | `worldbox-save-compat` |
| 卡顿、帧尖刺、内存增长 | `worldbox-performance` |
| 图标、素材、2D 特效 | `worldbox-pixel-art` |
| 难复现的计算、溢出、布局、存读档状态机 | `worldbox-property-testing` |
| 布置和复现实机测试场景 | `worldbox-test-scenarios`、`worldbox-autotest` |
| 打发布包、写版本说明 | `worldbox-release-packaging` |
| 成长体系、数值平衡 | `worldbox-game-design` |
| 基于原作改编的模组 | `worldbox-lore-adaptation` |
| 审查助手会话是否走偏或虚报完成 | `worldbox-ai-session-guard` |
| 整理长期规矩 | `agent-rules-composer` |

只安装了部分 skill 时，跳过缺失的 skill，并在报告里说明。

## 基本规则

1. 动手前确认活源码根、包集合（`GUID`、版本、依赖）和游戏路径。互相矛盾时列出来等确认。
2. 按风险推进：存档格式、覆盖日常安装、写玩家存档属于高风险，先审查并取得授权。
3. 部署前关闭游戏；只替换本模组的包；只清理与本包匹配的 NML 缓存。
4. 实机验证用新建测试世界，不改玩家存档和游戏本体。
5. 写 Harmony 补丁或调用不确定的 API 前，先核对当前安装的真实签名。
6. 美术先预览并经确认，再写入正式资源目录。
7. 不复制其它 Mod 的代码和资源，除非已确认有授权。
8. 玩家改过的名字、称号和文本不得被覆盖。

## 完成标准

- 按证据类型报告：实机截图与 `Player.log`、夹具、源码核对、离线预览、编译结果。
- 编译通过不等于玩家能用。没验证的部分标「不可测」，并写明缺什么条件。
- 交付先写玩家从哪里进入、能做什么、结果如何保留，再列证据和缺口。

## 项目专属规则

- <在这里写本项目的作品约束、命名规则、测试入口等>
