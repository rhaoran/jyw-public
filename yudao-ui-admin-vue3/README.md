**严肃声明：现在、未来都不会有商业版本，所有代码全部开源!！**

**「我喜欢写代码，乐此不疲」**  
**「我喜欢做开源，以此为乐」**

我 🐶 在上海艰苦奋斗，早中晚在 top3 大厂认真搬砖，夜里为开源做贡献。

如果这个项目让你有所收获，记得 Star 关注哦，这对我是非常不错的鼓励与支持。

## 🐶 新手必读

* nodejs ^22.22.1 || >=24.11.0（最低 Node 22.22.1，推荐 `.nvmrc` / `.node-version` 中的 22.22.1，可 `nvm use`；本轮实测 Node 22.22.1、24.17.0，其它版本按 engines 范围选择）&& pnpm >= 10.28.0 (强制使用pnpm，版本由 packageManager 指定为 pnpm@10.28.0)
* 可选开发容器：`docker compose -f docker-compose.dev.yaml up --build`，依赖默认从 npm 官方 registry 安装；如需公开镜像可加 `PNPM_REGISTRY`，例如 `PNPM_REGISTRY=https://registry.npmmirror.com docker compose -f docker-compose.dev.yaml up --build`
* 演示地址【Vue3 + element-plus】：<http://dashboard-vue3.yudao.iocoder.cn>
* 演示地址【Vue3 + vben5.0(ant-design-vue)】：<http://dashboard-vben.yudao.iocoder.cn>
* 演示地址【Vue2 + element-ui】：<http://dashboard.yudao.iocoder.cn>
* 启动文档：<https://doc.iocoder.cn/quick-start/>
* 视频教程：<https://doc.iocoder.cn/video/>

## 🐯 平台简介

**芋道**，以开发者为中心，打造中国第一流的快速开发平台，全部开源，个人与企业可 100% 免费使用。

