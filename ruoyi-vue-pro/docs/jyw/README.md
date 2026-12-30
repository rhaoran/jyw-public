# 季员外 · 三端项目结构与开发环境

本仓库包含 Java 模块化单体和两个管理客户端。两端共用后台账号和 `/admin-api`。公共业务、视频生成与抖音直播已搭建 Java 三层目录、PC 页面目录与移动分包，尚未新增业务接口、页面、菜单数据或数据库表。

| 团队需要做的事 | 使用材料 |
| --- | --- |
| 开始 Java 双人开发 | [交给本地 AI 的 jyw-java Skill](skills/jyw-java/SKILL.md) · [Java 平级包与三层架构](java-architecture.md) |
| 开始 PC 双人开发 | [jyw-vue3 Skill](../../../yudao-ui-admin-vue3/docs/jyw/skills/jyw-vue3/SKILL.md) · [PC 目录与动态路由](../../../yudao-ui-admin-vue3/docs/jyw/vue3-architecture.md) |
| 开始移动端双人开发 | [jyw-uniapp Skill](../../../yudao-ui-admin-uniapp/docs/jyw/skills/jyw-uniapp/SKILL.md) · [移动分包与工作台](../../../yudao-ui-admin-uniapp/docs/jyw/uniapp-architecture.md) |
| 在 XMind 中看全貌 | [结构与协作导图](季员外-架构与协作.mm) · FreeMind 格式，附原需求分支 |
| 给导图功能分工、定第一期 | [业务拆分与接入清单](roadmap.md) |
| 让 AI 按开发端选择 Skill | [仓库根入口](../../../AGENTS.md) · [早期协作建议](AI-RULES.md) |
| 派发首个任务 | [任务卡与已填示例](templates/task.md) · [素材分页接口草案](examples/asset-page.openapi.json) |

## 1. 三端如何连接

```text
jyw-public/                       三端在同一个 Git 仓库内
├─ ruoyi-vue-pro/                 Java 服务、数据库脚本、启动配置、本套文档
├─ yudao-ui-admin-vue3/           PC 运营后台
└─ yudao-ui-admin-uniapp/         移动管理端，H5 / 小程序 / App
```

```mermaid
flowchart TB
  W["Vue 管理端 · 本地 80"] -->|"Axios"| A["/admin-api · 48080"]
  U["uni-app 管理端 · H5 9000"] -->|"uni.request"| A
  A --> S["yudao-server · Spring Boot"]
  S --> V["video · 视频生成模块骨架"]
  S --> L["live · 抖音直播模块骨架"]
  V --> B["jyw-base · 公共业务与用户上下文"]
  L --> B
  B --> F
  S --> SYS["system · 身份 / 角色 / 权限 / 租户"]
  S --> INF["infra · 文件 / 配置 / 日志 / 任务"]
  SYS -->|"依赖"| INF
  SYS --> F["yudao-framework · Web / Security / MyBatis / Redis"]
  INF --> F
  F --> DB[("MySQL · 3306")]
  F --> R[("Redis · 6379 / DB 0")]
  INF --> FS["文件存储 · 由主配置决定"]
  S -.-> WS["/infra/ws · 本机消息发送"]
```

本图使用源码的本地默认值。`/infra/ws` 是单独注册的 WebSocket 路径。`/app-api` 是框架留给 `controller.app` 的另一套接口前缀，当前移动管理端同样走 `/admin-api`。将来若面向普通消费者提供产品，需要另外定义身份、数据权限和接口边界。

### 当前功能范围

| 端 | 保留范围 |
| --- | --- |
| Java | 服务装配 `system`、`infra`、`video`、`live`，后两个模块共用 `jyw-base`，无需导入额外 SQL。 |
| PC | 当前后端仅下发 `system` 和 `infra`。客户端已识别 `/jyw-base`、`/video`、`/live`，上线需提供页面，更新后端菜单范围并授权。 |
| uni-app | 主包 6 页。`core`、`system`、`infra`、`statistics` 四个分包分别有 16、56、43、1 页。已注册的三个新业务分包在有页面后才加入构建产物。 |

三端共用同一份提交记录。后端 `yudao-ui` 目录只放上游前端说明，实际客户端位于仓库根目录。新增移动页面时分别检查分包注册、工作台菜单和底部导航。站内信测试发送仅接受后台用户，用户类型填 2。

