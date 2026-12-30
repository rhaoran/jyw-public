---
name: jyw-uniapp
description: 季员外 jyw-public 的 yudao-ui-admin-uniapp 移动端开发与维护。处理 H5、微信小程序、App 的页面分包、工作台菜单、组件和接口时，按需求区分公共业务 jyw-base（含素材库）、视频生成 video 和抖音直播 live，修改已有共享能力前请求确认。
---

# 季员外移动端开发

两位开发者共用。路径相对 `yudao-ui-admin-uniapp/`。只处理本次要求的端，可只读核对 Java 接口、权限和 PC 端实现。先查现有代码和调用方，按交付目标判断归属，只有归属不清才询问。

## 选模块

| 交付目标 | 模块 | 页面分包 | 工作台菜单文件 |
| --- | --- | --- | --- |
| 素材库、人物、菜品、场地、物品、门店、商品档案、共用平台账号 | `jyw-base` | `src/pages-jyw-base/` | `src/menu/modules/jyw-base.ts` |
| 剧本、模板、视频生成、选材裁剪、混剪、渲染、成片发布 | `video` | `src/pages-video/` | `src/menu/modules/video.ts` |
| 抖音直播、组品、主播话术、场次、实时评论、复盘、投流 | `live` | `src/pages-live/` | `src/menu/modules/live.ts` |

“开发素材库”直接归 jyw-base，即使只有视频端在用。素材选择器可共用，视频选材的顺序和裁剪归 video，直播讲解顺序归 live。“用直播回放做短视频”归 video，“生成直播脚本”归 live。将 `vedio` 识别为 `video`。

## 直接开发

- 在所属模块内自主新增或修改页面、私有组件、菜单项、API 封装、类型、组合式函数、状态和测试。用户直接要求从零建设公共功能时，可在 jyw-base 新建整套功能和对应菜单项。先复用现有实现。
- video 和 live 可直接调用已有公共能力，互不修改、互不引用，也不通过公共代码改变对方行为。jyw-base 不反向依赖业务模块。公共任务不顺带改调用方，两条业务线同时涉及时拆成独立任务。
- 私有组件放所属分包的 `components/` 或页面旁的 `components/`。跨业务组件放 `src/components/jyw-base/`，避免直接导入其他分包文件。接口与类型、组合式函数、状态分别放 `src/api/<模块>/`、`src/hooks/<模块>/`、`src/store/<模块>/`，按需创建。
- 沿用 uni-app、Vue 3、TypeScript、Wot UI 和 `@/http/http`。用 `definePage` 配置页面，UniPages 自动扫描。只在所属菜单文件中登记真实入口，例如 `/pages-live/session/index`。按后端授权填写 `permission` 或 `permissions`，直达页面和操作用 `useAccess` 检查。不要手改生成的 `src/pages.json`。

## 写入前确认

- 改已有共享组件的行为、属性或事件，改公共方法、接口契约或共享状态，即使需求属于公共业务。按实际影响判断，普通模块内导出无需确认。
- 为视频或直播额外新建公共能力，或改任务范围外的模块、其他端、工作台公共逻辑、分包配置、TabBar、请求拦截、鉴权、依赖及全局配置。

优先用客户端确认弹框（`request_user_input_async` 或 `request_user_input`），没有弹框时在对话中询问。一次说明拟改文件、原因、受影响方和不改的方案，等待明确同意。已批准的同一范围不重复询问。未答复、取消或拒绝时保持相关部分不动，继续独立工作。公共授权不包含修改另一条业务线。

> 直播复盘需要给公共组件 `src/components/jyw-base/AssetPicker.vue` 增加门店筛选，视频也在使用，默认保持原样。允许修改公共组件，还是仅在直播页面筛选？

完成时按改动运行 `pnpm type-check`、`pnpm build:h5`、`pnpm build:mp` 和相关检查。说明模块、分包入口、接口与权限依赖、平台验证结果和待确认事项。
