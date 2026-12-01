# AI Exam Studio

AI 智能考卷。完整 Flutter、FastAPI 源码、数据库迁移、测试和文档位于 [AI-Exam-Studio-Ubuntu.zip](AI-Exam-Studio-Ubuntu.zip)。

## Ubuntu 一键部署

克隆或完整下载此仓库，在 Ubuntu 服务器的仓库目录运行：

```bash
sudo bash deploy-ubuntu.sh --host 你的公网IP或域名
```

仓库根目录脚本会校验和解压源码包，并运行其中的部署程序。部署程序按需安装 Docker 和 Compose，启动 FastAPI、SQLite 数据卷和 Caddy HTTPS，随后检查 `/health`。请确保服务器公网 TCP 80 和 443 可访问。

要先检查地址参数，可以运行 `bash deploy-ubuntu.sh --host exam.example.org --check-config`。部署后，从手机网络访问脚本给出的 `/health` 地址。确认连通后，在 APK 登录页填写对应 HTTPS 网址。

模型名与 AI API 密钥配置在服务器的 `.ai-exam-studio-source/backend/.env`。配置完成后重新执行部署命令。请把此文件保存在服务器上。

项目的 Android 编译和后端维护指引在源码包内的 `README.md` 和 `docs/`。
