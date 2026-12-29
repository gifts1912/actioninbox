# ActionInbox · 智能体审批收件箱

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

使用独立 CLI 时，将 `{"eventsRef":"events.json"}` 保存为 `args.json`，运行 `node dist/bin/actioninbox.cjs replay --local --input args.json --json`。
