# 参与贡献 / Contributing

欢迎用中文或英文反馈和改动。十六个 skill 各自独立，改一个不必牵动其余十五个。`agents/` 里是 `AGENTS.md` 模板和两个只读审查子代理，也在贡献范围内；改它们时同样保持通用，不要写入个人路径或私人项目内容。
Feedback and changes are welcome in Chinese or English. The sixteen skills are independent; a change to one need not touch the others. `agents/` holds an `AGENTS.md` template and two read-only review subagents, and it is in scope too. Changes there stay generic, without personal paths or private project content.

## 报告问题 / Report an issue

在 GitHub 上开 Issue，并尽量使用 Bug 或建议模板。请写明：

- 哪个 skill（或是仓库说明本身）
- 你用的助手（Claude Code、Codex、Cursor 或其它）以及你如何安装
- 你期望发生什么，实际发生了什么
- 若与脚本或命令有关，贴出你运行的命令和相关输出

Open a GitHub Issue, and use the bug or suggestion template when it fits. Please include:

- Which skill (or whether this is about the repository docs)
- Which assistant you use (Claude Code, Codex, Cursor, or another) and how you installed the skill
- What you expected and what happened
- If a script or command is involved, the command you ran and the relevant output

不要附带个人电脑路径、Windows 用户名、Steam 库路径、存档、日志里的私人信息，或某个未公开模组的源码与资源。需要说明路径时用占位符，例如 `<game-root>`、`<mod-repo>`。
Do not include personal machine paths, Windows user names, Steam library paths, save files, private details from logs, or source and assets from an unpublished mod. When a path is necessary, use a placeholder such as `<game-root>` or `<mod-repo>`.

## 提议改动 / Propose a change

小改动可以直接开 Pull Request，并在说明里写清改了哪个 skill，或 `agents/` 里的哪个文件，以及为什么改。较大的行为变化可以先开 Issue 讨论。
Small changes can be a pull request. Say which skill you changed, or which file under `agents/`, and why. For a larger change in behavior, open an issue first.

改动应保持通用：

- 不要写入某台电脑上的绝对路径、盘符或用户目录
- 不要写入某个具体模组的 GUID、内部命名、未公开玩法或只有该项目才有的目录
- 示例用占位符和 WorldBox / NeoModLoader 的公开概念
- 一个 skill 仍应能单独复制使用；不要让它依赖只存在于你本机的文件

Keep changes generic:

- Do not add absolute paths, drive letters, or home directories from a particular computer
- Do not add a specific mod's GUID, internal names, unpublished design, or directories that exist only in that project
- Use placeholders and public WorldBox / NeoModLoader concepts in examples
- Each skill should still work when copied on its own, without files that exist only on your machine

提交的内容按本仓库的 [MIT 许可证](LICENSE) 授权。
Contributions are licensed under this repository's [MIT license](LICENSE).