## 2. 改功能时优先看哪里

### Java 服务

| 入口 | 职责 |
| --- | --- |
| [根 pom.xml](../../pom.xml) / [依赖 BOM](../../yudao-dependencies/pom.xml) | Maven 聚合、JDK 编译目标、插件和公共依赖版本 |
| [yudao-framework](../../yudao-framework/pom.xml) | 共 16 个子模块，包含 common、Web、安全、MyBatis、多租户、数据权限、Redis、WebSocket、限流和幂等、任务、MQ、测试等。存在 starter 不代表某个中间件已启用 |
| [yudao-server](../../yudao-server/pom.xml) / [启动类](../../yudao-server/src/main/java/cn/iocoder/yudao/server/YudaoServerApplication.java) | 组装服务，扫描 `cn.iocoder.yudao.server` 与 `cn.iocoder.yudao.module`。打包产物为 `yudao-server/target/yudao-server.jar` |
| [system](../../yudao-module-system/pom.xml) | 登录、令牌、用户、部门、角色、菜单、租户、字典、消息和审计，依赖 infra |
| [infra](../../yudao-module-infra/pom.xml) | 文件、代码生成、参数配置、接口日志、定时任务，提供 `FileApi`、`WebSocketSenderApi` 等模块接口 |
| [video](../../yudao-module-video/pom.xml) / [live](../../yudao-module-live/pom.xml) / [jyw-base](../../yudao-module-jyw-base/pom.xml) | 视频和直播独立开发，素材库等共用能力归 jyw-base |
| [sql/mysql](../../sql/mysql) / [script/docker-compose](../../script/docker-compose/README.md) | MySQL 主脚本有 32 张 system 表、11 张 infra 表和 5 张演示表。Quartz 另有 11 张表。仓库也保留其他数据库脚本 |

每个业务模块用 `src/main/java/cn/iocoder/yudao/module/<模块>/` 作根。`jywbase`、`video` 和 `live` 使用平级包 `controller`、`service`、`dao`、`entity`、`config`、`dto`、`vo`，其中 `jywbase` 另有跨模块调用的 `api` 包。已有的 `system` 和 `infra` 继续使用原有的 `controller/admin`、`service` 与 `dal` 目录。测试在对应模块 `src/test`。

### 两个客户端

| 关注点 | PC Vue | uni-app |
| --- | --- | --- |
| 启动 | `src/main.ts`、`src/App.vue`、`src/permission.ts` | `src/main.ts`、`src/App.vue`，注册 Pinia、路由和请求拦截器 |
| 页面 | `src/views/{system,infra,home,login,profile,…}` | `src/pages` 主包，`src/pages-core`、`src/pages-system`、`src/pages-infra`、`src/pages-statistics` 分包 |
| 新业务 | `src/views/{jyw-base,video,live}/` | `src/pages-{jyw-base,video,live}/` 与 `src/menu/modules/{jyw-base,video,live}.ts` |
| 路由和权限 | `src/router/routes`、`src/store/modules/permission.ts`、`src/utils/router-helper.ts`、`v-hasPermi` | `vite.config.ts`、`pages.config.ts`、`src/menu/modules`、`src/router/interceptor.ts`、`src/hooks/useAccess.ts`、`src/tabbar/config.ts` |
| 调用和登录态 | `src/api` → `src/config/axios`，`src/store/modules/user.ts` | `src/api` → `src/http/http.ts` / `interceptor.ts`，`src/store/user.ts` 和 `token.ts` |
| UI 复用 | Element Plus、`src/components`、`src/hooks`、UnoCSS | Wot UI、`src/components/yudao-ui`、z-paging、UnoCSS。`src/pages.json` 和 `src/manifest.json` 是生成物，改 TS 配置和页面源文件 |

