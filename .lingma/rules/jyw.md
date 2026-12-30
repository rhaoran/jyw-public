---
trigger: always_on
---

<!-- 自动生成，仅编辑仓库根 AGENTS.md。同步命令为 node scripts/sync-ai-rules.mjs -->

# 季员外三端开发规范

本仓库包含 Java 后端 `ruoyi-vue-pro/`、PC 管理端 `yudao-ui-admin-vue3/`、移动管理端 `yudao-ui-admin-uniapp/`。两端共用后台账号和 `/admin-api`。本规范直接适用于开发任务，无需指定角色、填写任务卡或手动调用技能。

## 接到任务

1. 按用户要求和当前目录判断开发端。明确要求多端时分别执行对应章节。只改本次要求的端，可只读核对其他端的接口、权限和调用方。信息足够就开工，只有范围或归属无法判断时才询问。
2. 先看 `git status --short`、现有实现、调用方和接口契约。写代码前用一句话说明负责端、模块、拟改范围和需要确认的共享变更。无待确认项就继续，无需等待用户批准计划。
3. 不覆盖或回退他人修改，不整库格式化。并行任务避免同时写同一文件，必要时使用独立工作目录。示例、历史方案和导图不代表实际接口或授权。

## 业务归属与依赖

| 模块 | 维护的数据与功能 |
| --- | --- |
| `jyw-base` 公共业务 | 素材库、人物、菜品、场地、指定物品、门店、商品主数据、共用平台账号、通用 AI 模型调用与费用记录 |
| `video` 视频生成 | 视频剧本、模板、生成任务、选材顺序、裁剪、混剪、渲染、成片与短视频发布 |
| `live` 抖音直播 | 组品、策划、主播话术、场次、讲解节奏、实时评论、直播助手、复盘、投流 |

- 按交付目标和数据归属判断。素材库即使只供视频使用也归 `jyw-base`。用直播回放生成短视频归 `video`，生成直播脚本归 `live`。将 `vedio` 理解为 `video`。
- `video` 和 `live` 互不修改、互不依赖，禁止通过共享代码、配置或 SQL 间接改变对方行为。二者可复用已有公共能力，`jyw-base` 不反向依赖专属业务。公共任务不顺带改调用方。涉及两条业务线时拆开处理，先做指定的一侧，顺序不明时询问。

## 自主开发与确认

- 优先复用。可直接在所属模块内增改专属接口、实现、页面、私有组件、菜单项、测试、专用表和迁移。明确要求从零建设公共功能时，直接在 `jyw-base` 新建所需的公开 API、表、索引、页面和测试，必要时登记模块入口。
- 遇到以下三类变更，写入前需取得明确同意。
  1. 修改已有共享行为、方法、接口契约、公共表、组件属性或事件、共享状态，即使需求属于公共业务。
  2. 为视频或直播额外扩展公共能力。
  3. 修改任务范围外的端或模块、父 POM、全局配置、依赖、鉴权、请求拦截、公共菜单、首页、全局路由、工作台公共逻辑、分包配置或 TabBar。
- 根据实际影响判断共享范围，普通 `public` 方法或模块内导出本身无需确认。优先用客户端确认工具，否则在对话中一次说明文件、方法或表、原因、影响和替代方案。未明确同意时保留相关部分不动，继续独立工作。已批准的相同范围不重复询问，公共修改授权不包含另一业务线。

## 接口、数据与交付