* 采用 [vue-element-plus-admin](https://gitee.com/kailong110120130/vue-element-plus-admin) 实现
* 改换 saas，自动引入等功能
* 使用 Element Plus 免费开源的中后台模版，具备如下特性：

![首页](.image/demo/vue3-ep.png)

* **最新技术栈**：使用 Vue3、Vite4 等前端前沿技术开发
* **TypeScript**: 应用程序级 JavaScript 的语言
* **主题**: 可配置的主题
* **国际化**：内置完善的国际化方案
* **权限**：内置完善的动态路由权限生成方案
* **组件**：二次封装了多个常用的组件
* **示例**：内置丰富的示例

## 技术栈

| 框架                                                                   | 说明               | 版本     |
|----------------------------------------------------------------------|------------------|--------|
| [Vue](https://staging-cn.vuejs.org/)                                 | Vue 框架           | 3.3.8  |
| [Vite](https://cn.vitejs.dev//)                                      | 开发与构建工具          | 4.5.0  |
| [Element Plus](https://element-plus.org/zh-CN/)                      | Element Plus     | 2.4.2  |
| [TypeScript](https://www.typescriptlang.org/docs/)                   | JavaScript 的超集   | 5.2.2  |
| [pinia](https://pinia.vuejs.org/)                                    | Vue 存储库 替代 vuex5 | 2.1.7  |
| [vueuse](https://vueuse.org/)                                        | 常用工具集            | 10.6.1 |
| [vue-i18n](https://kazupon.github.io/vue-i18n/zh/introduction.html/) | 国际化              | 9.6.5  |
| [vue-router](https://router.vuejs.org/)                              | Vue 路由           | 4.2.5  |
| [unocss](https://uno.antfu.me/)                                      | 原子 css           | 0.57.4 |
| [iconify](https://icon-sets.iconify.design/)                         | 在线图标库            | 3.1.1  |
| [TinyMCE](https://www.tiny.cloud/docs/tinymce/latest/)             | 富文本编辑器           | 7.9.3  |

## 开发工具

推荐 VS Code 开发，配合插件如下：

| 插件名                           | 功能                  |
|-------------------------------|---------------------|
| Vue - Official                | Vue 与 TypeScript 支持 |
| unocss                        | unocss for vscode   |
| Iconify IntelliSense          | Iconify 预览和搜索       |
| i18n Ally                     | 国际化智能提示             |
| Stylelint                     | Css    格式化          |
| Prettier                      | 代码格式化               |
| ESLint                        | 脚本代码检查              |
| DotENV                        | env 文件高亮            |

### 打包体积分析

默认关闭，开发和日常构建都不会生成报告。需要分析时，给任意 `build:*` 命令加上环境变量 `VITE_USE_BUNDLE_ANALYZER=true`：

```bash
# macOS / Linux
VITE_USE_BUNDLE_ANALYZER=true pnpm build:prod
```

```powershell
# Windows PowerShell
$env:VITE_USE_BUNDLE_ANALYZER='true'; pnpm build:prod; Remove-Item Env:VITE_USE_BUNDLE_ANALYZER
```

构建完成后，离线报告在 `output/bundle-analyzer/stats.html`，不会打进部署目录，也不会自动打开浏览器。每次分析构建会覆盖上一次的报告。报告只用于查看各依赖和模块的体积，本身不会减小包体积。

## 🔥 后端架构

支持 Spring Boot、Spring Cloud 两种架构：

① Spring Boot 单体架构：<https://doc.iocoder.cn>

![架构图](.image/common/ruoyi-vue-pro-architecture.png)

② Spring Cloud 微服务架构：<https://cloud.iocoder.cn>

![架构图](.image/common/yudao-cloud-architecture.png)

## 内置功能

季员外管理端保留系统管理、基础设施、登录和个人中心。两个客户端共用同一套后台账号，配置与启动步骤见[项目文档](../ruoyi-vue-pro/docs/jyw/README.md)。

### 系统功能

|     | 功能    | 描述                              |
|-----|-------|---------------------------------|
|     | 用户管理  | 用户是系统操作者，该功能主要完成系统用户配置          |
| ⭐️  | 在线用户  | 当前系统中活跃用户状态监控，支持手动踢下线           |
|     | 角色管理  | 角色菜单权限分配、设置角色按机构进行数据范围权限划分      |
|     | 菜单管理  | 配置系统菜单、操作权限、按钮权限标识等，本地缓存提供性能    |
|     | 部门管理  | 配置系统组织机构（公司、部门、小组），树结构展现支持数据权限  |
|     | 岗位管理  | 配置系统用户所属担任职务                    |
| 🚀  | 租户管理  | 配置系统租户，支持 SaaS 场景下的多租户功能        |
| 🚀  | 租户套餐  | 配置租户套餐，自定每个租户的菜单、操作、按钮的权限       |
|     | 字典管理  | 对系统中经常使用的一些较为固定的数据进行维护          |
| 🚀  | 短信管理  | 短信渠道、短息模板、短信日志，对接阿里云、腾讯云等主流短信平台 |
| 🚀  | 邮件管理  | 邮箱账号、邮件模版、邮件发送日志，支持所有邮件平台       |
| 🚀  | 站内信   | 系统内的消息通知，提供站内信模版、站内信消息          |
| 🚀  | 操作日志  | 系统正常操作日志记录和查询，集成 Swagger 生成日志内容 |
| ⭐️  | 登录日志  | 系统登录日志记录查询，包含登录异常               |
| 🚀  | 错误码管理 | 系统所有错误码的管理，可在线修改错误提示，无需重启服务     |
|     | 通知公告  | 系统通知公告信息发布维护                    |
| 🚀  | 敏感词   | 配置系统敏感词，支持标签分组                  |
| 🚀  | 应用管理  | 管理 SSO 单点登录的应用，支持多种 OAuth2 授权方式 |
| 🚀  | 地区管理  | 展示省份、城市、区镇等城市信息，支持 IP 对应城市      |

![功能图](.image/common/system-feature.png)

### 基础设施

|     | 功能        | 描述                                           |
|-----|-----------|----------------------------------------------|
| 🚀  | 代码生成      | 前后端代码的生成（Java、Vue、SQL、单元测试），支持 CRUD 下载       |
| 🚀  | 系统接口      | 基于 Swagger 自动生成相关的 RESTful API 接口文档          |
| 🚀  | 数据库文档     | 基于 Screw 自动生成数据库文档，支持导出 Word、HTML、MD 格式      |
|     | 表单构建      | 拖动表单元素生成相应的 HTML 代码，支持导出 JSON、Vue 文件         |
| 🚀  | 配置管理      | 对系统动态配置常用参数，支持 SpringBoot 加载                 |
| ⭐️  | 定时任务      | 在线（添加、修改、删除)任务调度包含执行结果日志                     |
| 🚀  | 文件服务      | 支持将文件存储到 S3（MinIO、阿里云、腾讯云、七牛云）、本地、FTP、数据库等   |
| 🚀  | WebSocket | 提供 WebSocket 接入示例，支持一对一、一对多发送方式              |
| 🚀  | API 日志    | 包括 RESTful API 访问日志、异常日志两部分，方便排查 API 相关的问题   |
|     | MySQL 监控  | 监视当前系统数据库连接池状态，可进行分析SQL找出系统性能瓶颈              |
|     | Redis 监控  | 监控 Redis 数据库的使用情况，使用的 Redis Key 管理           |
| 🚀  | 消息队列      | 基于 Redis 实现消息队列，Stream 提供集群消费，Pub/Sub 提供广播消费 |
| 🚀  | Java 监控   | 基于 Spring Boot Admin 实现 Java 应用的监控           |
| 🚀  | 链路追踪      | 接入 SkyWalking 组件，实现链路追踪                      |
| 🚀  | 日志中心      | 接入 SkyWalking 组件，实现日志中心                      |
| 🚀  | 服务保障      | 基于 Redis 实现分布式锁、幂等、限流功能，满足高并发场景              |
| 🚀  | 日志服务      | 轻量级日志中心，查看远程服务器的日志                           |
| 🚀  | 单元测试      | 基于 JUnit + Mockito 实现单元测试，保证功能的正确性、代码的质量等    |

![功能图](.image/common/infra-feature.png)

## 🐷 演示图

### 系统功能

| 模块       | biu                         | biu                       | biu                      |
|----------|-----------------------------|---------------------------|--------------------------|
| 登录 & 首页  | ![登录](.image/登录.jpg)       | ![首页](.image/首页.jpg)     | ![个人中心](.image/个人中心.jpg) |
| 用户 & 应用  | ![用户管理](.image/用户管理.jpg)   | ![令牌管理](.image/令牌管理.jpg) | ![应用管理](.image/应用管理.jpg) |
| 租户 & 套餐  | ![租户管理](.image/租户管理.jpg)   | ![租户套餐](.image/租户套餐.png) | -                        |
| 部门 & 岗位  | ![部门管理](.image/部门管理.jpg)   | ![岗位管理](.image/岗位管理.jpg) | -                        |
| 菜单 & 角色  | ![菜单管理](.image/菜单管理.jpg)   | ![角色管理](.image/角色管理.jpg) | -                        |
| 审计日志     | ![操作日志](.image/操作日志.jpg)   | ![登录日志](.image/登录日志.jpg) | -                        |
| 短信       | ![短信渠道](.image/短信渠道.jpg)   | ![短信模板](.image/短信模板.jpg) | ![短信日志](.image/短信日志.jpg) |
| 字典 & 敏感词 | ![字典类型](.image/字典类型.jpg)   | ![字典数据](.image/字典数据.jpg) | ![敏感词](.image/敏感词.jpg)  |
| 错误码 & 通知 | ![错误码管理](.image/错误码管理.jpg) | ![通知公告](.image/通知公告.jpg) | -                        |

### 基础设施

| 模块            | biu                           | biu                         | biu                       |
|---------------|-------------------------------|-----------------------------|---------------------------|
| 代码生成          | ![代码生成](.image/代码生成.jpg)     | ![生成效果](.image/生成效果.jpg)   | -                         |
| 文档            | ![系统接口](.image/系统接口.jpg)     | ![数据库文档](.image/数据库文档.jpg) | -                         |
| 文件 & 配置       | ![文件配置](.image/文件配置.jpg)     | ![文件管理](.image/文件管理2.jpg)  | ![配置管理](.image/配置管理.jpg) |
| 定时任务          | ![定时任务](.image/定时任务.jpg)     | ![任务日志](.image/任务日志.jpg)   | -                         |
| API 日志        | ![访问日志](.image/访问日志.jpg)     | ![错误日志](.image/错误日志.jpg)   | -                         |
| MySQL & Redis | ![MySQL](.image/MySQL.jpg)   | ![Redis](.image/Redis.jpg) | -                         |
| 监控平台          | ![Java监控](.image/Java监控.jpg) | ![链路追踪](.image/链路追踪.jpg)   | ![日志中心](.image/日志中心.jpg) |