**用通知公告穿透三端。** Vue 看 `src/views/system/notice/index.vue`，移动看 `src/pages-system/notice/index.vue`。两边都有 `src/api/system/notice/index.ts`，都请求 `GET /system/notice/page`。服务端从 [NoticeController](../../yudao-module-system/src/main/java/cn/iocoder/yudao/module/system/controller/admin/notice/NoticeController.java) 检查 `system:notice:query`，经过 [NoticeServiceImpl](../../yudao-module-system/src/main/java/cn/iocoder/yudao/module/system/service/notice/NoticeServiceImpl.java) 到 [NoticeMapper](../../yudao-module-system/src/main/java/cn/iocoder/yudao/module/system/dal/mysql/notice/NoticeMapper.java)，读取 `system_notice`。这是新增列表最接近的现成样例。

## 3. 开发环境和构建检查

版本以 POM、`package.json`、`pnpm-workspace.yaml` 和锁文件为准。两端建议共用 Node **22.22.1**，按子目录选择 pnpm，分别保留自己的锁文件。

| 部分 | 项目声明或锁定值 | 建议检查 |
| --- | --- | --- |
| Java | `2026.12-SNAPSHOT`，JDK 17、Spring Boot 3.5.16、MyBatis-Plus 3.5.19、Druid 1.2.28、Redisson 4.9.0 | 用 `mvn -version` 确认 Java 版本。IDE 的项目 SDK、语言级别、Maven 导入器和运行器都应对齐 17 |
| 构建 | Maven 多模块，未见仓库自带的 `mvnw`。建议团队选定同一个已验证的 Maven 3.x 版本 | 已使用 Maven 3.9.16 和 JDK 17 验证后端打包。离线构建需要本机已有依赖和匹配的 Maven 仓库配置 |
| PC | Node `^22.22.1 \|\| >=24.11.0`，`.nvmrc` 和 `.node-version` 都是 22.22.1，pnpm 10.28.0。Vue 3.5.41、Vite 8.2.1、TS 6.0.3、Element Plus 2.14.4、Pinia 4.0.2 | 首次安装后运行 `pnpm build:prod` 生成组件和自动导入声明，再执行 `pnpm ts:check` |
| 移动 | Node ≥20，pnpm ≥9，项目指定 10.10.0。unibest 4.1.0、uni-app `3.0.0-4070620250821001`、Vue 3.4.21、Vite 5.2.8、TS 5.8.3、Pinia 2.0.36、Wot UI 2.6.0 | 使用本目录的锁文件及 `patches/`。构建后检查 `dist/build/mp-weixin/app.json` 的分包和底部导航 |
| 数据 | 源码本地配置使用 MySQL 和 Redis。Compose 示例镜像是 MySQL 8.4、Redis 7.4-alpine、Nginx 1.28-alpine | 按运行环境核对服务版本。初始化模板只用于新库 |

### 环境选择

| 模式 | Java | PC | 移动 |
| --- | --- | --- | --- |
| 本机源码 | [application.yaml](../../yudao-server/src/main/resources/application.yaml) 默认 `local`，叠加 [application-local.yaml](../../yudao-server/src/main/resources/application-local.yaml)。`48080`，主从数据源默认都指向 `127.0.0.1:3306/ruoyi-vue-pro`，从库懒加载。Redis `127.0.0.1:6379`、DB 0 | `pnpm dev` 对应 `vite --mode env.local`，读取 `.env` 和 `.env.local`。默认 `http://localhost:80`，`VITE_BASE_URL` + `VITE_API_URL` 组成 `http://localhost:48080/admin-api` | `env/.env` 与模式文件叠加。H5 默认 `http://localhost:9000`，`VITE_APP_PROXY_ENABLE=false`，`VITE_SERVER_BASEURL` 已含 `/admin-api` |
| 共享联调 | [application-dev.yaml](../../yudao-server/src/main/resources/application-dev.yaml) 有非本机 Redis 配置。分配团队专用库、缓存、存储和凭据后再启用 | `pnpm dev-server` 使用 `.env.dev`，当前指向外部示例服务。`.env.stage` 也有外部地址，`.env.test`、`.env.prod` 默认仍指向 localhost | `env/.env.development`、`.env.test`、`.env.production` 的示例服务器地址被注释。真机用可达域名，按微信 develop / trial / release 覆盖 `VITE_SERVER_BASEURL__WEIXIN_*` |
| 容器体验 | Compose 默认 `dev`，覆盖主从及 Redis，需先生成后端 JAR。MySQL、Redis 和后端端口默认未发布给宿主机 | Nginx 默认对外 `8080`，挂载 `script/docker-compose/web/dist/`。将 `dist-prod` 内的站点文件放入挂载目录，前端构建目标对齐同源 `/admin-api` | 移动构建独立，不随这套 Compose 发布。微信开发者工具导入 `dist/dev/mp-weixin` |