- 三端以同一份契约和实际授权为准，核对 URL、字段类型、分页、错误码与权限码。使用相对业务路径，框架和请求封装处理 `/admin-api` 前缀。菜单或按钮权限不能代替服务端授权。租户来自可信上下文，服务端核验门店和对象归属，不为联调放宽鉴权。
- 使用脱敏或合成数据，不提交真实凭据、个人数据、生成的本地 SQL 或构建产物。开发和测试使用隔离环境。生产迁移、真实账号操作、对外发布或付费调用需另有明确授权。
- 只验证受影响的端。在各项目目录执行对应检查，涉及权限时覆盖授权、拒绝和越权场景。交付前检查 `git diff --check`、实际差异和新增文件。说明模块、改动、入口、接口与权限依赖、库表变化、实际验证结果、未测项与原因。区分模拟和真实联调。
- 全部规则仅在仓库根 `AGENTS.md` 维护。改规则后从仓库根执行 `node scripts/sync-ai-rules.mjs`，一并提交生成文件。各端 `docs/jyw/*-architecture.md` 供查阅实现细节。

## Java 后端 · ruoyi-vue-pro

- 使用 JDK 17、现有 Maven 父工程，业务放 `yudao-module-<模块>/`，模块名为 `jyw-base`、`video`、`live`。公共根包 `cn.iocoder.yudao.module.jywbase`，通过 `jywbase.api` 暴露能力，例如 `api/AssetApi.java`。跨模块不直接读写其他模块的 Mapper。
- 保持 `controller / service / dao / entity / config / dto / vo` 平级。Controller → Service → DAO。Controller 校验参数、授权、返回 VO，Service 处理业务、事务和数据权限，Mapper 接口放 `dao`，自定义 XML 放 `src/main/resources/mapper/XxxMapper.xml`。后台接口放平级 `controller` 包，注意框架精确匹配。
- 公共、视频、直播新表前缀分别建议 `jyw_base_*`、`jyw_video_*`、`jyw_live_*`。增量迁移分别放 `sql/mysql/jyw/base/`、`sql/mysql/jyw/video/`、`sql/mysql/jyw/live/`，注明依赖和回退，不覆盖初始化数据。
- 运行相关模块测试。涉及服务装配、菜单或用户上下文时执行 `mvn -pl yudao-server -am package "-Dtest=YudaoWebAutoConfigurationTest,AdminMenuScopeTest,JywOperatorTest" "-Dsurefire.failIfNoSpecifiedTests=false"`。

## PC 管理端 · yudao-ui-admin-vue3

- 使用 Vue 3、TypeScript、Element Plus 和 `@/config/axios`。页面放 `src/views/<模块>/<功能>/`，私有组件放页面旁 `components/`，模块复用放 `src/views/<模块>/components/`，跨业务组件放 `src/components/jyw-base/`。
- API 和类型放 `src/api/<模块>/`，组合式函数放 `src/hooks/<模块>/`，状态放 `src/store/modules/<模块>/`。
- 使用动态菜单根路径 `/jyw-base`、`/video`、`/live`。组件路径相对 `src/views/`，例如 `video/task/index`。组件名全局唯一，与菜单缓存名一致。按后端权限使用 `v-hasPermi`，不硬编码静态入口。
- 执行 `pnpm ts:check`、`pnpm build:prod` 和相关检查。按改动验证菜单、刷新直达、按钮权限、分页和失败重试。

## 移动管理端 · yudao-ui-admin-uniapp

- H5、微信小程序、App 使用 uni-app、Vue 3、TypeScript、Wot UI 和 `@/http/http`。页面放 `src/pages-<模块>/<功能>/`，私有组件放所属分包或页面的 `components/`。跨业务组件放 `src/components/jyw-base/`，避免直接导入其他分包文件。
- API 和类型放 `src/api/<模块>/`，组合式函数放 `src/hooks/<模块>/`，状态放 `src/store/<模块>/`。用 `definePage` 配置页面，UniPages 自动扫描。禁止手改生成的 `src/pages.json`、`src/manifest.json`。
- 仅在 `src/menu/modules/<模块>.ts` 登记真实入口，例如 `/pages-live/session/index`。按后端授权填写 `permission` 或 `permissions`，直达页面和操作用 `useAccess` 检查。
- 执行 `pnpm type-check`、`pnpm build:h5`、`pnpm build:mp` 和相关检查。核对分包路径、菜单、直达与操作权限，说明各目标平台的验证情况。
