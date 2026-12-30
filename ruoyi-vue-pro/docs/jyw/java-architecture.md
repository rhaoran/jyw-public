# 季员外 Java 三层架构

两位开发者共用 [jyw-java Skill](skills/jyw-java/SKILL.md)。根据需求选择公共业务、视频生成或抖音直播。初始骨架没有预置业务表和示例数据，后续可随需求增加类、接口、库表和迁移。

## 一、模块关系

```text
yudao-server
├── yudao-module-system ──────► yudao-module-infra
├── yudao-module-video ────┐
└── yudao-module-live ─────┴─► yudao-module-jyw-base
```

使用 JDK 17 和现有 Maven 父项目。根 POM 聚合各模块，`yudao-server` 将业务 JAR 打入同一启动服务。video 和 live 各自依赖 jyw-base，彼此独立。jyw-base 通过 `api` 包提供共享能力，不反向依赖它们。现有 [JywOperator](../../yudao-module-jyw-base/src/main/java/cn/iocoder/yudao/module/jywbase/api/JywOperator.java) 只提供当前后台用户和租户信息，不能代替业务授权。

**素材库归 jyw-base。** 新建素材库时，素材档案、分类、授权和共享查询由公共模块负责，可通过 `api/AssetApi.java` 供两个业务调用。视频裁剪参数归 video，直播讲解顺序归 live。这里描述的是后续实现边界，当前没有预建素材库接口。

## 二、平级目录和调用方向

| 业务 | 模块 | Java 根包 |
| --- | --- | --- |
| 公共业务 | [yudao-module-jyw-base](../../yudao-module-jyw-base/pom.xml) | `cn.iocoder.yudao.module.jywbase` |
| 视频生成 | [yudao-module-video](../../yudao-module-video/pom.xml) | `cn.iocoder.yudao.module.video` |
| 抖音直播 | [yudao-module-live](../../yudao-module-live/pom.xml) | `cn.iocoder.yudao.module.live` |

```text
src/main/java/cn/iocoder/yudao/module/<jywbase、video 或 live>/
├── api/           仅 jyw-base，供其他模块调用的业务接口
├── controller/    接口层，接收请求、校验参数和功能权限、封装响应
├── service/       业务层，服务接口和实现类同级，处理业务规则、数据权限和事务
├── dao/           数据访问层，存放 MyBatis 的 @Mapper 接口
├── entity/        持久化实体
├── config/        模块内部配置
├── dto/           请求参数及业务传输对象
└── vo/            返回给前端的视图对象
```

调用顺序固定为 **Controller → Service → DAO**。Controller 注入 Service 接口，Service 实现类注入 DAO。DAO 使用 Entity，Service 组织业务结果，Controller 返回约定的 VO。其余四个包存放数据类型和配置，保持与三层平级。

源文件直接放在各包下。同一业务将来可用 `XxxController`、`XxxService`、`XxxServiceImpl`、`XxxMapper`、`XxxEntity` 命名。类名体现业务归属，如 Asset、Video 或 Live。空目录中的零字节 `.gitkeep` 让 Git 能保留目录，添加首个真实文件后即可移除对应占位符。

### Mapper 接口与 XML

| 模块 | Java 接口位置示例 | XML 映射位置示例 |
| --- | --- | --- |
| 公共素材库 | `jywbase/dao/AssetMapper.java` | `yudao-module-jyw-base/src/main/resources/mapper/AssetMapper.xml` |
| 视频生成 | `video/dao/VideoMapper.java` | `yudao-module-video/src/main/resources/mapper/VideoMapper.xml` |
| 抖音直播 | `live/dao/LiveMapper.java` | `yudao-module-live/src/main/resources/mapper/LiveMapper.xml` |

表中 Java 路径相对于各模块的 `src/main/java/cn/iocoder/yudao/module/`。MyBatis-Plus 默认扫描 `classpath*:/mapper/**/*.xml`。需要自定义映射时再创建 XML，`namespace` 填写接口完整类名，如 `cn.iocoder.yudao.module.video.dao.VideoMapper`，语句 `id` 与接口方法名一致。

## 三、框架接入

- **Web**　[服务配置](../../yudao-server/src/main/resources/application.yaml) 已将三个平级 `controller` 包精确加入后台 API 范围。使用 `@RestController`，框架自动追加一次 `/admin-api`。子包不会继承这条精确匹配规则。素材分页路径沿用[契约草案](examples/asset-page.openapi.json)的 `/jyw/asset/page`，视频和直播使用 `/video/...` 和 `/live/...`。
- **MyBatis**　现有 `@MapperScan` 按根包和 `@Mapper` 注解扫描。DAO 接口可以使用 `BaseMapperX<实体类型>`。MyBatis 别名扫描已包含三个 `entity` 包。
- **菜单和权限**　现有 `system`、`infra` 的结构和菜单范围保持不变。实际业务接入时再按授权处理接口、菜单和数据范围。
- **存储**　建议按模块使用 `jyw_base_*`、`jyw_video_*` 和 `jyw_live_*`。明确新增公共功能时可直接创建所需新表和索引。修改已有共享结构或为专属需求扩展公共能力前，先按 Skill 确认。

## 四、验证

在 `ruoyi-vue-pro` 执行下列命令，编译服务并验证路径匹配、现有菜单范围和公共用户上下文。

```sh
mvn -pl yudao-server -am package "-Dtest=YudaoWebAutoConfigurationTest,AdminMenuScopeTest,JywOperatorTest" "-Dsurefire.failIfNoSpecifiedTests=false"
```

两个业务模块当前不含 Java 类，打包时出现空 JAR 提示符合预期。业务实现开始后应加入该需求对应的测试。