**开关容易误判的地方**

- 本地启用多租户、关闭验证码、开启模拟认证。联调与生产要显式关闭模拟认证，按环境对齐验证码。不要把本地 profile 对外暴露。前端的 API 加密变量为开，后端全局开关为关，客户端还会按请求的 `isEncrypt` 选择处理，不能假设所有接口都加密。
- 本地虽有 `spring.quartz.auto-startup=true`，同时排除了 `QuartzAutoConfiguration`。不要把本地 Quartz 当作已运行的消费者。`dev` 使用 JDBC 调度且不自动建表。WebSocket 已配置 `/infra/ws`、`sender-type=local`，通用 SSE 默认关闭。Kafka、RabbitMQ、RocketMQ 为可选依赖。
- PC 和移动当前都走服务端上传，实际接口为 `/admin-api/infra/file/upload`。Spring 的 multipart 限制为单文件 16 MB、整次请求 32 MB，Compose 的 Nginx 另有 32m 限制。视频上传和私有素材访问需单独设计，见[业务接入清单](roadmap.md)。

## 4. 新成员首次启动

以下命令在各端对应的子目录中执行。

1. 先确认三端使用同一提交。使用隔离的本地开发库和 Redis。新空库用 `utf8mb4`，按[初始化说明](../../../README.md)生成并导入本机 SQL，启用 JDBC Quartz 时再导入 [quartz.sql](../../sql/mysql/quartz.sql)。**两个文件都有 DROP TABLE，已有数据库只走审查过的增量脚本。**
2. 在 Java 目录准备 JDK 17 和可用的 Maven 仓库。下面的 PowerShell 例子只改变当前窗口的 JDK，路径按本机调整。通过 IDE 环境变量或外部配置覆盖本地数据库、Redis 等连接信息，避免提交凭据。

```powershell
$env:JAVA_HOME = 'D:\develop\jdk17'
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
mvn -version
mvn -pl yudao-server -am validate
mvn -pl yudao-server -am package -DskipTests
java -jar yudao-server/target/yudao-server.jar --spring.profiles.active=local
```

3. 在两个独立窗口进入各自前端目录，先检查 `node -v`、`pnpm -v`。在干净工作区用下面的命令重新建立依赖链接。若发现老目录复制过来的 `node_modules`，保留原目录备份或用新工作区，避免在多人改动上直接清理。

| 目录 | 本地开发 | 提交前建议验证 |
| --- | --- | --- |
| PC · pnpm 10.28.0 | `pnpm install --frozen-lockfile` → `pnpm dev`。80 被占用时可用 `pnpm dev --port 5173` | `pnpm build:local`、`pnpm ts:check`、`pnpm lint`。部署构建为 `pnpm build:prod` |
| 移动 · pnpm 10.10.0 | `pnpm install --frozen-lockfile` → `pnpm dev` 跑 H5，或 `pnpm dev:mp` 跑微信，或 `pnpm dev:app` 跑 App | `pnpm type-check`、`pnpm lint`、`pnpm build:h5`。涉及微信再跑 `pnpm build:mp` 并真机验证 |
| Java | IDE 可直接启动 `YudaoServerApplication` | `mvn -pl yudao-module-system -am test`，按实际改动替换模块。启动步骤的 `-DskipTests` 不计作测试通过 |

4. **联调自检**。在本机看 `http://localhost:48080/v3/api-docs` 或 `/swagger-ui`，再用授权的本地测试账号分别登录 PC 和 H5。检查网络请求中只有一层 `/admin-api`，`/system/auth/get-permission-info` 返回预期菜单和权限。用同一角色对比公告分页，再换无权限角色和另一租户。不要将令牌、密码或真实客户数据贴进工单。
5. **验证新增入口**。按[接入清单](roadmap.md)检查 Java 菜单范围、PC 动态路由与快捷入口、移动菜单分组和分包。登录态或菜单缓存需刷新。入口可见、接口授权、数据归属要分别测试。
