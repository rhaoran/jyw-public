# 季员外

| 目录 | 内容 |
| --- | --- |
| [ruoyi-vue-pro](ruoyi-vue-pro) | Java 后端与数据库脚本 |
| [yudao-ui-admin-vue3](yudao-ui-admin-vue3) | Vue 3 管理端 |
| [yudao-ui-admin-uniapp](yudao-ui-admin-uniapp) | uni-app 移动端 |

三个目录各自保留原项目的许可证、依赖清单和开发说明。三端协作方式见[项目文档](ruoyi-vue-pro/docs/jyw/README.md)。

## 用 AI 开发

克隆或拉取后，用编程助手打开**包含本文件的仓库根目录**，在新会话里直接描述任务，例如“只做 PC 端素材分页，支持按类别筛选”。支持项目规则且已信任此工作区的客户端可自动加载规范。开发者无需安装 Skill、执行同步脚本或先发送读取指令。运行项目所需的依赖和环境配置见下文。

三端共用 [AGENTS.md](AGENTS.md)。规则随 Git 版本分发，个人聊天记录和授权不会共享。拉取规则更新后，已开启的会话可能需要重新打开。客户端禁用项目规则、未信任目录或只提供普通聊天时，仓库无法强制加载。

| 客户端 | 随仓库提供的入口 |
| --- | --- |
| Codex、OpenCode 等 | 根目录 `AGENTS.md`。三个子项目各有包含通用规则和本端要求的 `AGENTS.md` |
| Claude Code、Gemini CLI | `CLAUDE.md`、`GEMINI.md` 通过各自的导入语法加载统一规范 |
| Cursor、TRAE | `.cursor/rules/jyw.mdc`、`.trae/rules/jyw.md`，设为始终应用 |
| GitHub Copilot、通义灵码 | `.github/copilot-instructions.md`、`.lingma/rules/jyw.md`，包含完整正文 |

仅打开子目录时，能识别该目录 `AGENTS.md` 的客户端仍可获得本端规则。跨端任务和依赖工具专用入口的客户端请打开仓库根目录。

### 维护项目规则

只编辑根目录 `AGENTS.md`，保留各端二级标题末尾的 ` · 项目目录名`。用 Node.js 20 或更新版本运行 `node scripts/sync-ai-rules.mjs`，将生成的入口和源文件一起提交。`node scripts/sync-ai-rules.mjs --check` 只检查缺失或过期的入口，发现差异时以非零状态退出，适合在 CI 中运行。

## 首次初始化

公开版不包含可直接使用的登录密码和第三方密钥。启动前请在本机或部署平台设置环境变量。不要把真实凭据或生成的数据库脚本提交到仓库。

1. 为管理员选择独立的密码，用 BCrypt 在本机生成对应的哈希，将完整哈希作为环境变量 `JYW_ADMIN_BCRYPT` 传给初始化进程。请保留哈希中的美元符号。
2. 在仓库根目录使用 Node.js 20 或更新版本运行下列命令。MySQL 示例会在 `ruoyi-vue-pro/sql/mysql/` 下生成 `ruoyi-vue-pro.local.sql`，已有文件不会被覆盖。

   ```sh
   node ruoyi-vue-pro/sql/prepare.cjs mysql
   ```

3. 只在新数据库中导入生成的 `*.local.sql`，按需导入同目录的 Quartz 脚本。原始 SQL 文件是模板。使用后端 Docker Compose 时，MySQL 容器会挂载生成的脚本。
4. 用 `admin` 和第一步选择的密码登录。其他演示用户已移除可用的密码哈希。启用邮件、短信、对象存储和第三方登录前，请在系统管理中填入自己的配置。

初始化脚本同样支持 `dm`、`highgo`、`kingbase`、`oceanbase`、`opengauss`、`oracle`、`postgresql`、`sqlserver`。用户导入初始密码和 OAuth 客户端密钥默认随机生成。需要自定义时，设置 `JYW_INITIAL_PASSWORD`（12 到 16 个字符）及 `JYW_OAUTH_1_SECRET`、`JYW_OAUTH_40_SECRET`、`JYW_OAUTH_41_SECRET`、`JYW_OAUTH_42_SECRET`（各 24 到 48 个字符）。这些值仅使用大小写字母、数字、下划线和连字符。

## 运行配置

| 用途 | 变量 |
| --- | --- |
| 数据库 | `JYW_DB_USER`、`JYW_DB_PASSWORD`。从库可单独设置 `JYW_DB_SLAVE_USER` 和 `JYW_DB_SLAVE_PASSWORD` |
| 数据字段加密 | `JYW_DATA_KEY`。为新库设置独立、固定的 16、24 或 32 字节 AES 密钥并妥善保存 |
| Docker Compose | 从 `ruoyi-vue-pro/script/docker-compose/.env.example` 复制一份本地 `.env`，填写数据库、Redis 和数据加密设置 |
| 外部服务 | 微信、企业微信、钉钉、地图和消息服务对应的变量见 [Spring 本地配置](ruoyi-vue-pro/yudao-server/src/main/resources/application-local.yaml) |
| 两个前端 | 使用各目录的 `pnpm-lock.yaml` 安装依赖。按需设置 `VITE_WX_APPID`、`VITE_UNI_APPID`、`VITE_BAIDU_MAP_KEY` 等公开参数 |

前端的 `VITE_*` 变量会进入客户端构建产物，请勿在其中放入服务端密钥或真实登录密码。前端保留了原有的 API 加密开关，接入前请核对后端设置。使用 AES 时，两端的请求密钥和响应密钥分别采用 32 个 ASCII 字符。若启用，请分别配置后端的 `JYW_API_REQUEST_KEY`、`JYW_API_RESPONSE_KEY` 和前端对应的 `VITE_APP_API_ENCRYPT_REQUEST_KEY`、`VITE_APP_API_ENCRYPT_RESPONSE_KEY`。本地模拟登录默认关闭。
