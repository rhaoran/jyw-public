# 季员外项目

先按用户要求和当前工作目录判断开发端，读取对应的仓库版 Skill。明确要求多端时分别读取并执行。只有无法判断要改哪一端时才询问。

| 开发端 | 项目 | 开发前读取 |
| --- | --- | --- |
| Java 后端 | `ruoyi-vue-pro/` | [jyw-java](ruoyi-vue-pro/docs/jyw/skills/jyw-java/SKILL.md) |
| PC 管理端 | `yudao-ui-admin-vue3/` | [jyw-vue3](yudao-ui-admin-vue3/docs/jyw/skills/jyw-vue3/SKILL.md) |
| 移动端（uni-app、H5、微信小程序、App） | `yudao-ui-admin-uniapp/` | [jyw-uniapp](yudao-ui-admin-uniapp/docs/jyw/skills/jyw-uniapp/SKILL.md) |

三端共用业务边界。素材库等新公共业务归 `jyw-base`，视频生成归 `video`，抖音直播归 `live`。按需求自动判断，视频和直播互不修改。可只读核对其他端的接口与权限，涉及改动已有共享能力或任务范围外的代码时，按对应 Skill 先确认。
