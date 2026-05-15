# NapCatQQ OneBot v11 配置值

在 NapCatQQ WebUI 中添加 WebSocket 客户端时使用：

| 配置项 | 值 |
| --- | --- |
| 类型 | WebSocket 客户端 |
| URL | `ws://127.0.0.1:6199/ws` |
| 消息格式 | `Array` |
| 心跳间隔 | `5000` |
| 重连间隔 | `5000` |

备注：

- NapCatQQ 和 AstrBot 在同一台 Windows 电脑上时使用 `127.0.0.1`。
- 如果 NapCatQQ 在另一台机器上，URL 改成 `ws://<AstrBot电脑IP>:6199/ws`。
- 群聊触发规则在 AstrBot 中配置为只响应 @，不要启用关键词触发。

