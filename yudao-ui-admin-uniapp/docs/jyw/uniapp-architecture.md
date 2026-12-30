# 季员外 uni-app 移动端架构

两人共用 [jyw-uniapp Skill](skills/jyw-uniapp/SKILL.md)。从仓库根目录或当前项目打开时，支持 `AGENTS.md` 的工具可按入口读取规则。其他工具可直接附上这份 Skill。H5、微信小程序和 App 共用业务目录，沿用现有主包、登录和底部导航。

## 模块和依赖

| 模块 | 页面分包 | 工作台分组 | 对应 Java 模块 |
| --- | --- | --- | --- |
| 公共业务 | `src/pages-jyw-base/` | [jyw-base.ts](../../src/menu/modules/jyw-base.ts) | `yudao-module-jyw-base` |
| 视频生成 | `src/pages-video/` | [video.ts](../../src/menu/modules/video.ts) | `yudao-module-video` |
| 抖音直播 | `src/pages-live/` | [live.ts](../../src/menu/modules/live.ts) | `yudao-module-live` |

video 和 live 分别复用 jyw-base。二者互不导入，公共业务也不引用专属业务。素材管理页归公共分包，视频选材排序和裁剪归视频分包，直播选品和讲解节奏归直播分包。跨分包共享的选择器放在 `src/components/jyw-base/`，避免引用另一个分包的页面或私有组件。

## 新功能放在哪里

`<模块>` 为 `jyw-base`、`video` 或 `live`。以下为路径约定，按需求创建实际文件。

```text
src/
├── pages-<模块>/<功能>/index.vue       分包页面
├── pages-<模块>/<功能>/components/     页面私有组件
├── pages-<模块>/components/            模块内部复用
├── components/jyw-base/               跨业务公共组件
├── api/<模块>/<功能>/index.ts          接口封装与请求、响应类型
├── hooks/<模块>/                      组合式函数
├── store/<模块>/                      需要跨页面保存的 Pinia 状态
└── menu/modules/<模块>.ts             该模块的工作台入口
```

例如开发素材库，页面放 `src/pages-jyw-base/asset/index.vue`，接口放 `src/api/jyw-base/asset/index.ts`。用 `@/http/http` 的 `http` 发请求，分页类型来自 `@/http/types`。URL、字段和权限码以 Java 接口为准。列表可参考 [通知公告页面](../../src/pages-system/notice/index.vue) 和 [对应接口](../../src/api/system/notice/index.ts)。

## 从页面分包到工作台

1. [Vite 配置](../../vite.config.ts) 已注册三个分包。使用 `definePage` 设置页面信息。UniPages 扫描页面，跳过 `components/`、`modules/`、`sections/` 和空分包。不要手改生成的 `src/pages.json`、`src/manifest.json`。
2. 需要工作台入口时，仅维护本模块菜单文件的 `subGroups[].menus`。菜单项使用全局唯一且稳定的 `key`，填写 `name`、`icon`、真实页面 `url` 和接口权限。例如素材库可用 `jywBaseAsset` 和 `/pages-jyw-base/asset/index`。无需重复改 [菜单汇总](../../src/menu/index.ts) 或底部导航。
3. [工作台](../../src/pages/index/index.ts) 过滤隐藏项、未授权项及空分组，搜索和常用入口复用过滤结果。未填写权限码的菜单默认可见，受保护业务需配置 `permission` 或 `permissions`，后者任一匹配即可。页面直达和操作仍需用 [useAccess](../../src/hooks/useAccess.ts) 判断，服务端负责最终授权。
4. 工作台分组来自移动端本地配置，权限码来自后端。首个功能联调时需核对后端菜单过滤、角色和租户授权。当前三组均为空，没有新增示例页或可点击入口。

## 验证

在本项目目录执行 `pnpm type-check`、`pnpm build:h5`、`pnpm build:mp`。新增页面后检查 `dist/build/mp-weixin/app.json` 中的分包路径与菜单 URL 一致。用不同权限账号验证工作台、搜索、常用、直达和返回。涉及 App 原生能力时另做对应平台验证。
