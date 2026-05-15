# 部署和配置步骤

## 1. 启动 AstrBot

在项目根目录执行：

```powershell
Copy-Item .env.example .env
.\scripts\check-environment.ps1
.\scripts\start-astrbot.ps1
```

启动后访问：

```text
http://127.0.0.1:6185
```

如果 Docker Hub 拉取镜像很慢，编辑 `.env`：

```text
ASTRBOT_IMAGE=m.daocloud.io/docker.io/soulter/astrbot:latest
```

然后重新执行：

```powershell
.\scripts\start-astrbot.ps1
```

## 2. 配置 DeepSeek

在 AstrBot WebUI 中添加模型提供商：

- 提供商：DeepSeek
- API Key：填你的 DeepSeek API Key
- 模型：使用 DeepSeek 的通用聊天模型

不要把 API Key 写进 `.env`、`README.md` 或任何会提交到 Git 的文件。

## 3. 配置 OneBot v11

在 AstrBot WebUI 中创建 OneBot v11 / aiocqhttp 平台实例：

- 监听主机：`0.0.0.0`
- 监听端口：`6199`
- 管理员 QQ：填写你的个人 QQ 号，不是机器人 QQ 小号

保存后确认平台实例处于运行状态。

## 4. 配置 NapCatQQ

在 NapCatQQ 中登录机器人 QQ 小号，然后进入 WebUI，添加 WebSocket 客户端：

- URL：`ws://127.0.0.1:6199/ws`
- 消息格式：`Array`
- 心跳间隔：`5000`
- 重连间隔：`5000`

如果 NapCatQQ 不是运行在同一台 Windows 电脑上，把 `127.0.0.1` 换成运行 AstrBot 的电脑 IP。

## 5. 配置人设

把 [config/persona.md](../config/persona.md) 的内容复制到 AstrBot 的人设 / 系统提示词配置中。

后续可以直接在 AstrBot WebUI 里反复修改人设，不需要改代码。

## 6. 启用长期记忆

在 AstrBot WebUI 中开启记忆相关功能或插件。第一版建议：

- 允许记录：昵称、称呼、长期偏好、群内公开设定
- 禁止记录：手机号、住址、身份证、密码、API Key、Cookie、Token
- 定期人工清理错误记忆和敏感记忆

## 7. 验收

按 [docs/TEST_PLAN.md](TEST_PLAN.md) 完成验收。

