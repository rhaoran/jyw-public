# 季员外 PC 管理端架构

两人共用 [jyw-vue3 Skill](skills/jyw-vue3/SKILL.md)。从仓库根目录或当前项目打开时，支持 `AGENTS.md` 的工具可按入口读取规则。其他工具可直接附上这份 Skill。项目继续使用同一个 Vue 3 应用、登录态和请求客户端。

## 模块和依赖

| 模块 | 页面根目录 | 动态菜单根路径 | 对应 Java 模块 |
| --- | --- | --- | --- |
| 公共业务 | `src/views/jyw-base/` | `/jyw-base` | `yudao-module-jyw-base` |
| 视频生成 | `src/views/video/` | `/video` | `yudao-module-video` |
| 抖音直播 | `src/views/live/` | `/live` | `yudao-module-live` |

video 和 live 分别复用 jyw-base。二者互不导入，公共业务也不引用专属业务。素材档案、授权和通用选择器归 jyw-base。视频保存选材顺序和裁剪参数，直播保存选品顺序和讲解节奏。共享选择器通过属性和事件传递数据，调用方自行处理业务参数。

## 新功能放在哪里

`<模块>` 为 `jyw-base`、`video` 或 `live`。以下为路径约定，按需求创建实际文件。

```text
src/
├── views/<模块>/<功能>/index.vue       页面入口
├── views/<模块>/<功能>/components/     页面私有组件
├── views/<模块>/components/            模块内部复用
├── components/jyw-base/               可供两个业务复用的公共组件
├── api/<模块>/<功能>/index.ts          接口封装与请求、响应类型
├── hooks/<模块>/                      组合式函数
└── store/modules/<模块>/              需要跨页面保存的 Pinia 状态
```

例如开发素材库，页面放 `src/views/jyw-base/asset/index.vue`，接口放 `src/api/jyw-base/asset/index.ts`。视频任务直接复用公共查询和选择器，任务提交放 `src/api/video/task/index.ts`。用 `@/config/axios` 的默认导出发请求，URL、字段和权限码以 Java 接口为准。目录名不决定接口前缀。列表实现可参考 [通知公告页面](../../src/views/system/notice/index.vue) 和 [对应接口](../../src/api/system/notice/index.ts)。

## 从授权菜单到页面

1. [路由模块配置](../../src/router/admin-modules.ts) 维护三个业务根路径及首页名称、图标和颜色。保留系统管理、基础设施的原有加载方式。开发新功能无需重复改首页或注册静态业务路由。
2. 在后端菜单中，目录使用上表中的根路径，子菜单填写相对路径，例如 `asset`。组件填写相对 `src/views/` 的路径，例如 `jyw-base/asset/index`。组件名保持全局唯一，缓存页面与 Vue 组件名称一致。
3. [权限状态](../../src/store/modules/permission.ts) 从登录结果取角色菜单。[视图解析](../../src/utils/router-helper.ts) 使用 Vite 扫描当前构建的页面。新模块仅接收本模块实际存在的视图，过滤空目录、失效条目和私有组件。隐藏详情页可以保留路由，仅含隐藏页的目录不生成首页快捷入口。
4. 按实际权限码用 `v-hasPermi` 控制操作，服务端负责最终授权。发布首个功能时还需由后端在 `AdminMenuScope.ROOT_PATHS` 放行对应根路径并配置菜单、角色与租户权限。目前后端只放行 `/system` 和 `/infra`。本次没有新增业务页、菜单数据或接口。

## 验证

在本项目目录执行 `pnpm ts:check` 和 `pnpm build:prod`。有真实菜单后，刷新登录态，用已授权和未授权账号分别检查首页、侧栏、刷新直达和按钮权限。确认仅加载目标业务，已有系统管理和基础设施仍可进入。
