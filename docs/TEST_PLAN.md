# 验收测试

## 基础连通性

- 执行 `.\scripts\check-environment.ps1`，确认 Docker 可用且端口 `6185`、`6199` 未被其他进程占用。
- 执行 `.\scripts\start-astrbot.ps1`，打开 `http://127.0.0.1:6185` 能进入 AstrBot WebUI。
- NapCatQQ WebSocket 客户端显示已连接到 `ws://127.0.0.1:6199/ws`。

## 消息触发

- 私聊机器人 QQ 小号发送普通消息，机器人应回复。
- 群里发送 `@无理muri 你好`，机器人应回复。
- 群里发送普通消息但不 `@` 机器人，机器人不应回复。
- 群里只输入 `无理muri` 但没有真正 `@`，机器人不应回复。

## 人设

- 发送一句普通闲聊，回复应符合 `config/persona.md` 的风格。
- 在 AstrBot WebUI 修改一次人设，例如把回复长度改短，再测试口吻是否变化。

## 长期记忆

- 私聊告诉机器人一个非敏感偏好，例如“我喜欢你叫我阿然”。
- 结束当前对话或重启 AstrBot。
- 再次私聊询问它应该怎么称呼你，确认长期记忆生效。
- 在 WebUI 或插件管理里删除这条记忆，确认它不再使用。

## 故障场景

- 临时填错 DeepSeek API Key，确认 AstrBot 日志能看到认证失败或模型调用失败。
- 关闭 NapCatQQ，确认 AstrBot 日志或平台状态能体现连接断开。
- 重新打开 NapCatQQ，确认 WebSocket 能自动重连。

