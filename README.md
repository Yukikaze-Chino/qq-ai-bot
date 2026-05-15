# 无理muri QQ 个人号 AI 陪聊机器人

这是一个 Windows 本地部署包，用于运行：

- NapCatQQ：登录 QQ 小号，收发 QQ 群消息和私聊消息。
- AstrBot：管理 AI、人设、长期记忆、插件和 OneBot v11 接入。
- DeepSeek API：作为第一版大模型来源。

群聊触发规则：只在被 `@` 时回复。  
私聊触发规则：默认全部回复。  
机器人名：`无理muri`。

## 快速开始

1. 安装 Docker Desktop 并启动 Docker。
2. 复制配置模板：

   ```powershell
   Copy-Item .env.example .env
   ```

3. 检查环境：

   ```powershell
   .\scripts\check-environment.ps1
   ```

4. 启动 AstrBot：

   ```powershell
   .\scripts\start-astrbot.ps1
   ```

5. 打开 AstrBot 管理面板：

   ```text
   http://127.0.0.1:6185
   ```

   默认账号密码通常为 `astrbot` / `astrbot`。首次登录后请立即修改。

6. 按照 [docs/SETUP.md](docs/SETUP.md) 配置 DeepSeek、OneBot v11 和 NapCatQQ。

## 常用命令

```powershell
.\scripts\start-astrbot.ps1
.\scripts\logs-astrbot.ps1
.\scripts\stop-astrbot.ps1
.\scripts\backup-astrbot.ps1
```

## 重要提醒

- 建议使用 QQ 小号，不要用主号跑个人号协议端。
- 群聊只响应 `@无理muri`，不要开启宽松关键词触发。
- DeepSeek API Key 只在 AstrBot 后台配置，不要写进仓库文件。
- 长期记忆要定期检查和清理，不保存身份证、手机号、住址、密码、Token 等敏感信息。

