# 运行维护

## 启动顺序

1. 启动 Docker Desktop。
2. 执行 `.\scripts\start-astrbot.ps1`。
3. 启动 NapCatQQ 并确认 QQ 小号在线。
4. 在 NapCatQQ WebUI 确认 WebSocket 客户端已连接。

## 停止服务

```powershell
.\scripts\stop-astrbot.ps1
```

NapCatQQ 需要在它自己的窗口或管理界面里退出。

## 查看日志

```powershell
.\scripts\logs-astrbot.ps1
```

重点看：

- AstrBot WebUI 是否启动成功
- OneBot v11 平台是否监听 `6199`
- DeepSeek API 是否报 Key 错误、余额不足、限流
- NapCat 是否出现 WebSocket 重连或断开

## 备份

执行：

```powershell
.\scripts\backup-astrbot.ps1
```

备份内容来自 `data/astrbot`，通常包含 AstrBot 配置、插件数据、数据库和记忆数据。

## 日常规则

- QQ 掉线后重新扫码登录，不要频繁更换登录环境。
- 群聊只允许 `@无理muri` 触发回复。
- 不要开启主动插话或宽松关键词触发，除非已经确认群友接受。
- 人设修改后先在私聊测试，再放到群里使用。
- 每周检查一次长期记忆，删除错误或敏感内容。

