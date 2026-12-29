# Agent Approval Inbox · ActionInbox

Agent Approval Inbox — Organize pending approvals and failed events. Group repeated events and snooze reminders. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Import local records or inspect supported session events. Distinguish simultaneous requests by reference and return to the original session.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-actioninbox-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox)

导入本地记录或查看受支持的会话事件。用事项引用区分同一秒的请求，再回原会话处理。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-actioninbox-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox)

## Install

```bash
dsh plugin --profile web add dsh-actioninbox
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-actioninbox@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-actioninbox@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/actioninbox/releases/download/v0.1.2/dsh-actioninbox-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-actioninbox-0.1.2.tgz
```

![ActionInbox demo](assets/demo-actioninbox-en.gif)

## Features

- Organize pending approvals and failed events
- Group repeated events and snooze reminders
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-actioninbox
```

## 中文安装

智能体审批收件箱 · ActionInbox 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## ActionInbox · 智能体审批收件箱

智能体审批收件箱：汇总待审批事项与失败事件，合并重复事件并延后提醒。不代替用户审批或执行命令，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　counts → explain

### 查看收件箱

在 Harness 内选择监测当前会话并确认。每 15 秒读取会话事件快照，配对原始审批请求与决定，并识别提问、失败及完成事件。暂停后保留本机摘要。静默到期后点未提醒摘要，不会自动发送消息。

读取与隐藏仅改变个人视图。处理审批请返回原会话。

### 在独立服务中回放离线事件

将下列数组保存为工作区内的 `events.json`。打开独立服务的「导入离线事件」，在 `eventsRef` 输入此相对路径并执行。空收件箱导入后应显示一条待处理和一条失败，重复导入不会重复计数。Harness 会话内请直接监测当前会话。

```json
[
  {"sessionId":"s","id":"a","kind":"approval","source":"pending","seq":1,"createdAt":1798502400000},
  {"sessionId":"s","id":"b","kind":"error","source":"pending","seq":2,"createdAt":1798502401000}
]
```

每个文件最多 20,000 条。所有字段均必填，请勿附加命令、凭据或对话正文。

- `sessionId` 和 `id` 为非空字符串。同一会话内，同类型同编号的事件会合并。
- `kind` 取 `approval`、`question`、`error` 或 `result`。失败事件用 `error`，填写 `failure` 会导致整批导入失败。
- `source` 取 `pending`、`resolved`、`withdrawn` 或 `unknown`。仅 `pending` 进入当前待办统计。
- `seq` 为从 0 或更大值开始的整数序号，`createdAt` 为 Unix 毫秒时间戳。

使用独立 CLI 时，将 `{"eventsRef":"events.json"}` 保存为 `args.json`，运行 `node packages/harness/bin/actioninbox.cjs replay --local --input args.json --json`。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y actioninbox-mcp@0.1.2 describe
npx -y actioninbox-mcp@0.1.2 serve --open
```

Use `npx -y actioninbox-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y actioninbox-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/actioninbox/issues) 提供版本、复现步骤与脱敏示例。

![ActionInbox 中文示例](assets/demo-actioninbox-zh.gif)

## DeepSeek Harness

[怎样集中查看待审批事项和失败任务？](https://www.zhiyuanv.com/deepseek-harness-actioninbox-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox) · [智能体运维](https://www.zhiyuanv.com/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox)

点击「体验示例」，先查看等我处理和未读结果。 示例中 1 项等待处理、0 项失败、3 条结果未读。点开来源，核实属于哪段会话。

[How do I review pending approvals and failed tasks together?](https://www.zhiyuanv.com/en/deepseek-harness-actioninbox-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox) · [Agent operations](https://www.zhiyuanv.com/en/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=actioninbox)

Run the example. Compare pending items and unread results. One item is waiting, none failed and three results are unread. Check the source before acting.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
